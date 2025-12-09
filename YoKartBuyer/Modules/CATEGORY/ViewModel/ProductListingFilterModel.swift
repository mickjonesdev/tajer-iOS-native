//
//  ProductListingFilterModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol Copying {
    init(instance: Self)
}

extension Copying {
    func copy() -> Self {
        return Self.init(instance: self)
    }
}

class ProductListingFilterModel: Copying {
   
    init() {}
    required init(instance : ProductListingFilterModel) {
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
    var productVideoAvailable = 0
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
    var procat_id:String?
    var conditionsForCommingSoon      : [Int] = []
    var seletedParentCategory : [CategoryModel] = []
    var productIds = ""
    
    func getParams() -> [String:Any]{
        var dict = [String:Any]()
        dict["page"] = page
        dict["productVideoAvailable"] = productVideoAvailable
        if productVideoAvailable == 1 {
            dict["productIds"] = productIds
            dict["pageSize"] = "5"
        }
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
        if procat_id == "0"{
            conditionsForCommingSoon.append(4)
            dict["condition"] = "\(conditionsForCommingSoon)"
            //conditions = [4]
        }else{
            if self.conditions.count > 0 {
                dict["condition"] = "\(conditions)"
            }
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

    
//    func getParams() -> [String:Any]{
//        var dict = [String:Any]()
//        dict["page"] = page
//        dict["keyword"] = keyword
//        dict["sortBy"] = sortByKey
//        if self.seletedbrands.count > 0 {
//            dict["brand"] = "\(seletedbrands.map({$0.brand_id}))"
//        } else {
//            dict["brand"] = brandID
//        }
//        dict["price-min-range"] = minPriceRange
//        dict["price-max-range"] = maxPriceRange
//        
//        if self.seletedCategory.count > 0 {
//            dict["prodcat"] = "\(seletedCategory.compactMap({$0.seletedId.toInt}))"
//        } else {
//            let prodcatValue = categoryID != nil ? "\(categoryID!)" : "0"
//            dict["prodcat"] = prodcatValue
//            
//            if prodcatValue == "0" {
//                conditions = [4]
//            }
//        }
//        
//        if self.conditions.count > 0 {
//            dict["condition"] = "\(conditions)"
//        }
//        
//        if self.otherSelectedFilters.count > 0 {
//            dict["optionvalue"] = "\(otherSelectedFilters)"
//        }
//        dict["shop_id"] = shopID
//        dict["currency_id"] = UserDeafultData.currencyCode
//        
//        print("FilterDict:-",dict)
//        
//        return dict
//    }
//    
//}


//page=1
//pageSize=50
//keyword=
//prodcat=
//brand=4
//shop_id=0
