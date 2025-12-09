//
//  MainWishListModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

struct MainWishListModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let wishLists : [WishLists]?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case wishLists = "wishLists"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        wishLists = try values.decodeIfPresent([WishLists].self, forKey: .wishLists)
    }

}

struct WishLists : Codable {
    let uwlist_id : String?
    let uwlist_type : String?
    let uwlist_user_id : String?
    let uwlist_title : String?
    let uwlist_added_on : String?
    let uwlp_uwlist_id : String?
    let wishlistItemsProductCnt : String?

    enum CodingKeys: String, CodingKey {

        case uwlist_id = "uwlist_id"
        case uwlist_type = "uwlist_type"
        case uwlist_user_id = "uwlist_user_id"
        case uwlist_title = "uwlist_title"
        case uwlist_added_on = "uwlist_added_on"
        case uwlp_uwlist_id = "uwlp_uwlist_id"
        case wishlistItemsProductCnt = "WishlistItemsProductCnt"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        uwlist_id = try values.decodeIfPresent(String.self, forKey: .uwlist_id)
        uwlist_type = try values.decodeIfPresent(String.self, forKey: .uwlist_type)
        uwlist_user_id = try values.decodeIfPresent(String.self, forKey: .uwlist_user_id)
        uwlist_title = try values.decodeIfPresent(String.self, forKey: .uwlist_title)
        uwlist_added_on = try values.decodeIfPresent(String.self, forKey: .uwlist_added_on)
        uwlp_uwlist_id = try values.decodeIfPresent(String.self, forKey: .uwlp_uwlist_id)
        wishlistItemsProductCnt = try values.decodeIfPresent(String.self, forKey: .wishlistItemsProductCnt)
    }

}
