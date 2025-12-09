//
//  OrderReviewGroupedTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 29/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewGroupedTVC: UITableViewCell {

    //@IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var layoutHeightStandardDelivery: NSLayoutConstraint!
    @IBOutlet weak var layoutHeightTable: NSLayoutConstraint!
    @IBOutlet weak var lblSDelivery: UILabel!
    @IBOutlet weak var imgSDelivery: UIImageView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var viewStandardDelivery: UIView!
    //@IBOutlet weak var shippingLabelHeight: NSLayoutConstraint!
    var productCellVm: ShippingReviewProductItemViewModel?
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        self.setupUi()
        self.registerCell()
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    func registerCell(){
        tableView.register(UINib(nibName: "ProductShipingDetailTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductShipingDetailTableViewCell")
    }
    func setupUi(){
        tableView.delegate = self
        tableView.dataSource = self
        self.tableView.removeAllSpace()
        self.viewStandardDelivery.backgroundColor = .lightGrayColor
        self.viewStandardDelivery.layer.cornerRadius = 5
    }
    func setupView(productCellVm: ShippingReviewProductItemViewModel?) {
        self.productCellVm = productCellVm
        let isphysicalProducts = productCellVm?.products?.first(where: {$0.isPhysicalProduct == "1"})
        if isphysicalProducts != nil {
            imgSDelivery.isHidden = false
            //shippingLabelHeight.constant = 35
            viewStandardDelivery.isHidden = false
            imgSDelivery.tintColor = .greemTranstationColor
            self.layoutHeightStandardDelivery.constant = 0
            self.viewStandardDelivery.isHidden = true
            if let mshipapi_label = productCellVm?.shippingRates?.first?.mshipapi_label{
                if mshipapi_label != ""{
                    lblSDelivery.attributedText = "\(mshipapi_label) (\(productCellVm?.chargesCost ?? "0.0"))".toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 11.0)!).addForgroundColor(.textBlackColor)
                    self.layoutHeightStandardDelivery.constant = 35
                    self.viewStandardDelivery.isHidden = false
                }
            }
            
        } else {
            imgSDelivery.isHidden = true
            //shippingLabelHeight.constant = 0
            viewStandardDelivery.isHidden = true
        }
        self.layoutHeightTable?.constant = CGFloat((productCellVm?.products?.count ?? 0)*200)
        tableView.reloadData{
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.layoutHeightTable?.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
        
    }
    
}
extension OrderReviewGroupedTVC:UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
    
extension OrderReviewGroupedTVC:UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return productCellVm?.products?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductShipingDetailTableViewCell")as!ProductShipingDetailTableViewCell
        cell.setupDataOrderReview(model: productCellVm?.products?[indexPath.row])
        cell.viewDivider.isHidden = false
        if indexPath.row == (productCellVm?.products?.count ?? 0)-1{
            cell.viewDivider.isHidden = true
        }
        return cell
    }
    
    
}
