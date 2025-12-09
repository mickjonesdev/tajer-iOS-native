//
//  PickUpCartSummaryBaseModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/22/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

struct PickUpCartSummaryBaseModel : Codable {
    let canBeUseRP : String?
    let fulfillmentType : String?
    let orderNetAmount : String?
    let productItems : [PickupProductItems]?
    let billingAddress : SeletedPickupAddressModel?
    let addresses : SeletedPickupAddressModel?
    let hasPhysicalProd : String?
    let currencySymbol : String?
    let displayUserWalletBalance : String?
    let priceDetail : [PriceDetail]?
    let cartSummary : CartSummary?
    let totalUnreadNotificationCount : String?
    let displayRemainingWalletBalance : String?
    let cartItemsCount : String?
    let userWalletBalance : String?
    let canBeUseRPAmt : String?
    let totalUnreadMessageCount : String?
    let netPayable : NetPayable?
    let totalFavouriteItems : String?
    let rewardPoints : String?
    let walletCharged : String?
    let remainingWalletBalance : String?

    enum CodingKeys: String, CodingKey {

        case canBeUseRP = "canBeUseRP"
        case fulfillmentType = "fulfillmentType"
        case orderNetAmount = "orderNetAmount"
        case productItems = "productItems"
        case addresses = "addresses"
        case hasPhysicalProd = "hasPhysicalProd"
        case currencySymbol = "currencySymbol"
        case displayUserWalletBalance = "displayUserWalletBalance"
        case priceDetail = "priceDetail"
        case cartSummary = "cartSummary"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case displayRemainingWalletBalance = "displayRemainingWalletBalance"
        case cartItemsCount = "cartItemsCount"
        case userWalletBalance = "userWalletBalance"
        case canBeUseRPAmt = "canBeUseRPAmt"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case netPayable = "netPayable"
        case totalFavouriteItems = "totalFavouriteItems"
        case rewardPoints = "rewardPoints"
        case walletCharged = "walletCharged"
        case remainingWalletBalance = "remainingWalletBalance"
        case billingAddress = "billingAddress"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        canBeUseRP = try values.decodeIfPresent(String.self, forKey: .canBeUseRP)
        fulfillmentType = try values.decodeIfPresent(String.self, forKey: .fulfillmentType)
        orderNetAmount = try values.decodeIfPresent(String.self, forKey: .orderNetAmount)
        productItems = try values.decodeIfPresent([PickupProductItems].self, forKey: .productItems)
        addresses = try values.decodeIfPresent(SeletedPickupAddressModel.self, forKey: .addresses)
        hasPhysicalProd = try values.decodeIfPresent(String.self, forKey: .hasPhysicalProd)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        displayUserWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayUserWalletBalance)
        priceDetail = try values.decodeIfPresent([PriceDetail].self, forKey: .priceDetail)
        cartSummary = try values.decodeIfPresent(CartSummary.self, forKey: .cartSummary)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        displayRemainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayRemainingWalletBalance)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        userWalletBalance = try values.decodeIfPresent(String.self, forKey: .userWalletBalance)
        canBeUseRPAmt = try values.decodeIfPresent(String.self, forKey: .canBeUseRPAmt)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        netPayable = try values.decodeIfPresent(NetPayable.self, forKey: .netPayable)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        rewardPoints = try values.decodeIfPresent(String.self, forKey: .rewardPoints)
        walletCharged = try values.decodeIfPresent(String.self, forKey: .walletCharged)
        remainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .remainingWalletBalance)
        billingAddress = try values.decodeIfPresent(SeletedPickupAddressModel.self, forKey: .billingAddress)
    }

}


struct PickupProductItems : Codable {
    let title : String?
    let products : [CartItemProductModel]?
    let pickup_addresses : [PickUpAddressModel]?
    let pickup_by : String?
    let pickup_address: SeletedPickupAddressModel?

    enum CodingKeys: String, CodingKey {

        case title = "title"
        case products = "products"
        case pickup_addresses = "pickup_addresses"
        case pickup_by = "pickup_by"
        case pickup_address = "pickup_address"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        products = try values.decodeIfPresent([CartItemProductModel].self, forKey: .products)
        pickup_addresses = try values.decodeIfPresent([PickUpAddressModel].self, forKey: .pickup_addresses)
        pickup_by = try values.decodeIfPresent(String.self, forKey: .pickup_by)
        pickup_address = try values.decodeIfPresent(SeletedPickupAddressModel.self, forKey: .pickup_address)
    }

}


struct PickUpAddressModel : Codable {
    let country_name : String?
    let addr_phone : String?
    let addr_name : String?
    let addr_lng : String?
    let addr_title : String?
    let addr_lat : String?
    let addr_deleted : String?
    let addr_address2 : String?
    let country_code : String?
    let addr_address1 : String?
    let addr_lang_id : String?
    let addr_record_id : String?
    let addr_updated_on : String?
    let addr_city : String?
    let addr_country_id : String?
    let addr_type : String?
    let addr_state_id : String?
    let addr_zip : String?
    let state_code : String?
    let addr_id : String?
    let addr_added_by : String?
    let state_name : String?
    var addr_is_default : String?
    
    var isSeletedAddress: Bool? = false    //Note:- These Variables Using for Pickup Module
    var timeSlot: String?
    var seletdDate: String?
    var timeSlotId: String?
    var time: String?
    var addr_phone_dcode: String?

    enum CodingKeys: String, CodingKey {

        case country_name = "country_name"
        case addr_phone = "addr_phone"
        case addr_name = "addr_name"
        case addr_lng = "addr_lng"
        case addr_title = "addr_title"
        case addr_lat = "addr_lat"
        case addr_deleted = "addr_deleted"
        case addr_address2 = "addr_address2"
        case country_code = "country_code"
        case addr_address1 = "addr_address1"
        case addr_lang_id = "addr_lang_id"
        case addr_record_id = "addr_record_id"
        case addr_updated_on = "addr_updated_on"
        case addr_city = "addr_city"
        case addr_country_id = "addr_country_id"
        case addr_type = "addr_type"
        case addr_state_id = "addr_state_id"
        case addr_zip = "addr_zip"
        case state_code = "state_code"
        case addr_id = "addr_id"
        case addr_added_by = "addr_added_by"
        case state_name = "state_name"
        case addr_is_default = "addr_is_default"
        case addr_phone_dcode = "addr_phone_dcode"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        country_name = try values.decodeIfPresent(String.self, forKey: .country_name)
        addr_phone = try values.decodeIfPresent(String.self, forKey: .addr_phone)
        addr_name = try values.decodeIfPresent(String.self, forKey: .addr_name)
        addr_lng = try values.decodeIfPresent(String.self, forKey: .addr_lng)
        addr_title = try values.decodeIfPresent(String.self, forKey: .addr_title)
        addr_lat = try values.decodeIfPresent(String.self, forKey: .addr_lat)
        addr_deleted = try values.decodeIfPresent(String.self, forKey: .addr_deleted)
        addr_address2 = try values.decodeIfPresent(String.self, forKey: .addr_address2)
        country_code = try values.decodeIfPresent(String.self, forKey: .country_code)
        addr_address1 = try values.decodeIfPresent(String.self, forKey: .addr_address1)
        addr_lang_id = try values.decodeIfPresent(String.self, forKey: .addr_lang_id)
        addr_record_id = try values.decodeIfPresent(String.self, forKey: .addr_record_id)
        addr_updated_on = try values.decodeIfPresent(String.self, forKey: .addr_updated_on)
        addr_city = try values.decodeIfPresent(String.self, forKey: .addr_city)
        addr_country_id = try values.decodeIfPresent(String.self, forKey: .addr_country_id)
        addr_type = try values.decodeIfPresent(String.self, forKey: .addr_type)
        addr_state_id = try values.decodeIfPresent(String.self, forKey: .addr_state_id)
        addr_zip = try values.decodeIfPresent(String.self, forKey: .addr_zip)
        state_code = try values.decodeIfPresent(String.self, forKey: .state_code)
        addr_id = try values.decodeIfPresent(String.self, forKey: .addr_id)
        addr_added_by = try values.decodeIfPresent(String.self, forKey: .addr_added_by)
        state_name = try values.decodeIfPresent(String.self, forKey: .state_name)
        addr_is_default = try values.decodeIfPresent(String.self, forKey: .addr_is_default)
        addr_phone_dcode = try values.decodeIfPresent(String.self, forKey: .addr_phone_dcode)
    }

}


struct SeletedPickupAddressModel : Codable {
    let addr_id : String?
    let addr_type : String?
    let addr_record_id : String?
    let addr_added_by : String?
    let addr_lang_id : String?
    let addr_title : String?
    let addr_name : String?
    let addr_address1 : String?
    let addr_address2 : String?
    let addr_city : String?
    let addr_state_id : String?
    let addr_country_id : String?
    let addr_phone : String?
    let addr_zip : String?
    let addr_lat : String?
    let addr_lng : String?
    let addr_is_default : String?
    let addr_deleted : String?
    let addr_updated_on : String?
    let state_code : String?
    let country_code : String?
    let country_name : String?
    let state_name : String?
    let time_slot_id : String?
    let time_slot_date : String?
    let time_slot_from : String?
    let time_slot_to : String?
    var isExpand: Bool = false
    let addr_phone_dcode: String?
    var isShippingAddress : String?


    enum CodingKeys: String, CodingKey {

        case addr_id = "addr_id"
        case addr_type = "addr_type"
        case addr_record_id = "addr_record_id"
        case addr_added_by = "addr_added_by"
        case addr_lang_id = "addr_lang_id"
        case addr_title = "addr_title"
        case addr_name = "addr_name"
        case addr_address1 = "addr_address1"
        case addr_address2 = "addr_address2"
        case addr_city = "addr_city"
        case addr_state_id = "addr_state_id"
        case addr_country_id = "addr_country_id"
        case addr_phone = "addr_phone"
        case addr_zip = "addr_zip"
        case addr_lat = "addr_lat"
        case addr_lng = "addr_lng"
        case addr_is_default = "addr_is_default"
        case addr_deleted = "addr_deleted"
        case addr_updated_on = "addr_updated_on"
        case state_code = "state_code"
        case country_code = "country_code"
        case country_name = "country_name"
        case state_name = "state_name"
        case time_slot_id = "time_slot_id"
        case time_slot_date = "time_slot_date"
        case time_slot_from = "time_slot_from"
        case time_slot_to = "time_slot_to"
        case addr_phone_dcode = "addr_phone_dcode"
        case isShippingAddress = "isShippingAddress"

    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        addr_id = try values.decodeIfPresent(String.self, forKey: .addr_id)
        addr_type = try values.decodeIfPresent(String.self, forKey: .addr_type)
        addr_record_id = try values.decodeIfPresent(String.self, forKey: .addr_record_id)
        addr_added_by = try values.decodeIfPresent(String.self, forKey: .addr_added_by)
        addr_lang_id = try values.decodeIfPresent(String.self, forKey: .addr_lang_id)
        addr_title = try values.decodeIfPresent(String.self, forKey: .addr_title)
        addr_name = try values.decodeIfPresent(String.self, forKey: .addr_name)
        addr_address1 = try values.decodeIfPresent(String.self, forKey: .addr_address1)
        addr_address2 = try values.decodeIfPresent(String.self, forKey: .addr_address2)
        addr_city = try values.decodeIfPresent(String.self, forKey: .addr_city)
        addr_state_id = try values.decodeIfPresent(String.self, forKey: .addr_state_id)
        addr_country_id = try values.decodeIfPresent(String.self, forKey: .addr_country_id)
        addr_phone = try values.decodeIfPresent(String.self, forKey: .addr_phone)
        addr_zip = try values.decodeIfPresent(String.self, forKey: .addr_zip)
        addr_lat = try values.decodeIfPresent(String.self, forKey: .addr_lat)
        addr_lng = try values.decodeIfPresent(String.self, forKey: .addr_lng)
        addr_is_default = try values.decodeIfPresent(String.self, forKey: .addr_is_default)
        addr_deleted = try values.decodeIfPresent(String.self, forKey: .addr_deleted)
        addr_updated_on = try values.decodeIfPresent(String.self, forKey: .addr_updated_on)
        state_code = try values.decodeIfPresent(String.self, forKey: .state_code)
        country_code = try values.decodeIfPresent(String.self, forKey: .country_code)
        country_name = try values.decodeIfPresent(String.self, forKey: .country_name)
        state_name = try values.decodeIfPresent(String.self, forKey: .state_name)
        time_slot_id = try values.decodeIfPresent(String.self, forKey: .time_slot_id)
        time_slot_date = try values.decodeIfPresent(String.self, forKey: .time_slot_date)
        time_slot_from = try values.decodeIfPresent(String.self, forKey: .time_slot_from)
        time_slot_to = try values.decodeIfPresent(String.self, forKey: .time_slot_to)
        addr_phone_dcode = try values.decodeIfPresent(String.self, forKey: .addr_phone_dcode)
        isShippingAddress = try values.decodeIfPresent(String.self, forKey: .isShippingAddress)
    }

}
