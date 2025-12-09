//
//  ProductSearchDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 8/2/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation


extension PostVM {
    //MARK:- Product Autocomplete List Parsing
    
    func productAutocompleteData(responseDict : ResponseJSON){
        var requestData : ProductSearchModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(ProductSearchModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
          productAutocompleteList = requestData
    }
    
    //MARK:- Download link List Parsing
    func downloadlinkData(responseDict : ResponseJSON){
        var requestData : DownloadDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(DownloadDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        //downloadlinkList = requestData
    }
}




//MARK:- Product Search Data Model

struct ProductSearchModel : Codable {
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let suggestions : Suggestions?
    let currencySymbol : String?

    enum CodingKeys: String, CodingKey {

        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case suggestions = "suggestions"
        case currencySymbol = "currencySymbol"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        suggestions = try values.decodeIfPresent(Suggestions.self, forKey: .suggestions)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
    }
    
    struct Brands : Codable {
        let brand_name : String?
        let brand_id : String?

        enum CodingKeys: String, CodingKey {

            case brand_name = "brand_name"
            case brand_id = "brand_id"
        }

        init(from decoder: Decoder) throws {
            let values = try decoder.container(keyedBy: CodingKeys.self)
            brand_name = try values.decodeIfPresent(String.self, forKey: .brand_name)
            brand_id = try values.decodeIfPresent(String.self, forKey: .brand_id)
        }
    }
    
    struct Tags : Codable {
        let tag_id : String?
        let tag_name : String?
        let level : String?

        enum CodingKeys: String, CodingKey {

            case tag_id = "tag_id"
            case tag_name = "tag_name"
            case level = "level"
        }

        init(from decoder: Decoder) throws {
            let values = try decoder.container(keyedBy: CodingKeys.self)
            tag_id = try values.decodeIfPresent(String.self, forKey: .tag_id)
            tag_name = try values.decodeIfPresent(String.self, forKey: .tag_name)
            level = try values.decodeIfPresent(String.self, forKey: .level)
        }

    }
    
    struct Suggestions : Codable {
        let tags : [Tags]?
        let products : [Products]?
        let brands : [Brands]?
        let categories : [Categories]?

        enum CodingKeys: String, CodingKey {

            case tags = "tags"
            case products = "products"
            case brands = "brands"
            case categories = "categories"
        }

        init(from decoder: Decoder) throws {
            let values = try decoder.container(keyedBy: CodingKeys.self)
            tags = try values.decodeIfPresent([Tags].self, forKey: .tags)
            products = try values.decodeIfPresent([Products].self, forKey: .products)
            brands = try values.decodeIfPresent([Brands].self, forKey: .brands)
            categories = try values.decodeIfPresent([Categories].self, forKey: .categories)
        }
    }
    
    struct Categories : Codable {
        let category_id : String?
        let category_name : String?

        enum CodingKeys: String, CodingKey {

            case category_id = "category_id"
            case category_name = "category_name"
        }

        init(from decoder: Decoder) throws {
            let values = try decoder.container(keyedBy: CodingKeys.self)
            category_id = try values.decodeIfPresent(String.self, forKey: .category_id)
            category_name = try values.decodeIfPresent(String.self, forKey: .category_name)
        }
    }
    
    struct SearchProductsList : Codable {
        let selprod_title : String?
       // let keyword_relevancyword_relevancy : String?
        let level : String?
        let availableInLocation : String?
        let prodcat_name : String?
        let selprod_id : String?

        enum CodingKeys: String, CodingKey {

            case selprod_title = "selprod_title"
           // case keyword_relevancy = "keyword_relevancy"
            case level = "level"
            case availableInLocation = "availableInLocation"
            case prodcat_name = "prodcat_name"
            case selprod_id = "selprod_id"
        }

        init(from decoder: Decoder) throws {
            let values = try decoder.container(keyedBy: CodingKeys.self)
            selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
          //  keyword_relevancy = try values.decodeIfPresent(String.self, forKey: .keyword_relevancy)
            level = try values.decodeIfPresent(String.self, forKey: .level)
            availableInLocation = try values.decodeIfPresent(String.self, forKey: .availableInLocation)
            prodcat_name = try values.decodeIfPresent(String.self, forKey: .prodcat_name)
            selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        }

    }
    
    struct SearchTagLists : Codable {
        let tag_id : String?
        let level : String?
        let tag_name : String?
        
        enum CodingKeys: String, CodingKey {
            
            case tag_id = "tag_id"
            case level = "level"
            case tag_name = "tag_name"
        }
        
        init(from decoder: Decoder) throws {
            let values = try decoder.container(keyedBy: CodingKeys.self)
            tag_id = try values.decodeIfPresent(String.self, forKey: .tag_id)
            level = try values.decodeIfPresent(String.self, forKey: .level)
            tag_name = try values.decodeIfPresent(String.self, forKey: .tag_name)
        }
        
    }


    
}

//MARK:- Suggestion Data Model

struct Suggestions : Codable {
    let value : String?
    
    enum CodingKeys: String, CodingKey {
       case value = "value"
    }
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        value = try values.decodeIfPresent(String.self, forKey: .value)
    }
    
}
