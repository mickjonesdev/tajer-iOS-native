//
//  OrderReviewSingleProductTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/12/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewSingleProductTableViewCell: UITableViewCell {
    
    
    //MARK:- IBOutlets
    @IBOutlet private weak var productImageview: MSBImageView!
    @IBOutlet private weak var productTitle: UILabel!
    @IBOutlet private weak var optionLbl: UILabel!
    @IBOutlet private weak var shippingChargesLbl: UILabel!
    @IBOutlet private weak var truckShippingImg: UIImageView!
    @IBOutlet weak var imageHeightAnchor: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Initialization code
    }
    
    func setupOrderReview(productCellVm: ShippingReviewProductItemViewModel?) {
        let productDetails = productCellVm?.products?.first
        productImageview.sd_setImage(with: productDetails?.productImage, placeholderImage: nil, options: [], progress: nil, completed: nil)
        productTitle.attributedText = productDetails?.title?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        optionLbl.attributedText = "\(productDetails?.price ?? "0.0")".toAttributedString().addForgroundColor(.greemTranstationColor).setFont(font: UIFont.appFont(.NunitoSansBold, size: 13.0)!)
        truckShippingImg.tintColor = .greemTranstationColor
        if productDetails?.isPhysicalProduct != "0" {
            truckShippingImg.isHidden = false
            imageHeightAnchor.constant = 25
            truckShippingImg.tintColor = .greemTranstationColor
            shippingChargesLbl.attributedText = "\(productCellVm?.shippingRates?.first?.mshipapi_label ?? "") (\(productCellVm?.currency ?? "$")\(productCellVm?.chargesCost ?? "0.0"))".toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
        } else {
            truckShippingImg.isHidden = true
            imageHeightAnchor.constant = 0
        }
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
