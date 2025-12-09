//
//  ShippingOrderReviewProductGroupCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/12/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ShippingOrderReviewProductGroupCell: UITableViewCell {
   
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var tableViewHeightAnchor: NSLayoutConstraint!
    
    //MARK:- variable
    
    var itemCellVm: ShippingOrderItemSectionViewModel?
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        _tableViewMethods()
        _registerTableViewCell()
        self.tableView.removeAllSpace()
    }
    
    func setupView(cartVm: ShippingOrderItemSectionViewModel) {
        itemCellVm = cartVm
        tableView.reloadData()
        self.contentView.layoutIfNeeded()
    }
    
    
    private func _registerTableViewCell() {
        tableView.register(UINib.init(nibName: "OrderReviewSingleTVC", bundle: nil), forCellReuseIdentifier: "OrderReviewSingleTVC")
        tableView.register(UINib.init(nibName: "OrderReviewGroupedTVC", bundle: nil), forCellReuseIdentifier: "OrderReviewGroupedTVC")
        tableView.register(UINib.init(nibName: "OrderReviewTableViewCellSection", bundle: nil), forCellReuseIdentifier: "OrderReviewTableViewCellSection")
        
    }
    
    private func _tableViewMethods() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
        tableView.layer.cornerRadius = 10
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}


//MARK:- Tableview Delegate Methods

extension ShippingOrderReviewProductGroupCell: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 45
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- Tableview DataSouce Method

extension ShippingOrderReviewProductGroupCell: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return itemCellVm?.cartReviewProducts?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewTableViewCellSection") as! OrderReviewTableViewCellSection
        cell.containerView.backgroundColor = .textBlackColor
        cell.shopNameLbl.textColor = .buttonTextColor
        cell.shopNameLbl.attributedText = (itemCellVm?.shoptitle ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
        let count = itemCellVm?.cartReviewProducts?.compactMap({ $0.products}).count
        cell.addItemDetailLbl.text = "\("app_you_selected".localized) \( count?.toString ?? "0") \("app_items_in_your_cart".localized)"
        return cell.contentView
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let productListVm = itemCellVm?.cartReviewProducts?[indexPath.row] else { return UITableViewCell() }
        //guard let shippingType = productListVm.shippingType else { return UITableViewCell() }
        let orderLblCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewGroupedTVC", for: indexPath) as! OrderReviewGroupedTVC
        orderLblCell.setupView(productCellVm: productListVm)
        orderLblCell.selectionStyle = .none
        //orderLblCell.layer.cornerRadius = 0
        orderLblCell.updateRowHeight = { [unowned self] rowHeight in
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.tableViewHeightAnchor?.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
        orderLblCell.viewStandardDelivery.isHidden = false
        
        if productListVm.products?.first?.isDigitalProduct == "1"{
            orderLblCell.viewStandardDelivery.isHidden = true
        }

//        if indexPath.row == (itemCellVm?.cartReviewProducts?.count ?? 0)-1{
//            orderLblCell.contentView.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
//            orderLblCell.contentView.layer.cornerRadius = 10
//        }
        return orderLblCell
//        switch shippingType {
//
//        case .orderLableShipping:
//            let orderLblCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewGroupedTVC", for: indexPath) as! OrderReviewGroupedTVC
//            orderLblCell.setupView(productCellVm: productListVm)
//            orderLblCell.selectionStyle = .none
//            return orderLblCell
//
//        case .shopLabelShipping:
//            let shopLblCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewGroupedTVC", for: indexPath) as! OrderReviewGroupedTVC
//            shopLblCell.setupView(productCellVm: productListVm)
//            shopLblCell.selectionStyle = .none
//            return shopLblCell
//
//        case .productLabelShipping:
//            let productLblCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewSingleTVC", for: indexPath) as! OrderReviewSingleTVC
//            productLblCell.setupView(productCellVm: productListVm)
//            productLblCell.selectionStyle = .none
//            return productLblCell
//        }
        
    }
    
    
}
