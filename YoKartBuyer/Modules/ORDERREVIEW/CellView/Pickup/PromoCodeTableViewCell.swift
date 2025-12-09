//
//  PromoCodeTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PromoCodeTableViewCell: UITableViewCell {

    @IBOutlet weak var enterpromoCodeLbl: UITextField!
    @IBOutlet weak var removeBtn: UIButton!
    @IBOutlet weak var btnwidthAnchor: NSLayoutConstraint!
    
    @IBOutlet weak var leading: NSLayoutConstraint!
    @IBOutlet weak var trailing: NSLayoutConstraint!
    @IBOutlet weak var lblCouponValue: UILabel!
    @IBOutlet weak var viewBack: MSBView!
    
    var promoCode: CartDiscountCellViewModel?
   
    var isRemovePromoCode:((Bool) -> ())? = nil
    var isApplyPromoCode:((String) -> ())? = nil
    var didEndEditing:(() -> ())? = nil
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        enterpromoCodeLbl.delegate = self
        enterpromoCodeLbl.placeholder = "app_please_enter_Promo_code".localized
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    //
   
    func setupView(coupons: CartSectionsVM) {
        promoCode = coupons.promoCode
        viewBack.layer.cornerRadius = 10
        if coupons.promoCode?.couponCode != nil &&   coupons.promoCode?.couponCode != "" {
            removeBtn.setAttributedTitle("app_remove".localized.toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 12.0)!).addForgroundColor(.appThemeNavigationColor), for: .normal)
            let coupenApplied = "app_coupon_applied".localized
            let couponAppliedAttributedText = "\(coupenApplied) \((coupons.promoCode?.couponCode ?? "").uppercased())"//.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 10.0)!).addForgroundColor(.textBlackColor)
            let couponsavingTitle = "app_coupon_saving".localized
            let couponSavingValue = "\(coupons.promoCode?.couponsModel?.coupon_discount_total ?? "")"
            //"\("app_coupon_saving".localized) $\(coupons.promoCode?.couponsModel?.coupon_discount_value ?? "")".toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 12.0)!).addForgroundColor(.buttonbagroundColor)
            let combineTitleAndValue = "\(couponsavingTitle) \(couponSavingValue)".toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 12.0)!).addForgroundColor(.buttonbagroundColor)
           
            //enterpromoCodeLbl.attributedText = couponAppliedAttributedText
            enterpromoCodeLbl.attributedText = NSAttributedString(
                string: couponAppliedAttributedText,
                attributes: [NSAttributedString.Key.foregroundColor: UIColor.textBlackColor,NSAttributedString.Key.font: UIFont(name: DefaultFont.NunitoSansMedium.rawValue, size: 14)!]
            )
            btnwidthAnchor.constant = 65
            removeBtn.isHidden = false
//            lblCouponValue.attributedText = combineTitleAndValue
            lblCouponValue.isHidden = true
            
        } else {
            enterpromoCodeLbl.text = ""
            lblCouponValue.attributedText = "".toAttributedString()
            btnwidthAnchor.constant = 0
            removeBtn.isHidden = true
            removeBtn.setAttributedTitle("app_apply".localized.toAttributedString(), for: .normal)
        }
    }

    func setupView(cartSummary: ShippingSummeraySectionVM?) {
        promoCode = cartSummary?.promoCode
        viewBack.layer.cornerRadius = 10
        if cartSummary?.promoCode?.couponCode != nil &&   cartSummary?.promoCode?.couponCode != "" {
            removeBtn.setAttributedTitle("app_remove".localized.toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 12.0)!).addForgroundColor(.appThemeNavigationColor), for: .normal)
            let coupenApplied = "app_coupon_applied".localized
            let couponAppliedAttributedText = "\(coupenApplied) \((cartSummary?.promoCode?.couponCode ?? "").uppercased())"//.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 10.0)!).addForgroundColor(.textBlackColor)
            let couponsavingTitle = "app_coupon_saving".localized
            let couponSavingValue = "\(cartSummary?.promoCode?.couponsModel?.coupon_discount_total ?? "")"
            //"\("app_coupon_saving".localized) $\(coupons.promoCode?.couponsModel?.coupon_discount_value ?? "")".toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 12.0)!).addForgroundColor(.buttonbagroundColor)
            let combineTitleAndValue = "\(couponsavingTitle) \(couponSavingValue)".toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 12.0)!).addForgroundColor(.buttonbagroundColor)
           
            //enterpromoCodeLbl.attributedText = couponAppliedAttributedText
            enterpromoCodeLbl.attributedText = NSAttributedString(
                string: couponAppliedAttributedText,
                attributes: [NSAttributedString.Key.foregroundColor: UIColor.textBlackColor,NSAttributedString.Key.font: UIFont(name: DefaultFont.NunitoSansMedium.rawValue, size: 14)!]
            )
            btnwidthAnchor.constant = 65
            removeBtn.isHidden = false
            lblCouponValue.attributedText = combineTitleAndValue
            
        } else {
            enterpromoCodeLbl.text = ""
            lblCouponValue.attributedText = "".toAttributedString()
            btnwidthAnchor.constant = 0
            removeBtn.isHidden = true
            removeBtn.setAttributedTitle("app_apply".localized.toAttributedString(), for: .normal)
        }
    }
    
    
    @IBAction func removeBtnPress(_ sender: Any) {
        self.topMostController()?.view.endEditing(true)
        if promoCode?.couponCode != nil && promoCode?.couponCode != "" {
            isRemovePromoCode?(true)
        }
        else {
            isApplyPromoCode?(enterpromoCodeLbl.text ?? "")
        }
    }
}

extension PromoCodeTableViewCell : UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentText = (textField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        guard let stringRange = Range(range, in: currentText) else { return true }

        let updatedText = currentText.replacingCharacters(in: stringRange, with: string)

        if updatedText.count > 0 {
            removeBtn.isHidden = false
            btnwidthAnchor.constant = 65
        }
        else {
            btnwidthAnchor.constant = 0
            removeBtn.isHidden = true
        }
        return true
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        didEndEditing?()
    }
}
