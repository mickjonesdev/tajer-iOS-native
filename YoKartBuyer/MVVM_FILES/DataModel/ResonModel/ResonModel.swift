//
//  ResonModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/16/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

//MARK:- Order List Parsing
extension PostVM {
    func cancelResonData(responseDict : ResponseJSON){
        var resons : cancelResonsData?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                resons = try JSONDecoder().decode(cancelResonsData.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        resonsRespons = resons
    }
}

struct cancelResonsData : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let reasons : [OrderCancelReasonsArr]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case reasons = "reasons"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        reasons = try values.decodeIfPresent([OrderCancelReasonsArr].self, forKey: .reasons)
    }
    
}

struct OrderCancelReasonsArr : Codable {
    let key : String?
    let value : String?
    
    enum CodingKeys: String, CodingKey {
        
        case key = "key"
        case value = "value"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        key = try values.decodeIfPresent(String.self, forKey: .key)
        value = try values.decodeIfPresent(String.self, forKey: .value)
    }
    
}

