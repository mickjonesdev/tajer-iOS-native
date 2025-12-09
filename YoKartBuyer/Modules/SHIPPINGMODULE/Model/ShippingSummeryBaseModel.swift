//
//  ShippingSummeryBaseModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


struct ShippingDataBaseModel : Codable {
    
    let isShippingPluginActive: String?
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let fulfillmentType : String?
    let hasPhysicalProd : String?
    let billingAddress : SeletedPickupAddressModel?
    let addresses : SeletedPickupAddressModel?
    let cartSummary : CartSummary?
    var productItems : [ProductItems]?
    let userWalletBalance : String?
    let displayUserWalletBalance : String?
    let rewardPoints : String?
    let canBeUseRP : String?
    let canBeUseRPAmt : String?
    let walletCharged : String?
    let remainingWalletBalance : String?
    let displayRemainingWalletBalance : String?
    let orderNetAmount : String?
    var priceDetail : [PriceDetail]?
    var netPayable : NetPayable?
    let shippingGuidelines: ShippingGuidelines?
    let  ProductsCount:String?
    enum CodingKeys: String, CodingKey {
        case ProductsCount = "productsCount"
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case fulfillmentType = "fulfillmentType"
        case hasPhysicalProd = "hasPhysicalProd"
        case addresses = "addresses"
        case cartSummary = "cartSummary"
        case productItems = "productItems"
        case userWalletBalance = "userWalletBalance"
        case displayUserWalletBalance = "displayUserWalletBalance"
        case rewardPoints = "rewardPoints"
        case canBeUseRP = "canBeUseRP"
        case canBeUseRPAmt = "canBeUseRPAmt"
        case walletCharged = "walletCharged"
        case remainingWalletBalance = "remainingWalletBalance"
        case displayRemainingWalletBalance = "displayRemainingWalletBalance"
        case orderNetAmount = "orderNetAmount"
        case priceDetail = "priceDetail"
        case netPayable = "netPayable"
        case isShippingPluginActive = "isShippingPluginActive"
        case billingAddress = "billingAddress"
        case shippingGuidelines = "shippingGuidelines"
        
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        fulfillmentType = try values.decodeIfPresent(String.self, forKey: .fulfillmentType)
        hasPhysicalProd = try values.decodeIfPresent(String.self, forKey: .hasPhysicalProd)
        addresses = try values.decodeIfPresent(SeletedPickupAddressModel.self, forKey: .addresses)
        cartSummary = try values.decodeIfPresent(CartSummary.self, forKey: .cartSummary)
        productItems = try values.decodeIfPresent([ProductItems].self, forKey: .productItems)
        userWalletBalance = try values.decodeIfPresent(String.self, forKey: .userWalletBalance)
        displayUserWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayUserWalletBalance)
        rewardPoints = try values.decodeIfPresent(String.self, forKey: .rewardPoints)
        canBeUseRP = try values.decodeIfPresent(String.self, forKey: .canBeUseRP)
        canBeUseRPAmt = try values.decodeIfPresent(String.self, forKey: .canBeUseRPAmt)
        ProductsCount = try values.decodeIfPresent(String.self, forKey: .ProductsCount)
        walletCharged = try values.decodeIfPresent(String.self, forKey: .walletCharged)
        remainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .remainingWalletBalance)
        displayRemainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayRemainingWalletBalance)
        orderNetAmount = try values.decodeIfPresent(String.self, forKey: .orderNetAmount)
        priceDetail = try values.decodeIfPresent([PriceDetail].self, forKey: .priceDetail)
        netPayable = try values.decodeIfPresent(NetPayable.self, forKey: .netPayable)
        isShippingPluginActive = try values.decodeIfPresent(String.self, forKey: .isShippingPluginActive)
        billingAddress = try values.decodeIfPresent(SeletedPickupAddressModel.self, forKey: .billingAddress)
        shippingGuidelines = try values.decodeIfPresent(ShippingGuidelines.self, forKey: .shippingGuidelines)

    }

}
struct ShippingGuidelines: Codable {
    let epagelangEpageId: String?
    let epageContentFor: String?
    let epageContent: String?
    let epagelangLangId: String?
    let epageId: String?
    let epageLabel: String?
    let epageType: String?
    let epageIdentifier: String?
    let epageDefaultContent: String?
    let epageActive: String?
    let epageExtraInfo: String?
    let epageDefault: String?
    let epageUpdatedOn: String?

    enum CodingKeys: String, CodingKey {
        case epagelangEpageId = "epagelang_epage_id"
        case epageContentFor = "epage_content_for"
        case epageContent = "epage_content"
        case epagelangLangId = "epagelang_lang_id"
        case epageId = "epage_id"
        case epageLabel = "epage_label"
        case epageType = "epage_type"
        case epageIdentifier = "epage_identifier"
        case epageDefaultContent = "epage_default_content"
        case epageActive = "epage_active"
        case epageExtraInfo = "epage_extra_info"
        case epageDefault = "epage_default"
        case epageUpdatedOn = "epage_updated_on"
    }
}


struct Addresses : Codable {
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
    }

}


struct ProductItems : Codable {
    let title : String?
    var data : [ProductShipingModel]?

    enum CodingKeys: String, CodingKey {

        case title = "title"
        case data = "data"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        data = try values.decodeIfPresent([ProductShipingModel].self, forKey: .data)
    }

}


struct ProductShipingModel : Codable {
    var rates : RatesListDataModel?
    let products : [CartItemProductModel]?
    let shipLevel : ProductsShippingType

    enum CodingKeys: String, CodingKey {

        case rates = "rates"
        case products = "products"
        case shipLevel = "shipLevel"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        rates = try values.decodeIfPresent(RatesListDataModel.self, forKey: .rates)
        products = try values.decodeIfPresent([CartItemProductModel].self, forKey: .products)
        shipLevel = try values.decode(ProductsShippingType.self, forKey: .shipLevel)
    }

}


enum ProductsShippingType: String, Codable {
    case orderLableShipping = "1"
    case shopLabelShipping = "2"
    case productLabelShipping = "3"
    case order = "4"
    
}

class RatesListDataModel: Codable {
    var errorMsg: String? = ""
    var totalShippingCost: String?
    var data: [RatesDataArrya]?
    var code: String?
    var selectedShipping: RatesDataArrya? = nil {
        didSet {
            // Perform any action when selectedShipping is set
            print("selectedShipping set to: \(selectedShipping?.title ?? "")")
        }
    }
    var selectedShippingText: String {
        get {
            return "\(selectedShipping?.title ?? "")(\(selectedShipping?.cost ?? ""))"
        }
        set {
            // Just store whole newValue as title, if cost doesn't matter
            selectedShipping?.title = newValue
            selectedShipping?.cost = ""
        }
    }
    enum CodingKeys: String, CodingKey {
        case totalShippingCost = "totalShippingCost"
        case data = "data"
        case code = "code"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        totalShippingCost = try values.decodeIfPresent(String.self, forKey: .totalShippingCost)
        code = try values.decodeIfPresent(String.self, forKey: .code)
        data = try values.decodeIfPresent([RatesDataArrya].self, forKey: .data) ?? []
    }
}




class RatesDataArrya : Codable {
    var title : String?
    var cost : String?
    let id : String?
    let carrier_code: String?
    let mshipapi_label: String?
    let mshipapi_level: String?
    let selprod_id: String?
    let mshipapi_type: String?
    let shipped_by_seller: String?
    let mshipapi_carrier: String?
    let mshipapi_cost: String?
    let mshipapi_id: String?
    let mshipapi_code: String?
    let service_code : String?

    enum CodingKeys: String, CodingKey {

        case title = "title"
        case cost = "cost"
        case id = "id"
        case carrier_code      = "carrier_code"
        case mshipapi_label     = "mshipapi_label"
        case mshipapi_level     = "mshipapi_level"
        case selprod_id         = "selprod_id"
        case mshipapi_type      = "mshipapi_type"
        case shipped_by_seller  = "shipped_by_seller"
        case mshipapi_carrier   = "mshipapi_carrier"
        case mshipapi_cost      = "mshipapi_cost"
        case mshipapi_id        = "mshipapi_id"
        case mshipapi_code      = "mshipapi_code"
        case service_code       = "service_code"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        
        title = try values.decodeIfPresent(String.self, forKey: .title)
        cost = try values.decodeIfPresent(String.self, forKey: .cost)
        id = try values.decodeIfPresent(String.self, forKey: .id)
        carrier_code = try values.decodeIfPresent(String.self, forKey: .carrier_code)
        mshipapi_label = try values.decodeIfPresent(String.self, forKey: .mshipapi_label)
        mshipapi_level = try values.decodeIfPresent(String.self, forKey: .mshipapi_level)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        mshipapi_type = try values.decodeIfPresent(String.self, forKey: .mshipapi_type)
        shipped_by_seller = try values.decodeIfPresent(String.self, forKey: .shipped_by_seller)
        mshipapi_carrier = try values.decodeIfPresent(String.self, forKey: .mshipapi_carrier)
        mshipapi_cost = try values.decodeIfPresent(String.self, forKey: .mshipapi_cost)
        mshipapi_id = try values.decodeIfPresent(String.self, forKey: .mshipapi_id)
        mshipapi_code = try values.decodeIfPresent(String.self, forKey: .mshipapi_code)
        service_code = try values.decodeIfPresent(String.self, forKey: .service_code)
    }

}


