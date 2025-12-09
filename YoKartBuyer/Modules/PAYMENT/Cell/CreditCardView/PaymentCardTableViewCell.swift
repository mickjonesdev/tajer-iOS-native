//
//  PaymentCardTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/24/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PaymentCardTableViewCell: UITableViewCell {
    @IBOutlet weak var cardImgView: UIImageView!
    @IBOutlet weak var cardNameLbl: UILabel!
    @IBOutlet weak var accountNumberLbl: UILabel!
    @IBOutlet weak var customerNameLbl: UILabel!
    @IBOutlet weak var validityKeyLbl: UILabel!
    @IBOutlet weak var validityValueLbl: UILabel!
    @IBOutlet weak var radioBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        cardNameLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        customerNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        validityKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        validityValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        accountNumberLbl.font = UIFont.appFont(.NunitoSansBold, size: 19.0)
    }
    
    func setupPaymentCardViewUI(cardListData: StripeCardModel) {
        cardImgView.image = cardListData.brand?.cardImage
        customerNameLbl.text = cardListData.name
        cardNameLbl.text = cardListData.brand?.cardName
        validityKeyLbl.text = "app_validity".localized
       
        let expMon = cardListData.exp_year!.count >= 1 ? "0\(cardListData.exp_month ?? "")" : cardListData.exp_month
        validityValueLbl.text = (expMon ?? "") + "/" + cardListData.exp_year!
        
        if cardListData.brand?.cardName == "American Express"{
            accountNumberLbl.text = "XXXX XXXXXX X" + "" + (cardListData.last4 ?? "")
        } else {
            accountNumberLbl.text = "XXXX XXXX XXXX" + " " + (cardListData.last4 ?? "")
        }
        radioBtn.tintColor = .appThemeNavigationColor
        radioBtn.setImage(cardListData.isCardDeafultSeleted ? UIImage(named: "radio_click") : UIImage(named: "radio_unclick"), for: .normal)
     }
    
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
