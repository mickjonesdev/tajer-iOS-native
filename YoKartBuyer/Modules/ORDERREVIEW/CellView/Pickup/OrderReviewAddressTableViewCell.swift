//
//  OrderReviewAddressTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/9/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewAddressTableViewCell: UITableViewCell {
    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var containerView: MSBView!
    @IBOutlet weak var userNameLbl: UILabel!
    @IBOutlet weak var fulladdresslbl: UILabel!
    @IBOutlet weak var viewHeader: UIView!
    @IBOutlet weak var layOutHeightHeader: NSLayoutConstraint!
    @IBOutlet weak var containerLeading: NSLayoutConstraint!
    @IBOutlet weak var containerTrailing: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        fulladdresslbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        userNameLbl.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
        layOutHeightHeader.constant = 0
        viewHeader.isHidden = true
        lblHeader.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        lblHeader.textColor = .buttonTextColor
        viewHeader.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        viewHeader.layer.cornerRadius = 10
    }

    func setupAddresview(addressVm: ShippingAddressCellViewModel?) {
        let addressType = (addressVm?.addressType ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        let addressName = (addressVm?.name ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.textBlackColor)
        let combileName = "".toAttributedString()
        let nextLine = "\n".toAttributedString()
        combileName.append(addressType)
        combileName.append(nextLine)
        combileName.append(addressName)
        
        userNameLbl.attributedText = combileName//addressName + "\n".toAttributedString() + addressType
        fulladdresslbl.attributedText = (addressVm?.fullAddress ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.textBlackColor)
        
    }
    
    func setupAddreesCellUI(addressVm: OrderDetailAddressCellViewModel?) {
        let addressType = (addressVm?.address?.oua_type ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        let addressName = addressVm?.name ?? "".toAttributedString()
        let combileName = "".toAttributedString()
        let nextLine = "\n".toAttributedString()
        combileName.append(addressName)
        combileName.append(nextLine)
        containerView.backgroundColor = .white
        userNameLbl.attributedText = combileName
        fulladdresslbl.attributedText = addressVm?.fulladdress
    }
    
    func searchAddressView(addressVm: AddressCellVM?) {
        containerView.backgroundColor = .white
        userNameLbl.attributedText = addressVm?.addressTypeString
        fulladdresslbl.attributedText = addressVm?.fullAdressString
    }
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
