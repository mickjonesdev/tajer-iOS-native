//
//  SelectAddressTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class SelectAddressTableViewCell: UITableViewCell {
    
    @IBOutlet  var productcollectionView: UICollectionView! {
        didSet {
            guard let collectionView = self.productcollectionView else {return}
            collectionView.register(UINib(nibName: "ProductGroupingCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductGroupingCollectionViewCell")
            collectionView.dataSource = self
            collectionView.delegate = self
        }
    }
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var chooseAddressBtn: MSBButton!
    @IBOutlet weak var layoutHeightTableView: NSLayoutConstraint!
    
    @IBOutlet weak var layoutHeigtChooseAddress: NSLayoutConstraint!
    var productscellVM: PickupSummarySectionViewModels?
    var delegate: SelectTimeSlotDelegate?
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    var messagesDataDict : [String:String] = [:]
    override func awakeFromNib() {
        super.awakeFromNib()
        chooseAddressBtn.backgroundColor = .white
        chooseAddressBtn.layer.cornerRadius = 5
        chooseAddressBtn.layer.borderColor = UIColor.black.cgColor
        chooseAddressBtn.layer.borderWidth = 1
        chooseAddressBtn.setTitleColor(.textBlackColor, for: .normal)
        //registerCollectionViewCell()
        //_setupCollectionViewMethods()
        self._registerTableViewViewCell()
        _setupTableViewViewMethods()
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0
        } else {
            // Fallback on earlier versions
        }
        // Initialization code
    }
    
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    private func _setupCollectionViewMethods() {
       
    }
    private func _setupTableViewViewMethods() {
        self.tableView.dataSource = self
        self.tableView.delegate = self
    }
    private func _registerTableViewViewCell() {
        tableView.register(UINib.init(nibName: "ProductShipingDetailTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductShipingDetailTableViewCell")
    }
     func registerCollectionViewCell() {
        //productcollectionView.register(UINib.init(nibName: "ProductGroupingCollectionViewCell".self, bundle: nil), forCellWithReuseIdentifier: "ProductGroupingCollectionViewCell")
    }
    
    func setupCellView(cellVM: PickupSummarySectionViewModels?) {
        productscellVM = cellVM
        chooseAddressBtn.setTitle("app_choose_pickup_address".localized, for: .normal)
//        tableView.reloadData {
//            self.tableView.layoutIfNeeded()
//            self.tableView.layoutSubviews()
//            self.layoutHeightTableView.constant = CGFloat(100 * (self.productscellVM?.products?.count ?? 0))
//            self.tableView.reloadData()
//        }
        self.layoutHeightTableView.constant = CGFloat(200 * (self.productscellVM?.products?.count ?? 0))
        tableView.reloadData{
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.layoutHeightTableView?.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
        //self.layoutHeigtChooseAddress.constant = 40
        //self.chooseAddressBtn.isHidden = false
//        if let productsAll = self.productscellVM?.products{
//            if productsAll.contains(where: {$0.productVM?.is_physical_product != "1" }){
//                self.layoutHeigtChooseAddress.constant = 0
//                self.chooseAddressBtn.isHidden = true
//            }
//        }
        //productcollectionView.reloadData()
    }
    
    
    
    @IBAction func choosePickupAddressBtnPress(_ sender: Any) {
        if  let pickaddressListVM = productscellVM?.pickupAddress ,pickaddressListVM.count != 0 {
            Utils.topViewController()?.openpickupAddressListing(pickupaddressListModel: pickaddressListVM, pickupBy: productscellVM?.pickupBy ?? "", delegate: delegate, cellVM: productscellVM!)
        }
       
    }
}

//MARK:- CollectionView Delegate Methods

extension SelectAddressTableViewCell: UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 40, height: 40)
    }
    
}

//MARK:- CollectionView dataSource Method

extension SelectAddressTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return productscellVM?.products?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductGroupingCollectionViewCell", for: indexPath) as! ProductGroupingCollectionViewCell
        let productModel = productscellVM?.products?[indexPath.item]
        if let url = productModel?.productImageUrl {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
}

extension SelectAddressTableViewCell: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return productscellVM?.products?.count ?? 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductShipingDetailTableViewCell")as!ProductShipingDetailTableViewCell
        cell.messagesDataDict = self.messagesDataDict
        cell.setupDataPickup(model: productscellVM?.products?[indexPath.row])
        self.layoutHeigtChooseAddress.constant = 0
        self.chooseAddressBtn.isHidden = true
        if productscellVM?.products?[indexPath.row].productVM?.is_physical_product == "1"{
            self.layoutHeigtChooseAddress.constant = 40
            self.chooseAddressBtn.isHidden = false
        }
        cell.viewDivider.isHidden = false
        if indexPath.row == (productscellVM?.products?.count ?? 0)-1{
            cell.viewDivider.isHidden = true
        }
        cell.updateRowHeight = {
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.layoutHeightTableView.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
        return cell
    }

}

//MARK:- TableView Delegate Methods
extension SelectAddressTableViewCell: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}
