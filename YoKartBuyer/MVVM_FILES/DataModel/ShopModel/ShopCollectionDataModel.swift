//
//  ShopCollectionDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 12/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation


extension PostVM {
    //MARK:- Feature Category List Parsing
    func shopCollectionData(responseDict : ResponseJSON){
        if let responseData = try? responseDict["data"].rawData() {
            do {
                 shopCollectionList = try JSONDecoder().decode(ShopCollectionModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
    }
}



struct ShopCollectionModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let shopCollectionDetail : [ShopCollectionDetail]?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case shopCollectionDetail = "shopCollectionDetail"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        shopCollectionDetail = try values.decodeIfPresent([ShopCollectionDetail].self, forKey: .shopCollectionDetail)
    }

}

struct ShopCollectionDetail : Codable {
    let scollection_id : String?
    let scollection_name : String?
    let scollection_shop_id : String?
    let shopCollectionImage : String?

    enum CodingKeys: String, CodingKey {

        case scollection_id = "scollection_id"
        case scollection_name = "scollection_name"
        case scollection_shop_id = "scollection_shop_id"
        case shopCollectionImage = "shopCollectionImage"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        scollection_id = try values.decodeIfPresent(String.self, forKey: .scollection_id)
        scollection_name = try values.decodeIfPresent(String.self, forKey: .scollection_name)
        scollection_shop_id = try values.decodeIfPresent(String.self, forKey: .scollection_shop_id)
        shopCollectionImage = try values.decodeIfPresent(String.self, forKey: .shopCollectionImage)
    }

}
