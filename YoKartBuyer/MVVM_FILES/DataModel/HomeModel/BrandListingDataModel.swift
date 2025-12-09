//
//  BrandListingDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 1/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

extension PostVM {
    //MARK:- Brands  List Parsing
    func brandListing(responseDict : ResponseJSON){
        var requestData : BrandListingDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(BrandListingDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        brandListing = requestData
    }
}

struct BrandListingDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let layoutDirection : String?
    var allBrands : [AllBrands]?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case layoutDirection = "layoutDirection"
        case allBrands = "allBrands"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        layoutDirection = try values.decodeIfPresent(String.self, forKey: .layoutDirection)
        allBrands = try values.decodeIfPresent([AllBrands].self, forKey: .allBrands)
    }

}

struct AllBrands : Codable {
    let brand_id : String?
    let brand_name : String?
    let brandImage : String?
    //let products : [Products]?
    let totalProducts : String?
    let brand_image : String?

    enum CodingKeys: String, CodingKey {

        case brand_id = "brand_id"
        case brand_name = "brand_name"
        case brandImage = "brandImage"
        //case products = "products"
        case brand_image  = "brand_image"
        case totalProducts = "totalProducts"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        brand_id = try values.decodeIfPresent(String.self, forKey: .brand_id)
        brand_name = try values.decodeIfPresent(String.self, forKey: .brand_name)
        brandImage = try values.decodeIfPresent(String.self, forKey: .brandImage)
      //  products = try values.decodeIfPresent([Products].self, forKey: .products)
        brand_image = try values.decodeIfPresent(String.self, forKey: .brand_image)
        totalProducts = try values.decodeIfPresent(String.self, forKey: .totalProducts)
    }

}

