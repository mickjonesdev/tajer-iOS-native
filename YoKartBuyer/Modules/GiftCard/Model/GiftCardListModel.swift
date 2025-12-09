//
//  GiftCardListModel.swift
//  YoKartBuyer
//
//  Created by iOS on 23/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import Foundation

struct GiftCardListModel : Codable {
    let currencySymbol:String?
    let totalUnreadMessageCount:String?
    let giftCards:[GiftCardsArrModel]?
    let page:String?
    let recordCount:String?
    let orderPaymentStatusArr:[String]?
    let useStatusArr:[String]?
    let totalFavouriteItems:String?
    let pageCount:String?
    let pageSize:String?
    let totalUnreadNotificationCount:String?
    let cartItemsCount:String?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case giftCards = "giftCards"
        case page = "page"
        case recordCount = "recordCount"
        case orderPaymentStatusArr = "orderPaymentStatusArr"
        case useStatusArr = "useStatusArr"
        case totalFavouriteItems = "totalFavouriteItems"
        case pageCount = "pageCount"
        case pageSize = "pageSize"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        giftCards = try values.decodeIfPresent([GiftCardsArrModel].self, forKey: .giftCards)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        orderPaymentStatusArr = try values.decodeIfPresent([String].self, forKey: .orderPaymentStatusArr)
        useStatusArr = try values.decodeIfPresent([String].self, forKey: .useStatusArr)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        pageSize = try values.decodeIfPresent(String.self, forKey: .pageSize)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
    }
}
struct GiftCardsArrModel : Codable {
    let ogcards_created_on:String?
    let ogcards_status:String?
    let ogcards_id:String?
    let ogcards_receiver_name:String?
    let ogcards_sender_id:String?
    let order_payment_status:String?
    let ogcards_order_id:String?
    let ogcards_receiver_email:String?
    let ogcards_code:String?
    let order_net_amount:String?

    enum CodingKeys: String, CodingKey {

        case ogcards_created_on = "ogcards_created_on"
        case ogcards_status = "ogcards_status"
        case ogcards_id = "ogcards_id"
        case ogcards_receiver_name = "ogcards_receiver_name"
        case ogcards_sender_id = "ogcards_sender_id"
        case order_payment_status = "order_payment_status"
        case ogcards_order_id = "ogcards_order_id"
        case ogcards_receiver_email = "ogcards_receiver_email"
        case ogcards_code = "ogcards_code"
        case order_net_amount = "order_net_amount"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        
        ogcards_created_on = try values.decodeIfPresent(String.self, forKey: .ogcards_created_on)
        ogcards_status = try values.decodeIfPresent(String.self, forKey: .ogcards_status)
        ogcards_id = try values.decodeIfPresent(String.self, forKey: .ogcards_id)
        ogcards_receiver_name = try values.decodeIfPresent(String.self, forKey: .ogcards_receiver_name)
        ogcards_sender_id = try values.decodeIfPresent(String.self, forKey: .ogcards_sender_id)
        order_payment_status = try values.decodeIfPresent(String.self, forKey: .order_payment_status)
        ogcards_order_id = try values.decodeIfPresent(String.self, forKey: .ogcards_order_id)
        ogcards_receiver_email = try values.decodeIfPresent(String.self, forKey: .ogcards_receiver_email)
        ogcards_code = try values.decodeIfPresent(String.self, forKey: .ogcards_code)
        order_net_amount =  try values.decodeIfPresent(String.self, forKey: .order_net_amount)
    }
}
