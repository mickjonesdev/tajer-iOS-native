//
//  OrderReviewListingTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/12/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewListingTableViewCell: UITableViewCell {
   
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    
    //MARK:- Variables
    
    var reviewCelltype: orderReview?
    var index = 0
    var cartProductVm: ProductItemSectionViewModel?
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    var isReloadtableview: ((Bool) ->())?
    var isTypePickup = false
    override func awakeFromNib() {
        super.awakeFromNib()
        tableView.backgroundColor = .clear
        contentView.backgroundColor = .clear
         _tableViewMethods()
        _registerTableViewCell()
        if #available(iOS 15.0, *) {
            self.tableView.sectionHeaderTopPadding = 0
        } else {
            // Fallback on earlier versions
        }
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupView(cartModel: ProductItemSectionViewModel) {
        cartProductVm = cartModel
        tableView.reloadData()
        tableView.layoutSubviews()
        tableViewHeightAnchor.constant = tableView.contentSize.height
        self.tableViewHeightAnchor?.constant = CGFloat(((cartProductVm?.cartProducts.count ?? 0) + 1)*200)
        tableView.reloadData{
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.tableViewHeightAnchor?.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
    }
    
    
    
    private func _tableViewMethods() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.layer.cornerRadius = 8
    }
    
   
    
    
    private func _registerTableViewCell() {
        tableView.register(UINib.init(nibName: "ProductShipingDetailTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductShipingDetailTableViewCell")
        tableView.register(UINib.init(nibName: "OrderReviewPickupAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderReviewPickupAddressTableViewCell")
        tableView.register(UINib.init(nibName: "OrderReviewTableViewCellSection", bundle: nil), forCellReuseIdentifier: "OrderReviewTableViewCellSection")
    }
    
   
}

//MARK:- TableView Delaget Methods

extension OrderReviewListingTableViewCell: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 45
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- TableView DataSource Methods

extension OrderReviewListingTableViewCell: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if cartProductVm?.cartProducts[section].productVM?.is_physical_product  ==  "1"{
            return (cartProductVm?.cartProducts.count ?? 0) + 1
        }else{
            return cartProductVm?.cartProducts.count ?? 0
        }

    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewTableViewCellSection") as! OrderReviewTableViewCellSection
        cell.containerView.backgroundColor = .black
        cell.shopNameLbl.textColor = .buttonTextColor
        cell.shopNameLbl.text = cartProductVm?.shopInfo.shopName
        cell.addItemDetailLbl.text = "\("app_you_selected".localized) \( cartProductVm?.shopInfo.productCount ?? "0") \("app_items_in_your_cart".localized)"
        return cell.contentView
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if indexPath.row !=  (cartProductVm?.cartProducts.count ?? 0) {
//            let orderItemCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewItemTableViewCell", for: indexPath) as! OrderReviewItemTableViewCell
//            let productVm = cartProductVm?.cartProducts[indexPath.row]
//            orderItemCell.setupView(productVm: productVm)
//            orderItemCell.currency = cartProductVm?.currency
//            orderItemCell.selectionStyle = .none
//            return orderItemCell
            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductShipingDetailTableViewCell")as!ProductShipingDetailTableViewCell
            cell.isTypePickup = self.isTypePickup
            cell.setupDataPickupCartOreder(model: cartProductVm?.cartProducts[indexPath.row])
            cell.productImage.contentMode = .scaleAspectFit
            return cell
        } else {
            let pickupAddresCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewPickupAddressTableViewCell", for: indexPath) as! OrderReviewPickupAddressTableViewCell
            pickupAddresCell.isExpandAddress = { index in
                self.cartProductVm?.pickupInfo.isExandable?.toggle()
                self.tableView.reloadData{
                    self.tableView.beginUpdates()
                    self.tableView.endUpdates()
                    self.tableView.layoutSubviews()
                    self.tableView.layoutIfNeeded()
                    self.tableViewHeightAnchor?.constant = self.tableView.contentSize.height
                    self.isReloadtableview?(true)
                }
//                self.tableView.beginUpdates()
//                self.tableView.endUpdates()
//                self.tableView.layoutSubviews()
//                self.tableViewHeightAnchor.constant = self.tableView.contentSize.height
//                self.isReloadtableview?(true)
//                self.tableView.beginUpdates()
//                self.tableView.endUpdates()
//                self.tableView.layoutSubviews()
//                self.tableView.layoutIfNeeded()
//                self.tableViewHeightAnchor?.constant = self.tableView.contentSize.height
//                self.updateRowHeight?(self.tableView.contentSize.height)
            }
            
            pickupAddresCell.selectionStyle = .none
            let pickupAddressVm = cartProductVm?.pickupInfo
            pickupAddresCell.setupView(addressVm: pickupAddressVm)
            return pickupAddresCell
        }
     }
    
    
}



