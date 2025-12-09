//
//  UsingPaymentMethodTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/9/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class UsingPaymentMethodTableViewCell: UITableViewCell {
    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var viewHeader: UIView!
    @IBOutlet weak var layOutHeightHeader: NSLayoutConstraint!
    @IBOutlet weak var usingWalletMoneylbl: UILabel!
    @IBOutlet weak var walletMoneyLbl: UILabel!
    @IBOutlet weak var paymentTypeLbl: UILabel!
    @IBOutlet weak var validityLbl: UILabel!
    @IBOutlet weak var pluginImage: UIImageView!
    @IBOutlet weak var wallletView: MSBView!
    @IBOutlet weak var walletViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var seperatorView: UIView!
    @IBOutlet weak var pluginView: MSBView!
    @IBOutlet weak var pluginViewHeight: NSLayoutConstraint!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var lblPaymentMethodMValue: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        lblHeader.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        lblHeader.textColor = .buttonTextColor
        viewHeader.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        viewHeader.layer.cornerRadius = 10
        layOutHeightHeader.constant = 0
        viewHeader.isHidden = true
        viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
        viewBack.layer.cornerRadius = 10
        // Initialization code
    }

    
    func setupSeletedPaymentDetailsView(paymentVm: PaymentModuleCellViewModel?,  netAmount: Double,paymentGatewayCharges:String,currcencySymbol:String) {
        usingWalletMoneylbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        walletMoneyLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        lblPaymentMethodMValue.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        paymentTypeLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        validityLbl.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)

        let walletBalnce = paymentVm?.walletMoney?.toDouble ?? 0.0
        
        if paymentVm?.isUseWallet == "0" {
            wallletView.isHidden = true
            walletViewHeightAnchor.constant = 0
            seperatorView.isHidden  = true
            paymentTypeLbl.text = paymentVm?.pluginModel?.pluginName
            if let url = URL(string: paymentVm?.pluginModel?.pluginImage ?? "") {
                pluginImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
        } else if (paymentVm?.isUseWallet == "1" && netAmount > walletBalnce) {
            if paymentVm?.walletMoneyToDisplay == "$0.00" {
                wallletView.isHidden = true
                walletViewHeightAnchor.constant = 0
            } else {
                wallletView.isHidden = false
                walletViewHeightAnchor.constant = 45
            }
            walletMoneyLbl.text = "\(paymentVm?.walletMoneyToDisplay ?? "")"
            usingWalletMoneylbl.text =  "app_payment_to_be_made".localized + ": "
            paymentTypeLbl.text = paymentVm?.pluginModel?.pluginName
            if let url = URL(string: paymentVm?.pluginModel?.pluginImage ?? "") {
                pluginImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
        } else {
            var currency:Character = "$"
            if (paymentVm?.walletMoneyToDisplay ?? "").count > 0{
                if let curncy =  (paymentVm?.walletMoneyToDisplay ?? "").first{
                    currency = curncy
                }
            }
            walletMoneyLbl.text = String(currency) + String(netAmount)
            usingWalletMoneylbl.text =  "app_payment_to_be_made".localized + ": "
            pluginView.isHidden = true
            pluginViewHeight.constant = 0
            seperatorView.isHidden  = true
            pluginImage.isHidden = true
        }
        //\(currcencySymbol)
        lblPaymentMethodMValue.text =  "\(paymentGatewayCharges)"//
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
