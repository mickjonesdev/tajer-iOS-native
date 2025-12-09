//
//  GiftCardListTableViewCell.swift
//  YoKartBuyer
//
//  Created by iOS on 22/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import UIKit

class GiftCardListTableViewCell: UITableViewCell {

    @IBOutlet weak var lblOrderAmountValue: UILabel!
    @IBOutlet weak var lblOrderAmount: UILabel!
    @IBOutlet weak var viewSuper: UIView!
    @IBOutlet weak var lblOrderID: UILabel!
    @IBOutlet weak var lblOrderIDValue: UILabel!
    @IBOutlet weak var lblGiftCode: UILabel!
    @IBOutlet weak var lblGiftCodeValue: UILabel!
    @IBOutlet weak var lblReceiverName: UILabel!
    @IBOutlet weak var lblReceiverNameValue: UILabel!
    @IBOutlet weak var lblReceiverEmail: UILabel!
    @IBOutlet weak var lblReceiverEmailValue: UILabel!
    @IBOutlet weak var lblPaymentStatus: UILabel!
    @IBOutlet weak var lblPaymentStatusValue: UILabel!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var lblStatusValue: UILabel!
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setData(data:GiftCardsArrModel?,orderPaymentStatusArr:[String]?,useStatusArr:[String]?){
        self.selectionStyle = .none
        self.viewSuper.layer.borderColor = UIColor.black.cgColor
        self.viewSuper.layer.borderWidth = 1
        self.viewSuper.view3dEffect()
        
        lblOrderAmount.attributedText = "app_amount".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblOrderAmountValue.attributedText = "\(data?.order_net_amount ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        
        lblOrderID.attributedText = "app_order_id".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblOrderIDValue.attributedText = data?.ogcards_order_id?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        
        lblGiftCode.attributedText = "app_gift_code".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblGiftCodeValue.attributedText = data?.ogcards_code?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        
        
        lblReceiverName.attributedText = "app_receiver_name".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblReceiverNameValue.attributedText = data?.ogcards_receiver_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        
        
        lblReceiverEmail.attributedText = "app_receiver_email".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblReceiverEmailValue.attributedText = data?.ogcards_receiver_email?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        
        
        lblPaymentStatus.attributedText = "app_payment_status".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblPaymentStatusValue.attributedText = orderPaymentStatusArr?[data?.order_payment_status?.toInt ?? 0].toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        
        
        lblStatus.attributedText = "app_status".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblStatusValue.attributedText = useStatusArr?[data?.ogcards_status?.toInt ?? 0].toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
                
    }
    
}
