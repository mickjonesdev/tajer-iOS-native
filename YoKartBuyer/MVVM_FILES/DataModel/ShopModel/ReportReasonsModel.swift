//
//  ReportReasonsModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/14/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension PostVM {
    //MARK:- Notifuication  List
    func shopreportList(responseDict : ResponseJSON){
        var requestData : ReportReasonsDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(ReportReasonsDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        shopReoprtList = requestData
    }
}
    

struct ReportReasonsDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let reportReasons : [ReportReasons]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case reportReasons = "reportReasons"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        reportReasons = try values.decodeIfPresent([ReportReasons].self, forKey: .reportReasons)
    }
    
}


struct ReportReasons : Codable {
    let reportreason_id : String?
    let reportreason_title : String?
    
    enum CodingKeys: String, CodingKey {
        
        case reportreason_id = "reportreason_id"
        case reportreason_title = "reportreason_title"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        reportreason_id = try values.decodeIfPresent(String.self, forKey: .reportreason_id)
        reportreason_title = try values.decodeIfPresent(String.self, forKey: .reportreason_title)
    }
    
}
