//
//  CurrencyDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension UserVM {
    
    //MARK:- Currency  List
    func getCurrencyList(responseDict : ResponseJSON){
        var requestData : CurrencyDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(CurrencyDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        getCurrencyList = requestData
    }
}




struct CurrencyDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let currencies : [Currencies]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case currencies = "currencies"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        currencies = try values.decodeIfPresent([Currencies].self, forKey: .currencies)
    }
    
}


struct Currencies : Codable {
    let currency_id : String?
    let currency_code : String?
    let currency_name : String?
    let isDefault : String?
    
    enum CodingKeys: String, CodingKey {
        
        case currency_id = "currency_id"
        case currency_code = "currency_code"
        case currency_name = "currency_name"
        case isDefault = "isDefault"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currency_id = try values.decodeIfPresent(String.self, forKey: .currency_id)
        currency_code = try values.decodeIfPresent(String.self, forKey: .currency_code)
        currency_name = try values.decodeIfPresent(String.self, forKey: .currency_name)
        isDefault = try values.decodeIfPresent(String.self, forKey: .isDefault)
    }
    
}
