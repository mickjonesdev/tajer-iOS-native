//
//  FilterModel.swift
//  YoKartBuyer
//
//  Created by Mac on 8/28/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

struct YKGetProductListFilter {
    var page            : Int
   // var pagesize        : Int
    var categoryID      : Int?
    var shopID          : Int?
    var collectionID    : Int?
    var keyword         : String?
    var seletdIdsArray : [Int] = []
    var seletedbrands : [BrandsModel] = []
    var seletedCategory : [SelectedItemsModel] = []
    var otherSelectedFilters: [Int] = []
    var minPriceRange: Int?
    var maxPriceRange: Int?
    var brandID : Int?
    var currency : Int?
    var currency_id : Int?
    
    var conditions      : [Any]?
    var featured        : Int?
    var sortByKey       : String?
    var excludeOutOfStock : Bool
    init(
        page            : Int,
       // pagesize        : Int,
        categoryID      : Int?,
        shopID          : Int?,
        collectionID    : Int? = nil,
        keyword         : String? = nil,
       
        seletedbrands   : [BrandsModel] = [],
        seletdbrandIds  : [Int]? = nil,
        seletedCategory : [SelectedItemsModel] = [],
        conditions      : [Any] = [],
        minPriceRange   : Int? = nil,
        maxPriceRange   : Int? = nil,
        featured        : Int? = nil,
        brandID         : Int? = nil,
        currency_id      : Int? = nil,
        sortByKey       : String? = nil,
        excludeOutOfStock : Bool = false) {
        
        self.page           = page
        //self.pagesize       = pagesize
        self.categoryID     = categoryID
        self.shopID         = shopID
        self.collectionID   = collectionID
        self.keyword        = keyword
        
        self.seletedbrands  = seletedbrands
        
        self.conditions     = conditions
        self.minPriceRange  = minPriceRange
        self.maxPriceRange  = maxPriceRange
        self.featured       = featured
        self.sortByKey      = sortByKey
        self.brandID        = brandID
        self.currency_id    = currency_id
        self.excludeOutOfStock = excludeOutOfStock
    }
    
    var encodeToDict: JSONDictionary {
        var parameterDict = JSONDictionary()
        parameterDict["keyword"] = keyword
        parameterDict["sortBy"] = sortByKey
        if self.seletedbrands.count > 0 {
            parameterDict["brand"] = "\(seletedbrands.map({$0.brand_id}))"
        } else {
            parameterDict["brand"] = brandID
        }
        // parameterDict["brand_id"] = brandID
       
        // parameterDict["out_of_stock"] = out_of_stock
        parameterDict["price-min-range"] = minPriceRange
        parameterDict["price-max-range"] = maxPriceRange
        parameterDict["currency_id"] = currency_id
       // parameterDict["pageSize"] = pagesize
        parameterDict["page"] = page
        if self.seletedCategory.count > 0 {
            parameterDict["prodcat"] = "\(seletedCategory.compactMap({$0.seletedId.toInt}))"
        } else {
           parameterDict["prodcat"] = categoryID
        }
        if self.conditions!.count > 0 {
        parameterDict["condition"] = conditions
        }
        if self.otherSelectedFilters.count > 0 {
         parameterDict["optionvalue"] = "\(otherSelectedFilters)"
        }
        parameterDict["shop_id"] = shopID
        
        return parameterDict
    }
    
}
//Optional([\"prodcat\": \"[\\\"109\\\", \\\"112\\\", \\\"156\\\"]\"
