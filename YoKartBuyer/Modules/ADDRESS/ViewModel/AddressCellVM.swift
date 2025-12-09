//
//  AddressCellVM.swift
//  YoKartBuyer
//
//  Created by Mac on 9/14/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import SKCountryPicker

 class AddressCellVM {
    
    var address: AddressListingDataModel?
    var shippingAddress : SeletedPickupAddressModel?
    
    var isDefaultAddress: Bool = false
    var isShippingAddress: Bool = false
    var addressTypeString: NSMutableAttributedString?
    var userNameString: NSMutableAttributedString?
    var fullAdressString: NSMutableAttributedString?
    var country : Country?
  
    //MARK:- INIT
    
    init(address: AddressListingDataModel) {
        self.address = address
        
        var addressTxt: String = ""
        
//        if let address1 =  address.addr_address1?.emptyIsNIL {
//            addressTxt += address1 + "\n\n"
//        }
        if let address2 =  address.addr_address2?.emptyIsNIL {
            addressTxt += address2 + "\n"
        }
        
        if let address1 = address.addr_address1,let address2 = address.addr_address2, let city =  address.addr_city, let state = address.state_name, let country = address.country_name, let zip =  address.addr_zip{
           addressTxt += address1 + "," + address2 + "," + city + "," + country + ",\n" + state + ", " + zip + "\n"
        }
        
        if let code = address.addr_phone_dcode?.components(separatedBy: "-"),(code.last?.emptyIsNIL) != nil  {
            country = Country(countryCode: code.last?.uppercased() ?? "IN")
        }
        
        if let phoneTxt =  address.addr_phone, let code = address.addr_phone_dcode?.components(separatedBy: "-") {
            if ((code.first?.emptyIsNIL) != nil) {
                addressTxt += "\(code.first ?? "")-\(phoneTxt + "\n\n")"
            } else {
                addressTxt += "\(phoneTxt + "\n")"
            }
        }
        addressTypeString = address.addr_title?.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 12.0)!).addForgroundColor(.textBlackColor)
        userNameString = address.addr_name?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.textBlackColor)
        fullAdressString = addressTxt.trim.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        isDefaultAddress = address.addr_is_default == "1"
        self.isShippingAddress = address.isShippingAddress == "1"
    }
     
    init(address: SeletedPickupAddressModel) {
        self.shippingAddress = address
        
        var addressTxt: String = ""
        
//        if let address1 =  address.addr_address1?.emptyIsNIL {
//            addressTxt += address1 + "\n\n"
//        }
        if let address2 =  address.addr_address2?.emptyIsNIL {
            addressTxt += address2 + "\n"
        }
        
        if let address1 = address.addr_address1,let address2 = address.addr_address2, let city =  address.addr_city, let state = address.state_name, let country = address.country_name, let zip =  address.addr_zip{
           addressTxt += address1 + "," + address2 + "," + city + "," + country + ",\n" + state + ", " + zip + "\n"
        }
        
        if let code = address.addr_phone_dcode?.components(separatedBy: "-"),(code.last?.emptyIsNIL) != nil  {
            country = Country(countryCode: code.last?.uppercased() ?? "IN")
        }
        
        if let phoneTxt =  address.addr_phone, let code = address.addr_phone_dcode?.components(separatedBy: "-") {
            if ((code.first?.emptyIsNIL) != nil) {
                addressTxt += "\(code.first ?? "")-\(phoneTxt + "\n\n")"
            } else {
                addressTxt += "\(phoneTxt + "\n")"
            }
        }
        addressTypeString = address.addr_title?.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 12.0)!).addForgroundColor(.textBlackColor)
        userNameString = address.addr_name?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.textBlackColor)
        fullAdressString = addressTxt.trim.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        isDefaultAddress = address.addr_is_default == "1"
        self.isShippingAddress = address.isShippingAddress == "1"
    }
    
}
