//
//  AddressListingDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/14/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

class AddressBaseModel : Codable {
    let totalFavouriteItems : String?
    let addresses : [AddressListingDataModel]?
    let totalUnreadNotificationCount : String?
    let totalUnreadMessageCount : String?
    let currencySymbol : String?
    let cartItemsCount : String?
    let verifiedNumbers: [String]?

    enum CodingKeys: String, CodingKey {

        case totalFavouriteItems = "totalFavouriteItems"
        case addresses = "addresses"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case currencySymbol = "currencySymbol"
        case cartItemsCount = "cartItemsCount"
        case verified_numbers = "verified_numbers"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        addresses = try values.decodeIfPresent([AddressListingDataModel].self, forKey: .addresses)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        // Extracting unique values from dictionary
        if let dict = try values.decodeIfPresent([String: String].self, forKey: .verified_numbers) {
            verifiedNumbers = Array(Set(dict.values))
        } else {
            verifiedNumbers = nil
        }
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(totalFavouriteItems, forKey: .totalFavouriteItems)
        try container.encodeIfPresent(addresses, forKey: .addresses)
        try container.encodeIfPresent(totalUnreadNotificationCount, forKey: .totalUnreadNotificationCount)
        try container.encodeIfPresent(totalUnreadMessageCount, forKey: .totalUnreadMessageCount)
        try container.encodeIfPresent(currencySymbol, forKey: .currencySymbol)
        try container.encodeIfPresent(cartItemsCount, forKey: .cartItemsCount)

        // Reconstructing a dummy dictionary from verifiedNumbers
        if let numbers = verifiedNumbers {
            var dict = [String: String]()
            for (index, value) in numbers.enumerated() {
                dict["key\(index)"] = value
            }
            try container.encode(dict, forKey: .verified_numbers)
        }
    }

}


class AddressListingDataModel : Codable {
    let addr_lat : String?
    let addr_city : String?
    let addr_address2 : String?
    let addr_title : String?
    let addr_id : String?
    let addr_type : String?
    let addr_zip : String?
    var isShippingAddress : String?
    let addr_lang_id : String?
    let addr_added_by : String?
    let state_code : String?
    let addr_name : String?
    let country_name : String?
    let addr_country_id : String?
    let addr_state_id : String?
    let addr_address1 : String?
    let addr_record_id : String?
    let addr_lng : String?
    let addr_phone : String?
    let state_name : String?
    let country_code : String?
    var addr_is_default : String?
    let addr_updated_on : String?
    let addr_deleted : String?
    let addr_phone_dcode: String?
    
    let addr_building_no:String?
    let addr_unit_no:String?
    let addr_street:String?
    let addr_zone:String?

    enum CodingKeys: String, CodingKey {

        case addr_lat = "addr_lat"
        case addr_city = "addr_city"
        case addr_address2 = "addr_address2"
        case addr_title = "addr_title"
        case addr_id = "addr_id"
        case addr_type = "addr_type"
        case addr_zip = "addr_zip"
        case isShippingAddress = "isShippingAddress"
        case addr_lang_id = "addr_lang_id"
        case addr_added_by = "addr_added_by"
        case state_code = "state_code"
        case addr_name = "addr_name"
        case country_name = "country_name"
        case addr_country_id = "addr_country_id"
        case addr_state_id = "addr_state_id"
        case addr_address1 = "addr_address1"
        case addr_record_id = "addr_record_id"
        case addr_lng = "addr_lng"
        case addr_phone = "addr_phone"
        case state_name = "state_name"
        case country_code = "country_code"
        case addr_is_default = "addr_is_default"
        case addr_updated_on = "addr_updated_on"
        case addr_deleted = "addr_deleted"
        case addr_phone_dcode = "addr_phone_dcode"
        
        case addr_building_no = "addr_building_no"
        case addr_unit_no = "addr_unit_no"
        case addr_street = "addr_street"
        case addr_zone = "addr_zone"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        addr_lat = try values.decodeIfPresent(String.self, forKey: .addr_lat)
        addr_city = try values.decodeIfPresent(String.self, forKey: .addr_city)
        addr_address2 = try values.decodeIfPresent(String.self, forKey: .addr_address2)
        addr_title = try values.decodeIfPresent(String.self, forKey: .addr_title)
        addr_id = try values.decodeIfPresent(String.self, forKey: .addr_id)
        addr_type = try values.decodeIfPresent(String.self, forKey: .addr_type)
        addr_zip = try values.decodeIfPresent(String.self, forKey: .addr_zip)
        isShippingAddress = try values.decodeIfPresent(String.self, forKey: .isShippingAddress)
        addr_lang_id = try values.decodeIfPresent(String.self, forKey: .addr_lang_id)
        addr_added_by = try values.decodeIfPresent(String.self, forKey: .addr_added_by)
        state_code = try values.decodeIfPresent(String.self, forKey: .state_code)
        addr_name = try values.decodeIfPresent(String.self, forKey: .addr_name)
        country_name = try values.decodeIfPresent(String.self, forKey: .country_name)
        addr_country_id = try values.decodeIfPresent(String.self, forKey: .addr_country_id)
        addr_state_id = try values.decodeIfPresent(String.self, forKey: .addr_state_id)
        addr_address1 = try values.decodeIfPresent(String.self, forKey: .addr_address1)
        addr_record_id = try values.decodeIfPresent(String.self, forKey: .addr_record_id)
        addr_lng = try values.decodeIfPresent(String.self, forKey: .addr_lng)
        addr_phone = try values.decodeIfPresent(String.self, forKey: .addr_phone)
        state_name = try values.decodeIfPresent(String.self, forKey: .state_name)
        country_code = try values.decodeIfPresent(String.self, forKey: .country_code)
        addr_is_default = try values.decodeIfPresent(String.self, forKey: .addr_is_default)
        addr_updated_on = try values.decodeIfPresent(String.self, forKey: .addr_updated_on)
        addr_deleted = try values.decodeIfPresent(String.self, forKey: .addr_deleted)
        addr_phone_dcode = try values.decodeIfPresent(String.self, forKey: .addr_phone_dcode)
        
        addr_building_no = try values.decodeIfPresent(String.self, forKey: .addr_building_no)
        addr_unit_no = try values.decodeIfPresent(String.self, forKey: .addr_unit_no)
        addr_street = try values.decodeIfPresent(String.self, forKey: .addr_street)
        addr_zone = try values.decodeIfPresent(String.self, forKey: .addr_zone)
    }

}
