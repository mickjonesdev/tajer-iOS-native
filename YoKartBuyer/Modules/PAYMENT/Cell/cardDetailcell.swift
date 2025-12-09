//
//  cardDetailcell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class cardDetailcell: UITableViewCell {
    @IBOutlet weak var lblCardType: UILabel!
    @IBOutlet weak var lblCardNumber: UILabel!
    @IBOutlet weak var lblCardholderName: UILabel!
    @IBOutlet weak var lblExpireDate: UILabel!
    @IBOutlet weak var BtnRadio: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        lblCardType.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        lblCardholderName.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        lblExpireDate.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        lblCardNumber.font = UIFont.appFont(.NunitoSansBold, size: 19.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func setDeafultBtnPress(_ sender: Any) {
        
    }
    
    //MARK:- Set Card UI
    func setupCardListUI(cardList: StripeCardModel) {
        lblCardType.text = cardList.brand?.cardName
        lblCardNumber.text = "XXXX XXXX XXXX" + " " + (cardList.last4 ?? "")
       // lblCardholderName.text = cardList.name ?? "Nitesh"
        lblCardholderName.text = "Nitesh"
        let expire = cardList.exp_month! + "/" + cardList.exp_year!
        lblExpireDate.text = "app_expire_on".localized + ": " + expire
        BtnRadio.tintColor = .appThemeNavigationColor
        let selectionIndicationImg = cardList.isCardDeafultSeleted ? "radio_click" : "radio_unclick"
        BtnRadio.setImage(UIImage(named: selectionIndicationImg), for: .normal)
    }
}
