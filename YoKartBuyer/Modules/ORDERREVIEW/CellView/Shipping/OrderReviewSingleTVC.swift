//
//  OrderReviewSingleTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 29/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewSingleTVC: UITableViewCell {
    @IBOutlet weak var layoutHeightTable: NSLayoutConstraint!
    @IBOutlet weak var lblSDelivery: UILabel!
    @IBOutlet weak var imgSDelivery: UIImageView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var viewStandardDelivery: UIView!
    //@IBOutlet weak var shippingLabelHeight: NSLayoutConstraint!
    var productCellVm: ShippingReviewProductItemViewModel?
    override func awakeFromNib() {
        super.awakeFromNib()
        tableView.delegate = self
        tableView.dataSource = self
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
    func setupView(productCellVm: ShippingReviewProductItemViewModel?) {
        self.productCellVm = productCellVm
        let isphysicalProducts = productCellVm?.products?.first(where: {$0.isPhysicalProduct == "1"})
        if isphysicalProducts != nil {
            imgSDelivery.isHidden = false
            //shippingLabelHeight.constant = 35
            viewStandardDelivery.isHidden = false
            imgSDelivery.tintColor = .greemTranstationColor
            lblSDelivery.attributedText = "\(productCellVm?.shippingRates?.first?.mshipapi_label ?? "") (\(productCellVm?.chargesCost ?? "0.0"))".toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 11.0)!).addForgroundColor(.textBlackColor)
        } else {
            imgSDelivery.isHidden = true
            //shippingLabelHeight.constant = 0
            viewStandardDelivery.isHidden = true
        }
        tableView.reloadData{
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.tableView.estimatedRowHeight = CGFloat(100 * (productCellVm?.products?.count ?? 0))
            self.layoutHeightTable.constant = self.tableView.contentSize.height
        }
    }
    
}
extension OrderReviewSingleTVC:UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
    
extension OrderReviewSingleTVC:UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return productCellVm?.products?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductShipingDetailTableViewCell")as!ProductShipingDetailTableViewCell
        cell.setupDataOrderReview(model: productCellVm?.products?[indexPath.row])
        
        return cell
    }
    
}
