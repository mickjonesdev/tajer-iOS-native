//
//  WishListDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/4/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

struct WishListModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    var products : [WishListProductsModel]?
    let showProductShortDescription : String?
    let showProductReturnPolicy : String?
    let page : String?
    let recordCount : String?
    let pageCount : String?
    let pageSize: String?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case products = "products"
        case showProductShortDescription = "showProductShortDescription"
        case showProductReturnPolicy = "showProductReturnPolicy"
        case page = "page"
        case recordCount = "recordCount"
        case pageCount = "pageCount"
        case pageSize = "pageSize"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        products = try values.decodeIfPresent([WishListProductsModel].self, forKey: .products)
        showProductShortDescription = try values.decodeIfPresent(String.self, forKey: .showProductShortDescription)
        showProductReturnPolicy = try values.decodeIfPresent(String.self, forKey: .showProductReturnPolicy)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        pageSize = try values.decodeIfPresent(String.self, forKey: .pageSize)
    }
    
}


struct WishListProductsModelSa : Codable {
    let selprod_id : String?
    let selprod_title : String?
    let product_id : String?
    let prodcat_id : String?
    let ufp_id : String?
    let product_name : String?
    let prodcat_name : String?
    let product_image_updated_on : String?
    let in_stock : String?
    let brand_id : String?
    let product_model : String?
    let brand_name : String?
    let theprice : String?
    let splprice_display_list_price : String?
    let splprice_display_dis_val : String?
    let splprice_display_dis_type : String?
    let special_price_found : String?
    let selprod_price : String?
    let selprod_user_id : String?
    let selprod_code : String?
    let selprod_sold_count : String?
    let selprod_condition : String?
    let is_in_any_wishlist : String?
    let uwlp_uwlist_id : String?
    let prod_rating : String?
    let product_image_url : String?
    let selprod_min_order_qty : String?
    let product_description : String?
    
    enum CodingKeys: String, CodingKey {
        
        case selprod_id = "selprod_id"
        case selprod_title = "selprod_title"
        case product_id = "product_id"
        case prodcat_id = "prodcat_id"
        case ufp_id = "ufp_id"
        case product_name = "product_name"
        case prodcat_name = "prodcat_name"
        case product_image_updated_on = "product_image_updated_on"
        case in_stock = "in_stock"
        case brand_id = "brand_id"
        case product_model = "product_model"
        case brand_name = "brand_name"
        case theprice = "theprice"
        case splprice_display_list_price = "splprice_display_list_price"
        case splprice_display_dis_val = "splprice_display_dis_val"
        case splprice_display_dis_type = "splprice_display_dis_type"
        case special_price_found = "special_price_found"
        case selprod_price = "selprod_price"
        case selprod_user_id = "selprod_user_id"
        case selprod_code = "selprod_code"
        case selprod_sold_count = "selprod_sold_count"
        case selprod_condition = "selprod_condition"
        case is_in_any_wishlist = "is_in_any_wishlist"
        case uwlp_uwlist_id = "uwlp_uwlist_id"
        case prod_rating = "prod_rating"
        case product_image_url = "product_image_url"
        case selprod_min_order_qty = "selprod_min_order_qty"
        case product_description = "product_description"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        product_id = try values.decodeIfPresent(String.self, forKey: .product_id)
        prodcat_id = try values.decodeIfPresent(String.self, forKey: .prodcat_id)
        ufp_id = try values.decodeIfPresent(String.self, forKey: .ufp_id)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        prodcat_name = try values.decodeIfPresent(String.self, forKey: .prodcat_name)
        product_image_updated_on = try values.decodeIfPresent(String.self, forKey: .product_image_updated_on)
        in_stock = try values.decodeIfPresent(String.self, forKey: .in_stock)
        brand_id = try values.decodeIfPresent(String.self, forKey: .brand_id)
        product_model = try values.decodeIfPresent(String.self, forKey: .product_model)
        brand_name = try values.decodeIfPresent(String.self, forKey: .brand_name)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
        splprice_display_list_price = try values.decodeIfPresent(String.self, forKey: .splprice_display_list_price)
        splprice_display_dis_val = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_val)
        splprice_display_dis_type = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_type)
        special_price_found = try values.decodeIfPresent(String.self, forKey: .special_price_found)
        selprod_price = try values.decodeIfPresent(String.self, forKey: .selprod_price)
        selprod_user_id = try values.decodeIfPresent(String.self, forKey: .selprod_user_id)
        selprod_code = try values.decodeIfPresent(String.self, forKey: .selprod_code)
        selprod_sold_count = try values.decodeIfPresent(String.self, forKey: .selprod_sold_count)
        selprod_condition = try values.decodeIfPresent(String.self, forKey: .selprod_condition)
        is_in_any_wishlist = try values.decodeIfPresent(String.self, forKey: .is_in_any_wishlist)
        uwlp_uwlist_id = try values.decodeIfPresent(String.self, forKey: .uwlp_uwlist_id)
        prod_rating = try values.decodeIfPresent(String.self, forKey: .prod_rating)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        selprod_min_order_qty = try values.decodeIfPresent(String.self, forKey: .selprod_min_order_qty)
        product_description = try values.decodeIfPresent(String.self, forKey: .product_description)
    }
    
}

//MARK:- Parse WishList  Model
extension PostVM {
    
    func wishListResponse(wishListData : JSON){
        var wishListResponseData : WishListModel?
        if let responseData = try? wishListData["data"].rawData() {
            do {
                wishListResponseData = try JSONDecoder().decode(WishListModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        wishListResponse = wishListResponseData
    }
    
}
