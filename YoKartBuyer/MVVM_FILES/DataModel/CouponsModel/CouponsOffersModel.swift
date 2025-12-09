//
//  CouponsOffersModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/19/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension UserVM {
    //MARK:- Cancel Request List Parsing
    func couponsOffersData(responseDict : ResponseJSON){
        var requestData : CouponsModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(CouponsModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        couponsList = requestData
      }
   }


struct CouponsModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let offers : [Offers]?
    let couponsList: [Offers]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case offers = "offers"
        case couponsList = "couponsList"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        offers = try values.decodeIfPresent([Offers].self, forKey: .offers)
        couponsList = try values.decodeIfPresent([Offers].self, forKey: .couponsList)
    }
    
}

struct Offers : Codable {
    let coupon_id : String?
    let coupon_identifier : String?
    let coupon_type : String?
    let coupon_code : String?
    let coupon_valid_for : String?
    let coupon_min_order_value : String?
    let coupon_discount_in_percent : String?
    let coupon_discount_value : String?
    let coupon_max_discount_value : String?
    let coupon_start_date : String?
    let coupon_end_date : String?
    let coupon_uses_count : String?
    let coupon_uses_coustomer : String?
    let coupon_active : String?
    let coupon_deleted : String?
    let couponlang_coupon_id : String?
    let couponlang_lang_id : String?
    let coupon_title : String?
    let coupon_description : String?
    let coupon_used_count : String?
    let coupon_hold_count : String?
    let user_coupon_used_count : String?
    let offerImage : String?
    var isCouponsSeletd: Bool = false
    
    enum CodingKeys: String, CodingKey {
        
        case coupon_id = "coupon_id"
        case coupon_identifier = "coupon_identifier"
        case coupon_type = "coupon_type"
        case coupon_code = "coupon_code"
        case coupon_valid_for = "coupon_valid_for"
        case coupon_min_order_value = "coupon_min_order_value"
        case coupon_discount_in_percent = "coupon_discount_in_percent"
        case coupon_discount_value = "coupon_discount_value"
        case coupon_max_discount_value = "coupon_max_discount_value"
        case coupon_start_date = "coupon_start_date"
        case coupon_end_date = "coupon_end_date"
        case coupon_uses_count = "coupon_uses_count"
        case coupon_uses_coustomer = "coupon_uses_coustomer"
        case coupon_active = "coupon_active"
        case coupon_deleted = "coupon_deleted"
        case couponlang_coupon_id = "couponlang_coupon_id"
        case couponlang_lang_id = "couponlang_lang_id"
        case coupon_title = "coupon_title"
        case coupon_description = "coupon_description"
        case coupon_used_count = "coupon_used_count"
        case coupon_hold_count = "coupon_hold_count"
        case user_coupon_used_count = "user_coupon_used_count"
        case offerImage = "offerImage"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        coupon_id = try values.decodeIfPresent(String.self, forKey: .coupon_id)
        coupon_identifier = try values.decodeIfPresent(String.self, forKey: .coupon_identifier)
        coupon_type = try values.decodeIfPresent(String.self, forKey: .coupon_type)
        coupon_code = try values.decodeIfPresent(String.self, forKey: .coupon_code)
        coupon_valid_for = try values.decodeIfPresent(String.self, forKey: .coupon_valid_for)
        coupon_min_order_value = try values.decodeIfPresent(String.self, forKey: .coupon_min_order_value)
        coupon_discount_in_percent = try values.decodeIfPresent(String.self, forKey: .coupon_discount_in_percent)
        coupon_discount_value = try values.decodeIfPresent(String.self, forKey: .coupon_discount_value)
        coupon_max_discount_value = try values.decodeIfPresent(String.self, forKey: .coupon_max_discount_value)
        coupon_start_date = try values.decodeIfPresent(String.self, forKey: .coupon_start_date)
        coupon_end_date = try values.decodeIfPresent(String.self, forKey: .coupon_end_date)
        coupon_uses_count = try values.decodeIfPresent(String.self, forKey: .coupon_uses_count)
        coupon_uses_coustomer = try values.decodeIfPresent(String.self, forKey: .coupon_uses_coustomer)
        coupon_active = try values.decodeIfPresent(String.self, forKey: .coupon_active)
        coupon_deleted = try values.decodeIfPresent(String.self, forKey: .coupon_deleted)
        couponlang_coupon_id = try values.decodeIfPresent(String.self, forKey: .couponlang_coupon_id)
        couponlang_lang_id = try values.decodeIfPresent(String.self, forKey: .couponlang_lang_id)
        coupon_title = try values.decodeIfPresent(String.self, forKey: .coupon_title)
        coupon_description = try values.decodeIfPresent(String.self, forKey: .coupon_description)
        coupon_used_count = try values.decodeIfPresent(String.self, forKey: .coupon_used_count)
        coupon_hold_count = try values.decodeIfPresent(String.self, forKey: .coupon_hold_count)
        user_coupon_used_count = try values.decodeIfPresent(String.self, forKey: .user_coupon_used_count)
        offerImage = try values.decodeIfPresent(String.self, forKey: .offerImage)
    }
    
}
