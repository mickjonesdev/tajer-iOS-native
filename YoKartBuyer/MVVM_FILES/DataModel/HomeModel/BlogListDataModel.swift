//
//  BlogListDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 1/31/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

extension PostVM {
    //MARK:- Blog Module Parsing
    func blogListing(responseDict : ResponseJSON){
        var requestData : BlogListModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(BlogListModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        blogListing = requestData
    }
    
    func blogDetails(responseDict : ResponseJSON){
        var requestData : BlogDetailModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(BlogDetailModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        blogDetils = requestData
    }
    
}


struct BlogListModel : Decodable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let page : String?
    let pageCount : String?
    let postList : [BlogsModel]?
    let recordCount : String?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case page = "page"
        case pageCount = "pageCount"
        case postList = "postList"
        case recordCount = "recordCount"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        postList = try values.decodeIfPresent([BlogsModel].self, forKey: .postList)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
    }

}


struct BlogDetailModel : Decodable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let post_images : [String]?
    let blogPostData : BlogsModel?
    let socialShareContent : SocialShareContent?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case post_images = "post_images"
        case blogPostData = "blogPostData"
        case socialShareContent = "socialShareContent"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        post_images = try values.decodeIfPresent([String].self, forKey: .post_images)
        blogPostData = try values.decodeIfPresent(BlogsModel.self, forKey: .blogPostData)
        socialShareContent = try values.decodeIfPresent(SocialShareContent.self, forKey: .socialShareContent)
    }

}

