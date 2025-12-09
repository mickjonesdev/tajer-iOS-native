//
//  ShopviewDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 8/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation


extension PostVM {
    //MARK:- Shop view Data Parsing
    func shopviewData(responseDict : ResponseJSON){
        var requestData : ShopViewModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(ShopViewModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        shopViewList = requestData
    }
}

struct ShopViewModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let products : [WishListProductsModel]?
    let shop : Shop?
    let page : String?
    let pageSize : String?
    let shopId : String?
    let pageCount : String?
    let postedData : PostedData?
    let recordCount : String?
    let siteLangId : String?
    let allShops  : [Shop]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case products = "products"
        case shop = "shop"
        case page = "page"
        case pageSize = "pageSize"
        case shopId = "shopId"
        case pageCount = "pageCount"
        case postedData = "postedData"
        case recordCount = "recordCount"
        case siteLangId = "siteLangId"
        case allShops    = "allShops"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        products = try values.decodeIfPresent([WishListProductsModel].self, forKey: .products)
        shop = try values.decodeIfPresent(Shop.self, forKey: .shop)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageSize = try values.decodeIfPresent(String.self, forKey: .pageSize)
        shopId = try values.decodeIfPresent(String.self, forKey: .shopId)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        postedData = try values.decodeIfPresent(PostedData.self, forKey: .postedData)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        siteLangId = try values.decodeIfPresent(String.self, forKey: .siteLangId)
        allShops = try values.decodeIfPresent([Shop].self, forKey: .allShops)
    }
    
}

struct Policies : Codable {
    let title : String?
    let description : String?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case description = "description"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        description = try values.decodeIfPresent(String.self, forKey: .description)
    }
    
}


struct Shop : Codable {
    let shop_id : String?
    let user_name : String?
    let user_regdate : String?
    let shop_user_id : String?
    let shop_ltemplate_id : String?
    let shop_created_on : String?
    let shop_name : String?
    let shop_description : String?
    let shop_country_name : String?
    let shop_state_name : String?
    let shop_city : String?
    let is_favorite : String?
    let shop_owner_name : String?
    let shop_owner_username : String?
    let rating : String?
    let shop_logo : String?
    let shop_banner : String?
    let policies : [Policies]?
    let shopLogo : String?
    let socialPlatforms : [SocialPlatforms]?
    let badges : [Badges]?
    let shopDes : ShopDes?
    
    enum CodingKeys: String, CodingKey {
        
        case shop_id = "shop_id"
        case user_name = "user_name"
        case user_regdate = "user_regdate"
        case shop_user_id = "shop_user_id"
        case shop_ltemplate_id = "shop_ltemplate_id"
        case shop_created_on = "shop_created_on"
        case shop_name = "shop_name"
        case shop_description = "shop_description"
        case shop_country_name = "shop_country_name"
        case shop_state_name = "shop_state_name"
        case shop_city = "shop_city"
        case is_favorite = "is_favorite"
        case shop_owner_name = "shop_owner_name"
        case shop_owner_username = "shop_owner_username"
        case rating = "rating"
        case shop_logo = "shop_logo"
        case shop_banner = "shop_banner"
        case policies = "policies"
        case shopLogo = "shopLogo"
        case socialPlatforms = "socialPlatforms"
        case badges = "badges"
        case shopDes = "description"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        shop_id = try values.decodeIfPresent(String.self, forKey: .shop_id)
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        user_regdate = try values.decodeIfPresent(String.self, forKey: .user_regdate)
        shop_user_id = try values.decodeIfPresent(String.self, forKey: .shop_user_id)
        shop_ltemplate_id = try values.decodeIfPresent(String.self, forKey: .shop_ltemplate_id)
        shop_created_on = try values.decodeIfPresent(String.self, forKey: .shop_created_on)
        shop_name = try values.decodeIfPresent(String.self, forKey: .shop_name)
        shop_description = try values.decodeIfPresent(String.self, forKey: .shop_description)
        shop_country_name = try values.decodeIfPresent(String.self, forKey: .shop_country_name)
        shop_state_name = try values.decodeIfPresent(String.self, forKey: .shop_state_name)
        shop_city = try values.decodeIfPresent(String.self, forKey: .shop_city)
        is_favorite = try values.decodeIfPresent(String.self, forKey: .is_favorite)
        shop_owner_name = try values.decodeIfPresent(String.self, forKey: .shop_owner_name)
        shop_owner_username = try values.decodeIfPresent(String.self, forKey: .shop_owner_username)
        rating = try values.decodeIfPresent(String.self, forKey: .rating)
        shop_logo = try values.decodeIfPresent(String.self, forKey: .shop_logo)
        shop_banner = try values.decodeIfPresent(String.self, forKey: .shop_banner)
        policies = try values.decodeIfPresent([Policies].self, forKey: .policies)
        shopLogo = try values.decodeIfPresent(String.self, forKey: .shopLogo)
        socialPlatforms = try values.decodeIfPresent([SocialPlatforms].self, forKey: .socialPlatforms)
        badges = try values.decodeIfPresent([Badges].self, forKey: .badges)
        shopDes = try values.decodeIfPresent(ShopDes.self, forKey: .shopDes)
    }
}

struct SocialPlatforms : Codable {
    let splatform_id : String?
    let splatform_user_id : String?
    let splatform_identifier : String?
    let splatform_url : String?
    let splatform_active : String?
    let splatform_icon_class : SocialShareItem
    let splatformlang_splatform_id : String?
    let splatformlang_lang_id : String?
    let splatform_title : String?

    enum CodingKeys: String, CodingKey {

        case splatform_id = "splatform_id"
        case splatform_user_id = "splatform_user_id"
        case splatform_identifier = "splatform_identifier"
        case splatform_url = "splatform_url"
        case splatform_active = "splatform_active"
        case splatform_icon_class = "splatform_icon_class"
        case splatformlang_splatform_id = "splatformlang_splatform_id"
        case splatformlang_lang_id = "splatformlang_lang_id"
        case splatform_title = "splatform_title"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        splatform_id = try values.decodeIfPresent(String.self, forKey: .splatform_id)
        splatform_user_id = try values.decodeIfPresent(String.self, forKey: .splatform_user_id)
        splatform_identifier = try values.decodeIfPresent(String.self, forKey: .splatform_identifier)
        splatform_url = try values.decodeIfPresent(String.self, forKey: .splatform_url)
        splatform_active = try values.decodeIfPresent(String.self, forKey: .splatform_active)
        splatform_icon_class = try values.decode(SocialShareItem.self, forKey: .splatform_icon_class)
        splatformlang_splatform_id = try values.decodeIfPresent(String.self, forKey: .splatformlang_splatform_id)
        splatformlang_lang_id = try values.decodeIfPresent(String.self, forKey: .splatformlang_lang_id)
        splatform_title = try values.decodeIfPresent(String.self, forKey: .splatform_title)
    }

}



struct ShopDes : Codable {
    let title : String?
    let description : String?


    enum CodingKeys: String, CodingKey {

        case title = "title"
        case description = "description"
      
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        description = try values.decodeIfPresent(String.self, forKey: .description)
    }

}

