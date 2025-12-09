//
//  ViewCategoryModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON


struct CategoryViewDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let category : Category?
    var products : [WishListProductsModel]?
    let page : String?
    let pageSize : String?
    let categoryId : String?
    let pageCount : String?
    var recordCount : String?
    let pageTitle : String?
    let canonicalUrl : String?
    let productSearchPageType : String?
    let recordId : String?
    let bannerListigUrl : String?
    let siteLangId : String?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case category = "category"
        case products = "products"
        case page = "page"
        case pageSize = "pageSize"
        case categoryId = "categoryId"
        case pageCount = "pageCount"
        case recordCount = "recordCount"
        case pageTitle = "pageTitle"
        case canonicalUrl = "canonicalUrl"
        case productSearchPageType = "productSearchPageType"
        case recordId = "recordId"
        case bannerListigUrl = "bannerListigUrl"
        case siteLangId = "siteLangId"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        category = try values.decodeIfPresent(Category.self, forKey: .category)
        products = try values.decodeIfPresent([WishListProductsModel].self, forKey: .products)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageSize = try values.decodeIfPresent(String.self, forKey: .pageSize)
        categoryId = try values.decodeIfPresent(String.self, forKey: .categoryId)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        pageTitle = try values.decodeIfPresent(String.self, forKey: .pageTitle)
        canonicalUrl = try values.decodeIfPresent(String.self, forKey: .canonicalUrl)
        productSearchPageType = try values.decodeIfPresent(String.self, forKey: .productSearchPageType)
        recordId = try values.decodeIfPresent(String.self, forKey: .recordId)
        bannerListigUrl = try values.decodeIfPresent(String.self, forKey: .bannerListigUrl)
        siteLangId = try values.decodeIfPresent(String.self, forKey: .siteLangId)
    }
    
}

//MARK:- Category Data Model
struct Category : Codable {
    let prodcat_id : String?
    let prodcat_name : String?
    let prodcat_description : String?
    let prodcat_code : String?
    let banner : Banner?
    
    enum CodingKeys: String, CodingKey {
        
        case prodcat_id = "prodcat_id"
        case prodcat_name = "prodcat_name"
        case prodcat_description = "prodcat_description"
        case prodcat_code = "prodcat_code"
        case banner = "banner"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        prodcat_id = try values.decodeIfPresent(String.self, forKey: .prodcat_id)
        prodcat_name = try values.decodeIfPresent(String.self, forKey: .prodcat_name)
        prodcat_description = try values.decodeIfPresent(String.self, forKey: .prodcat_description)
        prodcat_code = try values.decodeIfPresent(String.self, forKey: .prodcat_code)
        banner = try values.decodeIfPresent(Banner.self, forKey: .banner)
    }
    
}
//MARK:- Banner Data Model
struct Banner : Codable {
    let afile_id : String?
    let afile_type : String?
    let afile_record_id : String?
    let afile_record_subid : String?
    let afile_lang_id : String?
    let afile_screen : String?
    let afile_physical_path : String?
    let afile_name : String?
    let afile_display_order : String?
    let afile_downloaded_times : String?
    
    enum CodingKeys: String, CodingKey {
        
        case afile_id = "afile_id"
        case afile_type = "afile_type"
        case afile_record_id = "afile_record_id"
        case afile_record_subid = "afile_record_subid"
        case afile_lang_id = "afile_lang_id"
        case afile_screen = "afile_screen"
        case afile_physical_path = "afile_physical_path"
        case afile_name = "afile_name"
        case afile_display_order = "afile_display_order"
        case afile_downloaded_times = "afile_downloaded_times"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        afile_id = try values.decodeIfPresent(String.self, forKey: .afile_id)
        afile_type = try values.decodeIfPresent(String.self, forKey: .afile_type)
        afile_record_id = try values.decodeIfPresent(String.self, forKey: .afile_record_id)
        afile_record_subid = try values.decodeIfPresent(String.self, forKey: .afile_record_subid)
        afile_lang_id = try values.decodeIfPresent(String.self, forKey: .afile_lang_id)
        afile_screen = try values.decodeIfPresent(String.self, forKey: .afile_screen)
        afile_physical_path = try values.decodeIfPresent(String.self, forKey: .afile_physical_path)
        afile_name = try values.decodeIfPresent(String.self, forKey: .afile_name)
        afile_display_order = try values.decodeIfPresent(String.self, forKey: .afile_display_order)
        afile_downloaded_times = try values.decodeIfPresent(String.self, forKey: .afile_downloaded_times)
    }
    
}

//Mark:- Product Data Model
struct Products : Codable {
    let is_in_any_wishlist : String?
    let ufp_id : String?
    let prodcat_code : String?
    let product_id : String?
    let prodcat_id : String?
    let product_name : String?
    let product_model : String?
    let product_short_description : String?
    let product_image_updated_on : String?
    let prodcat_name : String?
    let selprod_id : String?
    let selprod_user_id : String?
    let selprod_code : String?
    let selprod_stock : String?
    let selprod_condition : String?
    let selprod_price : String?
    let selprod_title : String?
    let splprice_display_list_price : String?
    let splprice_display_dis_val : String?
    let splprice_display_dis_type : String?
    let splprice_start_date : String?
    let splprice_end_date : String?
    let brand_id : String?
    let brand_name : String?
    let brand_short_description : String?
    let user_name : String?
    let in_stock : String?
    let selprod_sold_count : String?
    let selprod_return_policy : String?
    let prod_rating : String?
    let selprod_min_order_qty : String?
    let theprice : String?
    let special_price_found : String?
    let product_image_url : String?
    
    enum CodingKeys: String, CodingKey {
        
        case is_in_any_wishlist = "is_in_any_wishlist"
        case ufp_id = "ufp_id"
        case prodcat_code = "prodcat_code"
        case product_id = "product_id"
        case prodcat_id = "prodcat_id"
        case product_name = "product_name"
        case product_model = "product_model"
        case product_short_description = "product_short_description"
        case product_image_updated_on = "product_image_updated_on"
        case prodcat_name = "prodcat_name"
        case selprod_id = "selprod_id"
        case selprod_user_id = "selprod_user_id"
        case selprod_code = "selprod_code"
        case selprod_stock = "selprod_stock"
        case selprod_condition = "selprod_condition"
        case selprod_price = "selprod_price"
        case selprod_title = "selprod_title"
        case splprice_display_list_price = "splprice_display_list_price"
        case splprice_display_dis_val = "splprice_display_dis_val"
        case splprice_display_dis_type = "splprice_display_dis_type"
        case splprice_start_date = "splprice_start_date"
        case splprice_end_date = "splprice_end_date"
        case brand_id = "brand_id"
        case brand_name = "brand_name"
        case brand_short_description = "brand_short_description"
        case user_name = "user_name"
        case in_stock = "in_stock"
        case selprod_sold_count = "selprod_sold_count"
        case selprod_return_policy = "selprod_return_policy"
        case prod_rating = "prod_rating"
        case selprod_min_order_qty = "selprod_min_order_qty"
        case theprice = "theprice"
        case special_price_found = "special_price_found"
        case product_image_url = "product_image_url"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        is_in_any_wishlist = try values.decodeIfPresent(String.self, forKey: .is_in_any_wishlist)
        ufp_id = try values.decodeIfPresent(String.self, forKey: .ufp_id)
        prodcat_code = try values.decodeIfPresent(String.self, forKey: .prodcat_code)
        product_id = try values.decodeIfPresent(String.self, forKey: .product_id)
        prodcat_id = try values.decodeIfPresent(String.self, forKey: .prodcat_id)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        product_model = try values.decodeIfPresent(String.self, forKey: .product_model)
        product_short_description = try values.decodeIfPresent(String.self, forKey: .product_short_description)
        product_image_updated_on = try values.decodeIfPresent(String.self, forKey: .product_image_updated_on)
        prodcat_name = try values.decodeIfPresent(String.self, forKey: .prodcat_name)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        selprod_user_id = try values.decodeIfPresent(String.self, forKey: .selprod_user_id)
        selprod_code = try values.decodeIfPresent(String.self, forKey: .selprod_code)
        selprod_stock = try values.decodeIfPresent(String.self, forKey: .selprod_stock)
        selprod_condition = try values.decodeIfPresent(String.self, forKey: .selprod_condition)
        selprod_price = try values.decodeIfPresent(String.self, forKey: .selprod_price)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        splprice_display_list_price = try values.decodeIfPresent(String.self, forKey: .splprice_display_list_price)
        splprice_display_dis_val = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_val)
        splprice_display_dis_type = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_type)
        splprice_start_date = try values.decodeIfPresent(String.self, forKey: .splprice_start_date)
        splprice_end_date = try values.decodeIfPresent(String.self, forKey: .splprice_end_date)
        brand_id = try values.decodeIfPresent(String.self, forKey: .brand_id)
        brand_name = try values.decodeIfPresent(String.self, forKey: .brand_name)
        brand_short_description = try values.decodeIfPresent(String.self, forKey: .brand_short_description)
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        in_stock = try values.decodeIfPresent(String.self, forKey: .in_stock)
        selprod_sold_count = try values.decodeIfPresent(String.self, forKey: .selprod_sold_count)
        selprod_return_policy = try values.decodeIfPresent(String.self, forKey: .selprod_return_policy)
        prod_rating = try values.decodeIfPresent(String.self, forKey: .prod_rating)
        selprod_min_order_qty = try values.decodeIfPresent(String.self, forKey: .selprod_min_order_qty)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
        special_price_found = try values.decodeIfPresent(String.self, forKey: .special_price_found)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
    }
    
}

//MARK:- Parse Category View
extension PostVM {
   
    func categoryviewResponse(userData : JSON){
        var categoryrviewResponseData : CategoryViewDataModel?
        if let responseData = try? userData["data"].rawData() {
            do {
                categoryrviewResponseData = try JSONDecoder().decode(CategoryViewDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
         }
       categoriesViewList = categoryrviewResponseData
     }
    
  }
