//
//  PickupAddressTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/31/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PickupAddressTableViewCell: UITableViewCell {
    @IBOutlet weak var containerView: MSBView!
    @IBOutlet weak var radioBtn: UIButton!
    @IBOutlet weak var userNameLbl: UILabel!
    @IBOutlet weak var pckupAddressLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    
    func setupPickupAddressView(addressModel: PickUpAddressCellViewModel) {
        let radioBtnImage = (addressModel.isSeletedAddress ?? false) ?  UIImage(named: "radio_click"): UIImage(named: "radio_unclick")
        radioBtn.tintColor = .radioSelect
        radioBtn.setImage(radioBtnImage, for: .normal)
        
        let addressType = (addressModel.addressType ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        let addressName = (addressModel.name ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.textBlackColor)
        let combileName = "".toAttributedString()
        let nextLine = "\n\n".toAttributedString()
        combileName.append(addressType)
        combileName.append(nextLine)
        combileName.append(addressName)
        
        userNameLbl.attributedText = combileName
        pckupAddressLbl.attributedText = addressModel.fullAddress?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!)
    }
    
    
    
    func setupView() {
        var addressTxt: String = ""
        containerView.backgroundColor = .white
        userNameLbl.text = "Nitesh Kumar"
        addressTxt += "Ably Soft Pvt. Ltd Bestech Bussiness Tower Sector 66\n"
        addressTxt += "Punjab,India,160062" + "\n"
        addressTxt += "(+91)9876543210"
        pckupAddressLbl.text = addressTxt
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
