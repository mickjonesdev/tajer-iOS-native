//
//  CouponItemsTblViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/7/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class CouponItemsTblViewCell: UITableViewCell {

    @IBOutlet weak var couponImage: MSBImageView!
    @IBOutlet weak var couponsDesc: UILabel!
    @IBOutlet weak var expireDate: UILabel!
    @IBOutlet weak var termsconditionLbl: UILabel!
    @IBOutlet weak var infoBtn: UIButton!
    @IBOutlet weak var couponsLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        couponsLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 18.0)
        couponsDesc.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        expireDate.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        termsconditionLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }
    
    func couponsData(offersData: Offers?, cureency: String) {
        couponsLbl.text = offersData?.coupon_code
        couponsLbl.textColor = .textBlackColor
        
        if offersData?.coupon_discount_in_percent == "1"{
            let discount = offersData?.coupon_discount_value?.toFloat
            let dic = String(format:"%.f", discount!)
            couponsDesc.text =  dic + "%" + " " + "app_off".localized + " " + "("  + "app_minorder".localized  + " " + (offersData?.coupon_min_order_value)! + ")"
            //+   " " + cureency
        } else {
            couponsDesc.text = cureency + "" + (offersData?.coupon_discount_value)! + " " + "off"  + " " + "("  + "Min Order:"  + " " + (offersData?.coupon_min_order_value)! + ")"
            //+ " " + cureency
        }
        if offersData?.coupon_end_date == "0000-00-00"{
            expireDate.text = "app_expire_on".localized + " " + " " + "app_n_a".localized
        } else {
            let expiryDateStr: NSMutableAttributedString = "\("app_expire_on".localized) ".toAttributedString()
            let expiryEndDate: NSMutableAttributedString = (offersData?.coupon_end_date ?? "N/A").toAttributedString().addForgroundColor(.redThemeColor)
            expiryDateStr.append(expiryEndDate)
            self.expireDate.attributedText = expiryDateStr            
        }
        if let url = URL(string: offersData?.offerImage ?? "") {
            couponImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
