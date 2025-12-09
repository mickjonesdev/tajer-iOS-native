//
//  ShopDetailListingFilterModel.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 04/03/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import Foundation


protocol shopDeatil {
    init(instance: Self)
}

extension shopDeatil {
    func copy() -> Self {
        return Self.init(instance: self)
    }
}

class ShopDetailListingFilterModel: shopDeatil {
   
    init() {}
    required init(instance : ShopDetailListingFilterModel) {
        self.page = instance.page
        self.categoryID = instance.categoryID
        self.shopID = instance.shopID
        self.collectionID = instance.collectionID
        self.keyword = instance.keyword
        self.seletdIdsArray = instance.seletdIdsArray
        self.seletedbrands = instance.seletedbrands
        self.seletedCategory = instance.seletedCategory
        self.otherSelectedFilters = instance.otherSelectedFilters
        self.minPriceRange = instance.minPriceRange
        self.maxPriceRange = instance.maxPriceRange
        self.brandID = instance.brandID
        self.currency = instance.currency
        self.currency_id = instance.currency_id
        self.conditions = instance.conditions
        self.featured = instance.featured
        self.sortByKey = instance.sortByKey
        self.excludeOutOfStock = instance.excludeOutOfStock
        self.seletedParentCategory = instance.seletedParentCategory
    }
    
    var page            : Int = 1
    // var pagesize        : Int
    var categoryID      : Int?
    var shopID          : Int?
    var collectionID    : Int?
    var keyword         : String?
    var seletdIdsArray : [Int] = []
    var seletedbrands : [BrandsModel] = []
    var seletedCategory : [SelectedItemsModel] = []
    var otherSelectedFilters: [Int] = []
    var minPriceRange: String?
    var maxPriceRange: String?
    var brandID : Int?
    var currency : Int?
    var currency_id : Int?
    
    var conditions      : [Int] = []
    var featured        : Int?
    var sortByKey       : String?
    var excludeOutOfStock : Bool?
    
    var seletedParentCategory : [CategoryModel] = []
    
    func getParams() -> [String:Any]{
        var dict = [String:Any]()
        dict["page"] = page
        dict["keyword"] = keyword
        dict["sortBy"] = sortByKey
        if self.seletedbrands.count > 0 {
            dict["brand"] = "\(seletedbrands.map({$0.brand_id}))"
        } else {
            dict["brand"] = brandID
        }
        dict["price-min-range"] = minPriceRange
        dict["price-max-range"] = maxPriceRange
        
        if self.seletedCategory.count > 0 {
            dict["prodcat"] = "\(seletedCategory.compactMap({$0.seletedId.toInt}))"
        } else {
            dict["prodcat"] = categoryID
        }
        
        if self.conditions.count > 0 {
            dict["condition"] = "\(conditions)"
        }
        
        if self.otherSelectedFilters.count > 0 {
            dict["optionvalue"] = "\(otherSelectedFilters)"
        }
        dict["shop_id"] = shopID
        dict["currency_id"] = UserDeafultData.currencyCode
        
        print("FilterDict:-",dict)
        
        return dict
    }
    
}
