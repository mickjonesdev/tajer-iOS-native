
//
//  SaveForLaterHeaderView.swift
//  YoKartBuyer
//
//  Created by Mac on 8/13/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class SaveForLaterHeaderTableViewCell: UITableViewCell {
    @IBOutlet weak var stackLeadingconstant: NSLayoutConstraint!
    @IBOutlet weak var stackTrailingConstant: NSLayoutConstraint!
    @IBOutlet weak var showItemView: UIView!
    @IBOutlet weak var saveForLaterHeaderView: UIView!
    @IBOutlet weak var saveForLaterHeaderLbl: UILabel!
    @IBOutlet weak var showItemLbl: UILabel!
    @IBOutlet weak var saveItemImg: UIImageView!
    @IBOutlet weak var viewinner: UIView!
    @IBOutlet weak var showBtn: UIButton!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var leading: NSLayoutConstraint!
    @IBOutlet weak var top: NSLayoutConstraint!
    @IBOutlet weak var bottom: NSLayoutConstraint!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        //contentView.backgroundColor = .appBaggroundColor
        viewBack.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        viewBack.layer.cornerRadius = 10
        // Initialization code
    }
    
    func setupView(cellTYpe: CartItemsModel, count: Int) {
        self.layoutIfNeeded()
        self.layoutSubviews()
        self.leading.constant = 0
        self.stackLeadingconstant.constant = 15
        self.stackTrailingConstant.constant = 15
        DispatchQueue.main.async {
            let itemsStr = count == 1 ? String("app_items".localized.dropLast()) : "app_items".localized
            if cellTYpe == .saveForLaterHeader {
                self.saveForLaterHeaderView.isHidden = true
                self.stackLeadingconstant.constant = 15
                self.stackTrailingConstant.constant = 15
                //self.showItemView.layer.cornerRadius = 8
                self.viewinner.layer.cornerRadius = 8
                
                self.showItemLbl.attributedText = "\("app_you_have".localized) \(count) \(itemsStr) \("app_saved_for_later".localized)".toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
                self.showBtn.setAttributedTitle("app_show".localized.toAttributedString().setAlign(align: .left).addUnderline().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.appThemeNavigationColor), for: .normal)
                //self.showItemView.ticketView()
                self.viewinner.ticketView()
                self.showItemView.isHidden = false
                //self.viewinner.isHidden = false
                
                //showBtn.tintColor = .greemTranstationColor
                //showBtn.setTitleColor(.greemTranstationColor, for: .normal)
            } else if ( cellTYpe == .saveforLaterItems) {
                //\(itemsStr)
                self.saveForLaterHeaderView.isHidden = false
                self.saveForLaterHeaderLbl.attributedText = "\("app_save_for_later".localized) (\(count))".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
                self.showItemView.isHidden = true
                self.stackLeadingconstant.constant = 15
                self.stackTrailingConstant.constant = 15
            }
        }
        self.layoutIfNeeded()
        self.saveForLaterHeaderView.layoutIfNeeded()
    }
    
    func setupView(type: CartListSectionType) {
        showItemView.isHidden = true
        self.leading.constant = 0
        self.saveForLaterHeaderView.isHidden = false
        self.stackLeadingconstant.constant = 15
        self.top.constant = 0
        self.bottom.constant = 0
        switch type {
        case .nonDeliverable,.avilable,.saveforLater,.cartPrice,.emptyCartView,.showSaveforLaterItems:
            break
        case .addPromoCode:
            self.stackLeadingconstant.constant = 15
            self.saveForLaterHeaderLbl.attributedText = "app_apply_coupon_code".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        case .address:
            self.stackLeadingconstant.constant = 15
            self.saveForLaterHeaderLbl.attributedText = "app_shipping_details".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        case .priceDetailsArray:
            self.stackLeadingconstant.constant = 15
            self.saveForLaterHeaderLbl.attributedText = "app_order_details".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        case .tax:
            self.top.constant = 15
            self.bottom.constant = 15
            self.saveForLaterHeaderLbl.numberOfLines = 0
            let bigText = NSAttributedString(string: "app_notes".localized, attributes: [.font: UIFont.appFont(.NunitoSansSemiBold, size: 16)!])
            let newline = NSAttributedString(string: "\n\n",attributes: [.font: UIFont.appFont(.NunitoSansRegular, size: 10)!])
            let smallText = NSAttributedString(string: "app_cart_note".localized, attributes: [.font: UIFont.appFont(.NunitoSansMedium, size: 11)!,.foregroundColor: UIColor.darkGray])
            let finalText = NSMutableAttributedString()
            finalText.append(bigText)
            finalText.append(newline)
            finalText.append(smallText)
            saveForLaterHeaderLbl.attributedText = finalText
        case .shippingGuideLine:
            break
        case .deliveryType:
            break
        case .rewardsPoints:
            break
        case .walletMoney:
            break
        case .addCardForm:
            break
        case .saveCardList:
            break
        case .activePlugins:
            self.saveForLaterHeaderLbl.attributedText = "app_choose_payment_method".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 10.0)!).addForgroundColor(.darkGray.withAlphaComponent(0.8))
        case .loader:
            break
        case .placeOrderButton:
            break
        }
        print(saveForLaterHeaderLbl.text ?? "")
        self.layoutIfNeeded()
        self.saveForLaterHeaderView.layoutIfNeeded()
    }
    
    func setupNewView(type: ShippingSummarySections) {
        showItemView.isHidden = true
        self.leading.constant = 15
        switch type {
        case .coupon:
            self.saveForLaterHeaderLbl.attributedText = "app_apply_coupon_code".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        case .address:
            self.saveForLaterHeaderLbl.attributedText = "app_shipping_details".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        case .price:
            self.saveForLaterHeaderLbl.attributedText = "app_order_details".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        case .tax:
            self.saveForLaterHeaderLbl.numberOfLines = 0
            self.saveForLaterHeaderLbl.attributedText = "app_cart_note".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 10.0)!).addForgroundColor(.darkGray.withAlphaComponent(0.8))
        default:
            break
        }
        self.layoutIfNeeded()
        self.saveForLaterHeaderView.layoutIfNeeded()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
