//
//  BankTranferModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/25/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation



class BankTranferModel {
    
    var orderId: String?
    var paymentMethod: String?
    var transcationId: String?
    var amount: String?
    var comment: String?
    
    init() {}
    
    func getParams() -> [String: Any] {
        var dict = [String: Any]()
        
        dict["opayment_order_id"] = orderId
        dict["opayment_method"] = paymentMethod
        dict["opayment_gateway_txn_id"] = transcationId
        dict["opayment_amount"] = amount
        dict["opayment_comments"] = comment
        return dict
    }
    
    
}


struct PluginDeatilsModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let pluginDetail : PluginDetail?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case pluginDetail = "pluginDetail"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        pluginDetail = try values.decodeIfPresent(PluginDetail.self, forKey: .pluginDetail)
    }

}


struct PluginDetail : Codable {
    let account_number : String?
    let bank_branch : String?
    let bank_name : String?
    let bank_notes : String?
    let business_name : String?
    let ifsc : String?
    let routing : String?
    let plugin_id : String?
    let plugin_identifier : String?
    let plugin_type : String?
    let plugin_code : String?
    let plugin_active : String?
    let plugin_display_order : String?
    let pluginlang_plugin_id : String?
    let pluginlang_lang_id : String?
    let plugin_name : String?
    let plugin_description : String?

    enum CodingKeys: String, CodingKey {

        case account_number = "account_number"
        case bank_branch = "bank_branch"
        case bank_name = "bank_name"
        case bank_notes = "bank_notes"
        case business_name = "business_name"
        case ifsc = "ifsc"
        case routing = "routing"
        case plugin_id = "plugin_id"
        case plugin_identifier = "plugin_identifier"
        case plugin_type = "plugin_type"
        case plugin_code = "plugin_code"
        case plugin_active = "plugin_active"
        case plugin_display_order = "plugin_display_order"
        case pluginlang_plugin_id = "pluginlang_plugin_id"
        case pluginlang_lang_id = "pluginlang_lang_id"
        case plugin_name = "plugin_name"
        case plugin_description = "plugin_description"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        account_number = try values.decodeIfPresent(String.self, forKey: .account_number)
        bank_branch = try values.decodeIfPresent(String.self, forKey: .bank_branch)
        bank_name = try values.decodeIfPresent(String.self, forKey: .bank_name)
        bank_notes = try values.decodeIfPresent(String.self, forKey: .bank_notes)
        business_name = try values.decodeIfPresent(String.self, forKey: .business_name)
        ifsc = try values.decodeIfPresent(String.self, forKey: .ifsc)
        routing = try values.decodeIfPresent(String.self, forKey: .routing)
        plugin_id = try values.decodeIfPresent(String.self, forKey: .plugin_id)
        plugin_identifier = try values.decodeIfPresent(String.self, forKey: .plugin_identifier)
        plugin_type = try values.decodeIfPresent(String.self, forKey: .plugin_type)
        plugin_code = try values.decodeIfPresent(String.self, forKey: .plugin_code)
        plugin_active = try values.decodeIfPresent(String.self, forKey: .plugin_active)
        plugin_display_order = try values.decodeIfPresent(String.self, forKey: .plugin_display_order)
        pluginlang_plugin_id = try values.decodeIfPresent(String.self, forKey: .pluginlang_plugin_id)
        pluginlang_lang_id = try values.decodeIfPresent(String.self, forKey: .pluginlang_lang_id)
        plugin_name = try values.decodeIfPresent(String.self, forKey: .plugin_name)
        plugin_description = try values.decodeIfPresent(String.self, forKey: .plugin_description)
    }

}
