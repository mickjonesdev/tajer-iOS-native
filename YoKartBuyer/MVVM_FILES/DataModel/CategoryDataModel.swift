import Foundation
import SwiftyJSON

struct CategoryDataModel {
    var data : MainModel
    var categoryItems : [CategoryData]?
}

class CategoryData: Codable, Equatable {
    static func == (lhs: CategoryData, rhs: CategoryData) -> Bool {
        return lhs.prodcat_id == rhs.prodcat_id
    }
    
    let prodcat_code : String?
    let prodcat_active : String?
    let prodcat_content_block : String?
    let prodcat_parent : String?
    let prodrootcat_code : String?
    let prodcat_id : String? // 
    let isLastChildCategory : String?
    let prodcat_name : String?
    var children : [CategoryData]?
    var isExpanded: Bool = false
    var productCounts: String?
    var image: String?
    var icon : String?
    let is_in_any_wishlist : String?
    let ufp_id : String?
    let product_id : String?
    let product_identifier : String?
    let product_name : String?
    let product_seller_id : String?
    let product_model : String?
    let product_type : String?
    let product_upc : String?
    let product_isbn : String?
    let product_short_description : String?
    let product_description : String?
    let selprod_id : String?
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
    let brand_image : String?
    let shop_logo : String?
    let uwlp_uwlist_id: String?
    let availableInLocation: String?
    var isSeletedItem : Bool = false
    var child_depth: Int = 0
    var discount : String?
    var ribbons : [Ribbons]?
    var isOutOfMinOrderQty:String?
    var isSelected = false
    
    enum CodingKeys: String, CodingKey {
        case isOutOfMinOrderQty = "isOutOfMinOrderQty"
        case prodcat_code = "prodcat_code"
        case prodcat_active = "prodcat_active"
        case prodcat_content_block = "prodcat_content_block"
        case prodcat_parent = "prodcat_parent"
        case prodrootcat_code = "prodrootcat_code"
        case prodcat_id = "prodcat_id"
        case isLastChildCategory = "isLastChildCategory"
        case prodcat_name = "prodcat_name"
        case children = "children"
        case productCounts = "productCounts"
        case image  = "image"
        case icon = "icon"
        case is_in_any_wishlist = "is_in_any_wishlist"
        case ufp_id = "ufp_id"
        case product_id = "product_id"
        case product_identifier = "product_identifier"
        case product_name = "product_name"
        case product_seller_id = "product_seller_id"
        case product_model = "product_model"
        case product_type = "product_type"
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
        case brand_image = "brand_image"
        case shop_logo = "shop_logo"
        case uwlp_uwlist_id = "uwlp_uwlist_id"
        case availableInLocation = "availableInLocation"
        case discount = "discount"
        case ribbons = "ribbons"
    }
    
    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        isOutOfMinOrderQty = try values.decodeIfPresent(String.self, forKey: .isOutOfMinOrderQty)
        prodcat_code = try values.decodeIfPresent(String.self, forKey: .prodcat_code)
        prodcat_active = try values.decodeIfPresent(String.self, forKey: .prodcat_active)
        prodcat_content_block = try values.decodeIfPresent(String.self, forKey: .prodcat_content_block)
        prodcat_parent = try values.decodeIfPresent(String.self, forKey: .prodcat_parent)
        prodrootcat_code = try values.decodeIfPresent(String.self, forKey: .prodrootcat_code)
        prodcat_id = try values.decodeIfPresent(String.self, forKey: .prodcat_id)
        isLastChildCategory = try values.decodeIfPresent(String.self, forKey: .isLastChildCategory)
        prodcat_name = try values.decodeIfPresent(String.self, forKey: .prodcat_name)
        children = try values.decodeIfPresent([CategoryData].self, forKey: .children)
        productCounts = try values.decodeIfPresent(String.self, forKey: .productCounts)
        image = try values.decodeIfPresent(String.self, forKey: .image)
        icon = try values.decodeIfPresent(String.self, forKey: .icon)
        is_in_any_wishlist = try values.decodeIfPresent(String.self, forKey: .is_in_any_wishlist)
        ufp_id = try values.decodeIfPresent(String.self, forKey: .ufp_id)
        product_id = try values.decodeIfPresent(String.self, forKey: .product_id)
        product_identifier = try values.decodeIfPresent(String.self, forKey: .product_identifier)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        product_seller_id = try values.decodeIfPresent(String.self, forKey: .product_seller_id)
        product_model = try values.decodeIfPresent(String.self, forKey: .product_model)
        product_type = try values.decodeIfPresent(String.self, forKey: .product_type)
        product_upc = try values.decodeIfPresent(String.self, forKey: .product_upc)
        product_isbn = try values.decodeIfPresent(String.self, forKey: .product_isbn)
        product_short_description = try values.decodeIfPresent(String.self, forKey: .product_short_description)
        product_description = try values.decodeIfPresent(String.self, forKey: .product_description)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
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
        brand_image = try values.decodeIfPresent(String.self, forKey: .brand_image)
        shop_logo = try values.decodeIfPresent(String.self, forKey: .shop_logo)
        uwlp_uwlist_id = try values.decodeIfPresent(String.self, forKey: .uwlp_uwlist_id)
        availableInLocation = try values.decodeIfPresent(String.self, forKey: .availableInLocation)
        isExpanded = false
        discount = try values.decodeIfPresent(String.self, forKey: .discount)
        ribbons = try values.decodeIfPresent([Ribbons].self, forKey: .ribbons)
    }
}

extension PostVM {


}

