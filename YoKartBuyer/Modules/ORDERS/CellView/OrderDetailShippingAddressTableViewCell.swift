//
//  OrderDetailShippingAddressTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderDetailShippingAddressTableViewCell: UITableViewCell {
    
    @IBOutlet weak var shippingDetailsKeyLbl: UILabel!
    @IBOutlet weak var usernameLbl: UILabel!
    @IBOutlet weak var addressLbl: UILabel!
//    @IBOutlet weak var shippingModeKeyLbl: UILabel!
//    @IBOutlet weak var shippingModeValueLbl: UILabel!
//    @IBOutlet weak var shippingView: UIView!
//    @IBOutlet weak var shippingViewHeightConstant: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _setupFont()
    }
    
    private func _setupFont() {
        shippingDetailsKeyLbl.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
        usernameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        addressLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
//        shippingModeKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
//        shippingModeValueLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }
    
    
    func setupView(shippingAddress: ShippingAddress?, shippingData: ChildOrderDetail?, billingAddress: ShippingAddress?, isAddressType: OrderDetailSections) {
        var address : ShippingAddress?
        if isAddressType == .billingDetails {
           // shippingViewHeightConstant.constant = 0
           // shippingView.isHidden = true
            shippingDetailsKeyLbl.text = "app_billing_details".localized
            address = billingAddress
        } else {
           // shippingViewHeightConstant.constant = 55
           // shippingView.isHidden = false
            shippingDetailsKeyLbl.text = "app_shipping_details".localized
            address = shippingAddress
        }
        
      var phoneTxt = ""
        
        if let phone = address?.oua_phone?.emptyIsNIL, let code = address?.oua_phone_dcode?.components(separatedBy: "-"),code.first?.emptyIsNIL != nil {
            phoneTxt += "\(code.first ?? "")\(phone)"
        }else {
            if let phone = address?.oua_phone?.emptyIsNIL {
                phoneTxt += phone
            }
        }
        usernameLbl.text = "\(address?.oua_name ?? "") | \(phoneTxt)"
        
        var adddressTxt = ""
        if let unitAdress = "\(address?.oua_unit_no ?? ""), \(address?.oua_building_no ?? ""), \(address?.oua_street ?? ""), \(address?.oua_zone ?? "")".emptyIsNIL {
            adddressTxt += unitAdress + "\n"
        }
        
//        if let address1 = address?.oua_address1?.emptyIsNIL {
//            adddressTxt += address1 + "\n"
//        }
        if let address1 = address?.oua_address1?.emptyIsNIL {
            adddressTxt += address1.trimmingCharacters(in: .whitespacesAndNewlines) + "\n"
        }
        if let address2 = address?.oua_address2?.emptyIsNIL {
            adddressTxt += address2 + "\n"
        }
        if let city = address?.oua_city?.emptyIsNIL {
            adddressTxt += city + ", "
        }
        if let state = address?.oua_state {
            adddressTxt += state + ", "
        }
        if let country = address?.oua_country?.emptyIsNIL {
             adddressTxt += country + ","
        }
        
        if let zip = address?.oua_zip?.emptyIsNIL {
            adddressTxt +=  zip 
        }
        
        
        addressLbl.text = adddressTxt
     //   shippingModeKeyLbl.text = "app_shipping_mode".localized
        
        var shippingdata = ""
        
        if let shippingname = shippingData?.op_shipping_duration_name?.emptyIsNIL {
            shippingdata += shippingname + "\n"
        }
        if let shippingduration =  shippingData?.op_shipping_durations?.emptyIsNIL {
            shippingdata += shippingduration
        }
       //shippingModeValueLbl.text = shippingData?.opshipping_label
    }
    
    
    
    
    
    
    
    
    
    
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
