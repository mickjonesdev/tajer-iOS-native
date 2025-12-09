//
//  ProductPickupAddressTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/23/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductPickupAddressTableViewCell: UITableViewCell {

    @IBOutlet weak var layoutBottomTable: NSLayoutConstraint!
    @IBOutlet weak var tableview: UITableView!
    @IBOutlet weak var tableviewHeightAnchor: NSLayoutConstraint!
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    var pickupProductItems:[PickupProductItems]?
    var messagesDataDict : [String:String] = [:]
    override func awakeFromNib() {
        super.awakeFromNib()
        _tabelViewMethodsAndView()
        _registerTableviewCells()
       
    }
    
    //MARK:- Variables
    
    var pickupCellVM: PickupSummarySectionViewModels?
    
    
    private func _tabelViewMethodsAndView() {
        tableview.delegate = self
        tableview.dataSource = self
        tableview.layer.cornerRadius = 8
        tableview.layer.masksToBounds = true
        tableview.removeAllSpace()
    }
    
    private func _registerTableviewCells() {
        tableview.register(UINib(nibName: "SelectAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "SelectAddressTableViewCell")
        tableview.register(UINib(nibName: "SelectedAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "SelectedAddressTableViewCell")
        tableview.register(UINib(nibName: "CartListHeaderView", bundle: nil), forCellReuseIdentifier: "CartListHeaderView")
    }
    
    func setupPickupSummaryView(viewModel: PickupSummarySectionViewModels?,pickupProductItems:[PickupProductItems]?) {
        pickupCellVM = viewModel
        self.pickupProductItems = pickupProductItems
        tableview.reloadData()
        tableview.layoutSubviews()
        tableviewHeightAnchor.constant = tableview.contentSize.height
        
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

//MARK:- TableView Delegate Methods

extension ProductPickupAddressTableViewCell: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 45
    }
    
}

//MARK:- TableView Data Source Methods

extension ProductPickupAddressTableViewCell: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CartListHeaderView") as! CartListHeaderView
        cell.missingCartView.isHidden = true
        cell.storeView.backgroundColor = .textBlackColor
        cell.storeNameLbl.textColor = .buttonTextColor
        cell.storeNameLbl.text = pickupCellVM?.shopName
        cell.storeView.roundCorners(corners: [.topLeft,.topRight], radius: 10)
        return cell.contentView
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let seletedAddress = pickupCellVM?.pickupAddress?.first(where: {$0.isSeletedAddress == true }) {
           let seletedAddressCell = tableView.dequeueReusableCell(withIdentifier: "SelectedAddressTableViewCell", for: indexPath) as! SelectedAddressTableViewCell
            seletedAddressCell.messagesDataDict = self.messagesDataDict
            seletedAddressCell.setupSeletedAddressUI(cellVM: pickupCellVM)
            seletedAddressCell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableview.beginUpdates()
                self.tableview.endUpdates()
                UIView.setAnimationsEnabled(true)
                self.tableview.layoutSubviews()
                self.tableview.layoutIfNeeded()
                self.tableviewHeightAnchor?.constant = self.tableview.contentSize.height
                self.updateRowHeight?(self.tableview.contentSize.height)
            }
            return seletedAddressCell
        } else {
            let seleteAddressCell = tableView.dequeueReusableCell(withIdentifier: "SelectAddressTableViewCell") as! SelectAddressTableViewCell
            seleteAddressCell.messagesDataDict = self.messagesDataDict
            seleteAddressCell.setupCellView(cellVM: pickupCellVM)
            seleteAddressCell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableview.beginUpdates()
                self.tableview.endUpdates()
                UIView.setAnimationsEnabled(true)
                self.tableview.layoutSubviews()
                self.tableview.layoutIfNeeded()
                self.tableviewHeightAnchor?.constant = self.tableview.contentSize.height
                self.updateRowHeight?(self.tableview.contentSize.height)
            }
            return seleteAddressCell
        }
     }
}

