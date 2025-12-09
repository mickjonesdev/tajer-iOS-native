//
//  WholeSaleTVc.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 06/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class WholeSaleTVc: UITableViewCell {
    
    
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewDivider: UIView!
    var volumDiscount : VolumeDiscountRows?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
           // Configure the view for the selected state
    }
    
    func setupVolumDiscountView(discountModel cellVM : VolumeDiscountRows) {
        volumDiscount = cellVM
        
                   
        let appBuy =  "\("app_buy".localized) \(cellVM.voldiscount_min_qty ?? "") \("app_or_more".localized)"
        lblTitle.attributedText = appBuy.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.blackLight)
    
        let space = " ".toAttributedString()
        let off = "app_off".localized
        let finalprices = cellVM.price //Utils.topViewController()?.getFormattedPrice(cost: cellVM.theprice ?? "") ?? ""
        let orginalPrice  = cellVM.theprice

        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: finalprices ?? "" )
        let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice.append(space)
        if let discount = cellVM.voldiscount_percentage?.emptyIsNIL {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(orginalPrice ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discountFormate = "(\(discount)% \(off))"
            let discount = discountFormate.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice.append(discount)
       }
        lblPrice.attributedText = productCombinedPrice
        
        
//        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: cellVM.theprice ?? "")
//        let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!)
//        productCombinedPrice.append(space)
//        if let discount = cellVM.discount?.emptyIsNIL {
//            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(cellVM.selprod_price ?? "")" )
//            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
//            productCombinedPrice.append(originalPrice)
//            productCombinedPrice.append(space)
//            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.redThemeColor)
//            productCombinedPrice.append(discount)
//        }
//        lblPrice.attributedText = productCombinedPrice
        
        
    }
}
