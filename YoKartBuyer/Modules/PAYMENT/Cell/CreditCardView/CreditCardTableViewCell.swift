//
//  CreditCardTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class CreditCardTableViewCell: UITableViewCell {
    
    //MARK:- IBOutlets
    @IBOutlet weak var lblcardType: UILabel!
    @IBOutlet weak var cardImageView: UIImageView!
    @IBOutlet weak var customerNamekeyLbl: UILabel!
    @IBOutlet weak var customerNamevalueLbl: UILabel!
    @IBOutlet weak var validateKeyLbl: UILabel!
    @IBOutlet weak var ValidatevalueLbl: UILabel!
    @IBOutlet weak var cardRemoveBtn: UIButton!
    @IBOutlet weak var cardView: MSBView!
    @IBOutlet weak var makeDefaultBtn: UIButton!
    @IBOutlet weak var accountNumberLbl: UILabel!
    @IBOutlet weak var speraterView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        lblcardType.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        customerNamekeyLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        customerNamevalueLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        validateKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        ValidatevalueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        accountNumberLbl.font = UIFont.appFont(.NunitoSansBold, size: 19.0)
        cardRemoveBtn.titleLabel?.font = UIFont.appFont(.NunitoSansBold, size: 15.0)
        makeDefaultBtn.titleLabel?.font = UIFont.appFont(.NunitoSansBold, size: 15.0)
        setupStaticView()
        // Initialization code
    }
    
    
    func setupCardListUI(cardLisData: StripeCardModel) {
        lblcardType.text = cardLisData.funding?.uppercased()
        cardImageView.image = cardLisData.brand?.cardImage
        customerNamevalueLbl.text = cardLisData.name
        
        let expMon = cardLisData.exp_year!.count >= 1 ? "0\(cardLisData.exp_month ?? "")" : cardLisData.exp_month
        ValidatevalueLbl.text = (expMon ?? "") + "/" + cardLisData.exp_year!
       
        if cardLisData.brand?.cardName == "American Express"{
            accountNumberLbl.text = "XXXX XXXXXX X" + "" + (cardLisData.last4 ?? "")
        } else {
            accountNumberLbl.text = "XXXX XXXX XXXX" + " " + (cardLisData.last4 ?? "")
        }
        
        if cardLisData.isCardDeafultSeleted {
            cardView.layer.borderColor = UIColor.lightGray.cgColor
            cardView.layer.borderWidth = 3
            makeDefaultBtn.isHidden = true
            speraterView.isHidden = true
        } else {
            cardView.layer.borderColor = UIColor.clear.cgColor
            cardView.layer.borderWidth = 0
            makeDefaultBtn.isHidden = false
            speraterView.isHidden = false
        }
    }
    
    func setupStaticView() {
        customerNamevalueLbl.text = "app_card_holder_name".localized
        validateKeyLbl.text = "app_validity".localized
        makeDefaultBtn.setTitle("app_make_default".localized, for: .normal)
        cardRemoveBtn.setTitle("app_remove".localized, for: .normal)
    }
    
    //MARK:- Button Actions:
   
    @IBAction func makeBtnDefault(_ sender: Any) {
        
    }
    
    @IBAction func removeCardBtn(_ sender: Any) {
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}


enum StripeCardType : String,Codable{
    case visa   = "Visa"
    case jcb = "JCB"
    case discover = "Discover"
    case amex =  "American Express"
    case masterCard = "MasterCard"
    case unionPay = "UnionPay"
    case dinnerClub = "Diners Club"
    
    var cardImage: UIImage? {
        switch self {
        case .visa:
            return UIImage(named: "card_visa")
        case .jcb:
            return UIImage(named: "card_jcb")
        case .discover:
            return UIImage(named: "card_discover")
        case .amex:
            return UIImage(named: "card_amex")
        case .masterCard:
            return UIImage(named: "card_masterCard")
        case .unionPay:
            return UIImage(named: "card_unionPay")
        case .dinnerClub:
            return UIImage(named: "card_dinner_club")
        }
    }
    
    var cardName: String? {
        switch self {
        case .visa:
            return "Visa"
        case .jcb:
            return "JCB"
        case .discover:
            return "Discover"
        case .amex:
            return "American Express"
        case .masterCard:
            return "MasterCard"
        case .unionPay:
            return "UnionPay"
        case .dinnerClub:
            return "Diners Club"
        }
    }
    
}
