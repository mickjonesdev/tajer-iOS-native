//
//  featureCategoryModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/29/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension PostVM {
    //MARK:- Feature Category List Parsing
    func featureCategoryData(responseDict : ResponseJSON){
        if let responseData = try? responseDict["data"].rawData() {
            do {
                featureCategoryList = try JSONDecoder().decode(FeatureCategoryModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
    }
}


struct FeatureCategoryModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let recordCount : String?
    let collection : CollectionItemModel?
    var collectionItems : [CategoryData]?
    let sponsoredProds : [CartItemProductModel]?
    let page : String?
    let pageCount : String?
    
    
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case recordCount = "recordCount"
        case collection = "collection"
        case collectionItems = "collectionItems"
        case sponsoredProds = "sponsoredProds"
        case page = "page"
        case pageCount = "pageCount"
        
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        collection = try values.decodeIfPresent(CollectionItemModel.self, forKey: .collection)
        collectionItems = try values.decodeIfPresent([CategoryData].self, forKey: .collectionItems)
        sponsoredProds = try values.decodeIfPresent([CartItemProductModel].self, forKey: .sponsoredProds)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
    }
    
}

struct CollectionItemModel : Codable {
    let collection_id : String?
    let collection_url_type:String?
    let collection_url_title:String?
    let collection_name : String?
    let collection_identifier : String?
    let collection_type : String?
    let collection_criteria : String?
    let collection_primary_records : String?
    let collection_child_records : String?
    let collection_display_order : String?
    let collection_active : String?
    let collection_deleted : String?
    let collection_link_url : String?
    let collection_layout_type : String?
    let collection_display_media_only : String?
    let collection_img_updated_on : String?

    enum CodingKeys: String, CodingKey {
        case  collection_url_type  = "collection_url_type"
        case  collection_url_title = "collection_url_title"
        case collection_id = "collection_id"
        case collection_name = "collection_name"
        case collection_identifier = "collection_identifier"
        case collection_type = "collection_type"
        case collection_criteria = "collection_criteria"
        case collection_primary_records = "collection_primary_records"
        case collection_child_records = "collection_child_records"
        case collection_display_order = "collection_display_order"
        case collection_active = "collection_active"
        case collection_deleted = "collection_deleted"
        case collection_link_url = "collection_link_url"
        case collection_layout_type = "collection_layout_type"
        case collection_display_media_only = "collection_display_media_only"
        case collection_img_updated_on = "collection_img_updated_on"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        collection_id = try values.decodeIfPresent(String.self, forKey: .collection_id)
        collection_name = try values.decodeIfPresent(String.self, forKey: .collection_name)
        collection_identifier = try values.decodeIfPresent(String.self, forKey: .collection_identifier)
        collection_type = try values.decodeIfPresent(String.self, forKey: .collection_type)
        collection_criteria = try values.decodeIfPresent(String.self, forKey: .collection_criteria)
        collection_primary_records = try values.decodeIfPresent(String.self, forKey: .collection_primary_records)
        collection_child_records = try values.decodeIfPresent(String.self, forKey: .collection_child_records)
        collection_display_order = try values.decodeIfPresent(String.self, forKey: .collection_display_order)
        collection_active = try values.decodeIfPresent(String.self, forKey: .collection_active)
        collection_deleted = try values.decodeIfPresent(String.self, forKey: .collection_deleted)
        collection_link_url = try values.decodeIfPresent(String.self, forKey: .collection_link_url)
        collection_layout_type = try values.decodeIfPresent(String.self, forKey: .collection_layout_type)
        collection_display_media_only = try values.decodeIfPresent(String.self, forKey: .collection_display_media_only)
        collection_img_updated_on = try values.decodeIfPresent(String.self, forKey: .collection_img_updated_on)
        collection_url_title = try values.decodeIfPresent(String.self, forKey: .collection_url_title)
        collection_url_type = try values.decodeIfPresent(String.self, forKey: .collection_url_type)
    }

}
