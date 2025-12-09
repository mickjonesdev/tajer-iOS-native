//
//  FilterDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 8/26/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension PostVM {
    //MARK:- Product Autocomplete List Parsing
     func getFiltereData(responseDict : ResponseJSON){
        var requestData : GetFilterDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(GetFilterDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
         }
        filterResponseData = requestData
     }
  }

enum ApiFilterType: String, Codable {
    case categories = "1"
    case brands = "2"
    case options = "3"
    case sortBy = "4"
    case price = "5"
    case condition = "6"
    case availablity = "7"
}

struct FitlersData<T: Codable>: Codable {
    var categoriesArr : [CategoryModel]?
    var brandsArr : [BrandsModel]?
    var priceArr : PriceArr?
    var options : [OptionRows]?
    var sortBy : [ConditionsArr]?
}


struct Filters: Codable {
    var option_id : String?
    var title : String?
    var type : ApiFilterType
    var data : [Data]?
    var categoriesArr : [CategoryModel]?
    var brandsArr : [BrandsModel]?
    var priceArr : [PriceArr]?
    var options : [OptionRows]?
    var sortBy : [ConditionsArr]?
    var mapOptions : [Values]?
    var conditionArr : [ConditionsArr]?
    var option_is_color : String?
    
    enum CodingKeys: String, CodingKey {
        case option_id = "option_id"
        case title = "title"
        case type = "type"
        case data = "data"
        case option_is_color = "option_is_color"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        option_id = try values.decodeIfPresent(String.self, forKey: .option_id)
        option_is_color = try values.decodeIfPresent(String.self, forKey: .option_is_color)
        type = try values.decodeIfPresent(ApiFilterType.self, forKey: .type) ?? ApiFilterType.sortBy
        switch type {
        case .categories:
            categoriesArr = try values.decodeIfPresent([CategoryModel].self, forKey: .data)
        case .brands:
            brandsArr = try values.decodeIfPresent([BrandsModel].self, forKey: .data)
        case .options:
            mapOptions = try values.decodeIfPresent([Values].self, forKey: .data)
            options = try values.decodeIfPresent([OptionRows].self, forKey: .data)
        case .sortBy:
            sortBy = try values.decodeIfPresent([ConditionsArr].self, forKey: .data)
        case .price:
            priceArr = try values.decodeIfPresent([PriceArr].self, forKey: .data)
        case .condition:
            conditionArr = try values.decodeIfPresent([ConditionsArr].self, forKey: .data)
        case .availablity:
            break
            //priceArr = try values.decodeIfPresent([PriceArr].self, forKey: .data)
        }
    }
}

struct GetFilterDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let productFiltersArr : ProductFiltersArr?
    let headerFormParamsAssocArr : HeaderFormParamsAssocArr?
    let categoriesArr : [CategoryModel]?
    let shopCatFilters : String?
    let prodcatArr : [String]?
    var brandsArr : [BrandsModel]?
    let brandsCheckedArr : [String]?
    let optionValueCheckedArr : [String]?
    let conditionsArr : [ConditionsArr]?
    let conditionsCheckedArr : [String]?
    var options : [OptionRows]?
    let priceArr : PriceArr?
    let priceInFilter : String?
    let filterDefaultMinValue : String?
    let filterDefaultMaxValue : String?
    let availability : String?
    let availabilityArr : [AvailabilityArr]?
    let filters : [Filters]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case productFiltersArr = "productFiltersArr"
        case headerFormParamsAssocArr = "headerFormParamsAssocArr"
        case categoriesArr = "categoriesArr"
        case shopCatFilters = "shopCatFilters"
        case prodcatArr = "prodcatArr"
        case brandsArr = "brandsArr"
        case brandsCheckedArr = "brandsCheckedArr"
        case optionValueCheckedArr = "optionValueCheckedArr"
        case conditionsArr = "conditionsArr"
        case conditionsCheckedArr = "conditionsCheckedArr"
        case options = "options"
        case priceArr = "priceArr"
        case priceInFilter = "priceInFilter"
        case filterDefaultMinValue = "filterDefaultMinValue"
        case filterDefaultMaxValue = "filterDefaultMaxValue"
        case availability = "availability"
        case availabilityArr = "availabilityArr"
        case filters = "filters"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        productFiltersArr = try values.decodeIfPresent(ProductFiltersArr.self, forKey: .productFiltersArr)
        headerFormParamsAssocArr = try values.decodeIfPresent(HeaderFormParamsAssocArr.self, forKey: .headerFormParamsAssocArr)
        categoriesArr = try values.decodeIfPresent([CategoryModel].self, forKey: .categoriesArr)
        shopCatFilters = try values.decodeIfPresent(String.self, forKey: .shopCatFilters)
        prodcatArr = try values.decodeIfPresent([String].self, forKey: .prodcatArr)
        brandsArr = try values.decodeIfPresent([BrandsModel].self, forKey: .brandsArr)
        brandsCheckedArr = try values.decodeIfPresent([String].self, forKey: .brandsCheckedArr)
        optionValueCheckedArr = try values.decodeIfPresent([String].self, forKey: .optionValueCheckedArr)
        conditionsArr = try values.decodeIfPresent([ConditionsArr].self, forKey: .conditionsArr)
        conditionsCheckedArr = try values.decodeIfPresent([String].self, forKey: .conditionsCheckedArr)
        options = try values.decodeIfPresent([OptionRows].self, forKey: .options)
        priceArr = try values.decodeIfPresent(PriceArr.self, forKey: .priceArr)
        priceInFilter = try values.decodeIfPresent(String.self, forKey: .priceInFilter)
        filterDefaultMinValue = try values.decodeIfPresent(String.self, forKey: .filterDefaultMinValue)
        filterDefaultMaxValue = try values.decodeIfPresent(String.self, forKey: .filterDefaultMaxValue)
        availability = try values.decodeIfPresent(String.self, forKey: .availability)
        availabilityArr = try values.decodeIfPresent([AvailabilityArr].self, forKey: .availabilityArr)
        filters = try values.decodeIfPresent([Filters].self, forKey: .filters)
    }
    
}

struct AvailabilityArr : Codable {
    let in_stock : String?
    
    enum CodingKeys: String, CodingKey {
        
        case in_stock = "in_stock"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        in_stock = try values.decodeIfPresent(String.self, forKey: .in_stock)
    }
    
}

struct HeaderFormParamsAssocArr : Codable {
    let category : String?
    let brand_id : String?
    let keyword : String?
    let position : String?
    let vtype : String?
    let doNotJoinSpecialPrice : String?

    enum CodingKeys: String, CodingKey {

        case category = "category"
        case brand_id = "brand_id"
        case keyword = "keyword"
        case position = "position"
        case vtype = "vtype"
        case doNotJoinSpecialPrice = "doNotJoinSpecialPrice"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        category = try values.decodeIfPresent(String.self, forKey: .category)
        brand_id = try values.decodeIfPresent(String.self, forKey: .brand_id)
        keyword = try values.decodeIfPresent(String.self, forKey: .keyword)
        position = try values.decodeIfPresent(String.self, forKey: .position)
        vtype = try values.decodeIfPresent(String.self, forKey: .vtype)
        doNotJoinSpecialPrice = try values.decodeIfPresent(String.self, forKey: .doNotJoinSpecialPrice)
    }
}

struct PriceArr : Codable {
    let minPrice : String?
    let maxPrice : String?
    let availableInLocation: String?
    var isSelected: Bool = false
    
    enum CodingKeys: String, CodingKey {
        
        case minPrice = "minPrice"
        case maxPrice = "maxPrice"
        case availableInLocation = "availableInLocation"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        minPrice = try values.decodeIfPresent(String.self, forKey: .minPrice)
        maxPrice = try values.decodeIfPresent(String.self, forKey: .maxPrice)
        availableInLocation = try values.decodeIfPresent(String.self, forKey: .availableInLocation)
    }
    
}

struct ProductFiltersArr : Codable {
    let count_for_view_more : String?
    
    enum CodingKeys: String, CodingKey {
        case count_for_view_more = "count_for_view_more"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        count_for_view_more = try values.decodeIfPresent(String.self, forKey: .count_for_view_more)
    }
}

struct ConditionsArr : Codable {
    let title : String?
    let value : String?
    var isSeleted : Bool?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case value = "value"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        value = try values.decodeIfPresent(String.self, forKey: .value)
    }
}
