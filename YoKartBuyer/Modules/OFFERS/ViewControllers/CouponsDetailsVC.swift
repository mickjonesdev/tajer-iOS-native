//
//  CouponsDetailsVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/22/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit


class CouponsDetailsVC: BaseVC {
    @IBOutlet weak var FlatDiscountLbl: UILabel!
    @IBOutlet weak var expireyKeyLbl: UILabel!
    @IBOutlet weak var expireyValueLbl: UILabel!
    @IBOutlet weak var detailskeyLbl: UILabel!
    @IBOutlet weak var maxOrderLbl: UILabel!
    @IBOutlet weak var minOrderLbl: UILabel!
    @IBOutlet weak var GotitBtn: MSBButton!
    @IBOutlet weak var mainViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var descriptionStaticLabel: UILabel!
    @IBOutlet weak var mainScrollView: UIScrollView!
    @IBOutlet weak var descrptionLabelTxt: UILabel!
    @IBOutlet weak var readMoreBtn: UIButton!
    
    var CouponData : Offers?
    var currency = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupDetaildata()
         _setupUI()
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(self.viewDidTapped(_:)))
        tapGesture.delegate = self
        self.view.addGestureRecognizer(tapGesture)
    }
    
    private func _setupUI(){
        FlatDiscountLbl.font = UIFont.appFont(.NunitoSansRegular, size: 17.0)
        expireyKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        expireyValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        detailskeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        maxOrderLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        minOrderLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        descriptionStaticLabel.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        descrptionLabelTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        readMoreBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        GotitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self._resetViewHeight()
        }
    }
    
    //MARK:- Tap Gesture Action on Image View
    @objc  func viewDidTapped(_ sender:AnyObject){
       self.dismiss(animated: true, completion: nil)
    }
    
    func setupDetaildata(){
        readMoreBtn.setTitle("app_read_more".localized, for: .normal)
        readMoreBtn.tintColor = UIColor.appThemeNavigationColor
        descrptionLabelTxt.text = "app_description".localized
        expireyKeyLbl.text = "app_expiry_date".localized
        detailskeyLbl.text = "app_details".localized
       // desctionTxtView.text =  "Description".localized
        GotitBtn.backgroundColor = UIColor.buttonbagroundColor
        GotitBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        GotitBtn.setTitle("app_caption_copy".localized, for: .normal)
        descriptionStaticLabel.text = "app_description".localized
        if CouponData?.coupon_description == "" {
            descriptionStaticLabel.isHidden = true
        }
        if CouponData?.coupon_discount_in_percent == "1"{
            FlatDiscountLbl.text = "\("app_enjoy".localized) \(CouponData?.coupon_discount_value! ?? "")% \("app_off".localized) \("app_condition_apply".localized)."
         }
        else{
            FlatDiscountLbl.text = "\("app_enjoy".localized) \(currency)\(CouponData?.coupon_discount_value! ?? "") \("app_condition_apply".localized)."
        }
        if CouponData?.coupon_end_date == "0000-00-00"{
           expireyValueLbl.text = "app_n_a".localized
        }
        else{
           expireyValueLbl.text = CouponData?.coupon_end_date
        }
        if CouponData?.coupon_discount_in_percent == "1"{
            maxOrderLbl.text = "\(CouponData?.coupon_discount_value ?? "")% \("app_off".localized)  \("app_upto".localized)\(" ")\(CouponData?.coupon_max_discount_value! ?? "")"
            //\(currency)
        }
        else{
            maxOrderLbl.text = "\("app_flat".localized) \(CouponData?.coupon_discount_value! ?? "") \("app_off".localized)."
            //\(currency)
        }
        minOrderLbl.text = "\("app_minorder".localized) \(CouponData?.coupon_min_order_value! ?? "") "
        //\(currency)
        descrptionLabelTxt.text = CouponData?.coupon_description
        if descrptionLabelTxt?.calculateMaxLines() ?? 0 <= 3 {
            readMoreBtn.isHidden = true
        } else {
            readMoreBtn.isHidden = false
        }
     }
    @IBAction func readMoreBtnPress(_ sender: Any) {
        descrptionLabelTxt.numberOfLines = 0
        readMoreBtn.isHidden = true
        self._resetViewHeight()
    }
    
    @IBAction func gotItBtnActn(_ sender: Any) {
        UIPasteboard.general.string = self.CouponData?.coupon_code
        currentViewController?.showToast(withMessage: "app_Copied".localized)
        self.dismiss(animated: true, completion: nil)
    }
    
    private func _resetViewHeight() {
            UIView.animate(withDuration: 0.1, animations: {
                let newHeight = self.mainScrollView.contentSize.height
                let maxHeight = self.view.frame.size.height - 60
                self.mainViewHeightAnchor.constant = newHeight > maxHeight ? maxHeight : newHeight
                self.view.layoutIfNeeded()
            })
    }

}


extension CouponsDetailsVC {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        return touch.view == gestureRecognizer.view
    }
}


/*
 desctionTxtView?.attributedText = CouponData?.coupon_description?.htmlStringToAttributedString().setFont(font: .systemFont(ofSize: 14.0))
 let readMoreTextAttributes: [NSAttributedString.Key: Any] = [
 NSAttributedString.Key.foregroundColor: view.tintColor,
 NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14.0)
 ]
 
 
 desctionTxtView.maximumNumberOfLines = 3
 desctionTxtView.shouldTrim = true
 desctionTxtView.attributedReadMoreText = NSAttributedString(string: "... Read more", attributes: readMoreTextAttributes)
 
 desctionTxtView.onSizeChange = { _ in
 self._resetViewHeight()
 }
*/
