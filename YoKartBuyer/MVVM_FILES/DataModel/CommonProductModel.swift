//
//  CommonProductModel.swift
//  YoKartBuyer
//
//  Created by Mac on 8/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//
//reportProduct" : "",
//"product_isbn"
import Foundation

class WishListProductsModel : Codable {
    var is_in_any_wishlist : String?
    var ufp_id : String?
    let product_id : String?
    let product_identifier : String?
    let product_name : String?
    let product_seller_id : String?
    let product_model : String?
    let product_type : String?
    let prodcat_id : String?
    let prodcat_name : String?
    let product_upc : String?
    let reportProduct: String?
    let product_isbn : String?
    let product_short_description : String?
    let product_description : String?
    let selprod_id : String
    let selprod_user_id : String?
    let selprod_code : String?
    let selprod_condition : String?
    let selprod_price : String?
    let special_price_found : String?
    let splprice_start_date : String?
    let splprice_end_date : String?
    let selprod_title : String?
    let selprod_warranty : String?
    let selprod_return_policy : String?
    let selprodComments : String?
    let theprice : String?
    let selprod_stock : String?
    let selprod_threshold_stock_level : String?
    let in_stock : String?
    let brand_id : String?
    let brand_name : String?
    let brand_short_description : String?
    let user_name : String?
    let shop_id : String?
    let shop_name : String?
    let prod_rating : String?
    let totReviews : String?
    let selprod_condition_title : String?
    
    let splprice_display_dis_type : String?
    let splprice_display_dis_val : String?
    let splprice_display_list_price : String?
    let product_attrgrp_id : String?
    let product_youtube_video : String?
    let product_cod_enabled : String?
    let selprod_cod_enabled : String?
    let selprod_available_from : String?
    let product_image_url : String?
    //let selectedOptionValues : SelectedOptionValues?
    let moreSellersArr : [MoreSellersArr]?
    let optionsTitle : String?
    let selprod_return_policies : Selprod_return_policies?
    let selprod_warranty_policies : Selprod_warranty_policies?
    let productPolicies : [ProductPolicies]?
    let selprod_min_order_qty : String?
    let productUrl : String?
    let newProductUrl : String?
    let youtubeUrlThumbnail : String?
    var uwlp_uwlist_id: String?
    var isSeletedItem : Bool = true
    var isDescCollapsed  = false
    let inclusiveTax: String?
    let availableInLocation: String?
    var discount : String?
    var shop_lat: String = "0.0"
    var shop_lng: String = "0.0"
    let reviews : ReviewsList?
    var ribbons : [Ribbons]?
    var isOutOfMinOrderQty:String?
    var isComingsoon:String?
    var badges : [Badges]?
    let optionRows:[OptionRows]?
    var product_video_url:URL?
    var afile_physical_path: String?
    var shop_logo_url: URL?
    
    var isFavorite: Bool {
        get {
            if UserDeafultData.isWishlistEnable == "1" {
                return self.is_in_any_wishlist == "1"
            } else {
                return self.ufp_id == "1"
            }
        } set {
            if UserDeafultData.isWishlistEnable == "1" {
                self.is_in_any_wishlist = newValue ? "1" : "0"
            } else {
                self.ufp_id = newValue ? "1" : "0"
            }
        }
    }
    
    var userToggleFavoriteStatus: ((_ favoriteStatus: Bool)-> ())? = nil
    
    enum CodingKeys: String, CodingKey {
        case isComingsoon = "isComingsoon"
        case reportProduct = "reportProduct"
        case isOutOfMinOrderQty = "isOutOfMinOrderQty"
        case youtubeUrlThumbnail = "youtubeUrlThumbnail"
        case is_in_any_wishlist = "is_in_any_wishlist"
        case uwlp_uwlist_id = "uwlp_uwlist_id"
        case ufp_id = "ufp_id"
        case product_id = "product_id"
        case product_identifier = "product_identifier"
        case product_name = "product_name"
        case product_seller_id = "product_seller_id"
        case product_model = "product_model"
        case product_type = "product_type"
        case prodcat_id = "prodcat_id"
        case prodcat_name = "prodcat_name"
        case product_upc = "product_upc"
        case product_isbn = "product_isbn"
        case product_short_description = "product_short_description"
        case product_description = "product_description"
        case selprod_id = "selprod_id"
        case selprod_user_id = "selprod_user_id"
        case selprod_code = "selprod_code"
        case selprod_condition = "selprod_condition"
        case selprod_price = "selprod_price"
        case special_price_found = "special_price_found"
        case splprice_start_date = "splprice_start_date"
        case splprice_end_date = "splprice_end_date"
        case selprod_title = "selprod_title"
        case selprod_warranty = "selprod_warranty"
        case selprod_return_policy = "selprod_return_policy"
        case selprodComments = "selprodComments"
        case theprice = "theprice"
        case selprod_stock = "selprod_stock"
        case selprod_threshold_stock_level = "selprod_threshold_stock_level"
        case in_stock = "in_stock"
        case brand_id = "brand_id"
        case brand_name = "brand_name"
        case brand_short_description = "brand_short_description"
        case user_name = "user_name"
        case shop_id = "shop_id"
        case shop_name = "shop_name"
        case prod_rating = "prod_rating"
        case totReviews = "totReviews"
        case splprice_display_dis_type = "splprice_display_dis_type"
        case splprice_display_dis_val = "splprice_display_dis_val"
        case splprice_display_list_price = "splprice_display_list_price"
        case product_attrgrp_id = "product_attrgrp_id"
        case product_youtube_video = "product_youtube_video"
        case product_cod_enabled = "product_cod_enabled"
        case selprod_cod_enabled = "selprod_cod_enabled"
        case selprod_available_from = "selprod_available_from"
       // case selectedOptionValues = "selectedOptionValues"
        case moreSellersArr = "moreSellersArr"
        case optionsTitle = "optionsTitle"
        case selprod_return_policies = "selprod_return_policies"
        case selprod_warranty_policies = "selprod_warranty_policies"
        case product_image_url = "product_image_url"
        case productPolicies = "productPolicies"
        case selprod_min_order_qty = "selprod_min_order_qty"
        case productUrl = "productUrl"
        case newProductUrl = "product_detail_url"
        case inclusiveTax = "inclusiveTax"
        case availableInLocation = "availableInLocation"
        case discount = "discount"
        case shop_lat = "shop_lat"
        case shop_lng = "shop_lng"
        case reviews = "reviews"
        case ribbons = "ribbons"
        case badges = "badges"
        case selprod_condition_title = "selprod_condition_title"
        case optionRows = "product_options"
        case product_video_url = "product_video_url"
        case afile_physical_path = "afile_physical_path"
        case shop_logo_url = "shop_logo_url"
    }
    
    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        
        isOutOfMinOrderQty = try values.decodeIfPresent(String.self, forKey: .isOutOfMinOrderQty)
        uwlp_uwlist_id = try values.decodeIfPresent(String.self, forKey: .uwlp_uwlist_id)
        youtubeUrlThumbnail = try values.decodeIfPresent(String.self, forKey: .youtubeUrlThumbnail)
        is_in_any_wishlist = try values.decodeIfPresent(String.self, forKey: .is_in_any_wishlist)
        ufp_id = try values.decodeIfPresent(String.self, forKey: .ufp_id)
        product_id = try values.decodeIfPresent(String.self, forKey: .product_id)
        product_identifier = try values.decodeIfPresent(String.self, forKey: .product_identifier)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        product_seller_id = try values.decodeIfPresent(String.self, forKey: .product_seller_id)
        product_model = try values.decodeIfPresent(String.self, forKey: .product_model)
        product_type = try values.decodeIfPresent(String.self, forKey: .product_type)
        prodcat_id = try values.decodeIfPresent(String.self, forKey: .prodcat_id)
        prodcat_name = try values.decodeIfPresent(String.self, forKey: .prodcat_name)
        product_upc = try values.decodeIfPresent(String.self, forKey: .product_upc)
        product_isbn = try values.decodeIfPresent(String.self, forKey: .product_isbn)
        product_short_description = try values.decodeIfPresent(String.self, forKey: .product_short_description)
        product_description = try values.decodeIfPresent(String.self, forKey: .product_description)
        selprod_id = try values.decode(String.self, forKey: .selprod_id)
        selprod_user_id = try values.decodeIfPresent(String.self, forKey: .selprod_user_id)
        selprod_code = try values.decodeIfPresent(String.self, forKey: .selprod_code)
        selprod_condition = try values.decodeIfPresent(String.self, forKey: .selprod_condition)
        selprod_price = try values.decodeIfPresent(String.self, forKey: .selprod_price)
        special_price_found = try values.decodeIfPresent(String.self, forKey: .special_price_found)
        splprice_start_date = try values.decodeIfPresent(String.self, forKey: .splprice_start_date)
        splprice_end_date = try values.decodeIfPresent(String.self, forKey: .splprice_end_date)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        selprod_warranty = try values.decodeIfPresent(String.self, forKey: .selprod_warranty)
        selprod_return_policy = try values.decodeIfPresent(String.self, forKey: .selprod_return_policy)
        selprodComments = try values.decodeIfPresent(String.self, forKey: .selprodComments)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
        selprod_stock = try values.decodeIfPresent(String.self, forKey: .selprod_stock)
        selprod_threshold_stock_level = try values.decodeIfPresent(String.self, forKey: .selprod_threshold_stock_level)
        in_stock = try values.decodeIfPresent(String.self, forKey: .in_stock)
        brand_id = try values.decodeIfPresent(String.self, forKey: .brand_id)
        brand_name = try values.decodeIfPresent(String.self, forKey: .brand_name)
        brand_short_description = try values.decodeIfPresent(String.self, forKey: .brand_short_description)
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        shop_id = try values.decodeIfPresent(String.self, forKey: .shop_id)
        shop_name = try values.decodeIfPresent(String.self, forKey: .shop_name)
        prod_rating = try values.decodeIfPresent(String.self, forKey: .prod_rating)
        totReviews = try values.decodeIfPresent(String.self, forKey: .totReviews)
        splprice_display_dis_type = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_type)
        splprice_display_dis_val = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_val)
        splprice_display_list_price = try values.decodeIfPresent(String.self, forKey: .splprice_display_list_price)
        product_attrgrp_id = try values.decodeIfPresent(String.self, forKey: .product_attrgrp_id)
        product_youtube_video = try values.decodeIfPresent(String.self, forKey: .product_youtube_video)
        product_cod_enabled = try values.decodeIfPresent(String.self, forKey: .product_cod_enabled)
        selprod_cod_enabled = try values.decodeIfPresent(String.self, forKey: .selprod_cod_enabled)
        selprod_available_from = try values.decodeIfPresent(String.self, forKey: .selprod_available_from)
       // selectedOptionValues = try values.decodeIfPresent(SelectedOptionValues.self, forKey: .selectedOptionValues)
         moreSellersArr = try values.decodeIfPresent([MoreSellersArr].self, forKey: .moreSellersArr)
        selprod_return_policies = try values.decodeIfPresent(Selprod_return_policies.self, forKey: .selprod_return_policies)
        selprod_warranty_policies = try values.decodeIfPresent(Selprod_warranty_policies.self, forKey: .selprod_warranty_policies)
        optionsTitle = try values.decodeIfPresent(String.self, forKey: .optionsTitle)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        productPolicies = try values.decodeIfPresent([ProductPolicies].self, forKey: .productPolicies)
        selprod_min_order_qty = try values.decodeIfPresent(String.self, forKey: .selprod_min_order_qty)
        productUrl = try values.decodeIfPresent(String.self, forKey: .productUrl)
        newProductUrl = try values.decodeIfPresent(String.self, forKey: .newProductUrl)
        inclusiveTax = try values.decodeIfPresent(String.self, forKey: .inclusiveTax)
        availableInLocation = try values.decodeIfPresent(String.self, forKey: .availableInLocation)
        discount = try values.decodeIfPresent(String.self, forKey: .discount)
        reportProduct = try values.decodeIfPresent(String.self, forKey: .reportProduct)
        selprod_condition_title = try values.decodeIfPresent(String.self, forKey: .selprod_condition_title)
        isComingsoon = try values.decodeIfPresent(String.self, forKey: .isComingsoon)
        afile_physical_path = try values.decodeIfPresent(String.self, forKey: .afile_physical_path)
        optionRows = try values.decodeIfPresent([OptionRows].self, forKey: .optionRows)
        if let latitude = try values.decodeIfPresent(String.self, forKey: .shop_lat)?.emptyIsNIL {
            shop_lat = latitude
        }
        if let latitude = try values.decodeIfPresent(String.self, forKey: .shop_lng)?.emptyIsNIL {
            shop_lng = latitude
        }
        reviews = try values.decodeIfPresent(ReviewsList.self, forKey: .reviews)
        ribbons = try values.decodeIfPresent([Ribbons].self, forKey: .ribbons)
        badges = try values.decodeIfPresent([Badges].self, forKey: .badges)
        NotificationCenter.default.addObserver(self, selector: #selector(self.productFavStatusChanges(_:)), name: .YKUserAllProductToFavorite, object: nil)
        product_video_url = try values.decodeIfPresent(String.self, forKey: .product_video_url).flatMap { URL(string: $0) }
        shop_logo_url = try values.decodeIfPresent(String.self, forKey: .shop_logo_url).flatMap { URL(string: $0) }
    }
    
    @objc func productFavStatusChanges(_ notification: Notification) {
        guard let productID = notification.object as? String,
            let isFavorite = notification.userInfo?["isFavorite"] as? Bool else { return }
        guard productID == self.selprod_id else {
            return }
        self.isFavorite = isFavorite
        self.userToggleFavoriteStatus?(isFavorite)
    }
    
    func markUnmarkProductTofavorite() {
        AppFavoriteToggleManager().markProductToWishList(productID: self.selprod_id, isFaorite: !self.isFavorite) { (status) in
            
        }
    }
}


