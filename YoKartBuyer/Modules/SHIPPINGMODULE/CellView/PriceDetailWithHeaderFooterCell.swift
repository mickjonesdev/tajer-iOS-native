//
//  PriceDetailWithHeaderFooterCell.swift
//  YoKartBuyer
//
//  Created by iOS on 27/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PriceDetailWithHeaderFooterCell: UITableViewCell {

    @IBOutlet weak var layoutHeightTbl: NSLayoutConstraint!
    @IBOutlet weak var lblTotalValue: UILabel!
    @IBOutlet weak var lblTotalKey: UILabel!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var mainHeader: UIView!
    @IBOutlet weak var mainHeaderHeight: NSLayoutConstraint!
    
    
    var cartItemsDetailsVM: PaymentSummeryModel?
    var leading = 20.0
    var trailing = 20.0
    
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        self._registertableViewCell()
        // Initialization code
    }

    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    //MARK:- RegisterTableviewCells
    private func _registertableViewCell() {
        tblView.register(UINib.init(nibName: "PriceDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceDetailsTableViewCell")
        tblView.delegate = self
        tblView.dataSource = self
        self.selectionStyle = .none
        tblView.layoutSubviews()
        
    }
    func setupCellUI(cartItemsDetailsVM: PaymentSummeryModel?){
        self.cartItemsDetailsVM = cartItemsDetailsVM
        let cartValue = "\(cartItemsDetailsVM?.currencySymbol ?? "$")400"
        layoutHeightTbl.constant = CGFloat(30 * (self.cartItemsDetailsVM?.priceDetail?.count ?? 0))
        lblHeader.attributedText = "app_order_details".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        self.viewBack.layer.cornerRadius = 15
        self.lblTotalValue.attributedText = "\(cartItemsDetailsVM?.netPayable?.value ?? "")".toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        self.lblTotalKey.attributedText = "app_total".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        self.viewBack.layer.cornerRadius = 10
        self.layoutHeightTbl?.constant = CGFloat((self.cartItemsDetailsVM?.priceDetail?.count ?? 0)*30)
        
        tblView.reloadData{
            UIView.setAnimationsEnabled(false)
            self.tblView.beginUpdates()
            self.tblView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tblView.layoutSubviews()
            self.tblView.layoutIfNeeded()
            self.layoutHeightTbl?.constant = self.tblView.contentSize.height
            self.updateRowHeight?(self.tblView.contentSize.height)
        }
    }
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
}
//MARK:- TableView DataSource Method

extension PriceDetailWithHeaderFooterCell: UITableViewDataSource,UITableViewDelegate {
        
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 30
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.cartItemsDetailsVM?.priceDetail?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell") as! PriceDetailsTableViewCell
        let priceDetails = self.cartItemsDetailsVM?.priceDetail?[indexPath.row]
        cell.setupView(priceCellVM: priceDetails)
        cell.leading.constant = leading
        cell.trailing.constant = trailing
        cell.selectionStyle = .none
        return cell
        
    }
    
}
