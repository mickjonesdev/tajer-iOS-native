//
//  CollectionProductsDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 12/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension PostVM {
    //MARK:- Feature Category List Parsing
    func collectionProductsData(responseDict : ResponseJSON){
        if let responseData = try? responseDict["data"].rawData() {
            do {
                 collectionProductList = try JSONDecoder().decode(CollectionProductDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
    }
}



struct CollectionProductDataModel : Codable {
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
    let canonicalUrl : String?
    let productSearchPageType : String?
    let recordId : String?
    let bannerListigUrl : String?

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
        case canonicalUrl = "canonicalUrl"
        case productSearchPageType = "productSearchPageType"
        case recordId = "recordId"
        case bannerListigUrl = "bannerListigUrl"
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
        canonicalUrl = try values.decodeIfPresent(String.self, forKey: .canonicalUrl)
        productSearchPageType = try values.decodeIfPresent(String.self, forKey: .productSearchPageType)
        recordId = try values.decodeIfPresent(String.self, forKey: .recordId)
        bannerListigUrl = try values.decodeIfPresent(String.self, forKey: .bannerListigUrl)
    }

}
