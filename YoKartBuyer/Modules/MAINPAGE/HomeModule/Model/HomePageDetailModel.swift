//
//  HomePageDetailModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


struct HomePageDetailModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let isWishlistEnable : String?
    let slides : [HomePageSlidesModel]?
    var collections : [HomePageCollections]?
    let pageCount : String?
    let page : String?
    let pageSize : String?

    enum CodingKeys: String, CodingKey {
        case pageCount = "pageCount"
        case page = "page"
        case pageSize = "pageSize"
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case isWishlistEnable = "isWishlistEnable"
        case slides = "slides"
        case collections = "collections"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageSize = try values.decodeIfPresent(String.self, forKey: .pageSize)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        isWishlistEnable = try values.decodeIfPresent(String.self, forKey: .isWishlistEnable)
        slides = try values.decodeIfPresent([HomePageSlidesModel].self, forKey: .slides)
        collections = try values.decodeIfPresent([HomePageCollections].self, forKey: .collections)
    }
}

enum CollectionType : String,Codable{
    case productLayout1   = "1"
    case productLayout2 = "2"
    case productLayout3 = "3"
    case categoryLayout1 =  "4"
    case categoryLayout2 = "5"
    case shopLayout = "6"
    case HomeSliderNew = "38"
    case brandLayout   = "7"
    case blogLayout = "8"
    case newBaner = "35"
    case silderBaner = "36"
    case sponsoredProductLayout = "9"
    case sponsoredshopLayout =  "10"
    case topBanner = "11" // "21" //  "
    case middleBanner = "12"
    case bottomBanner = "13"
  //  case collection_layout_type = "35"
    case faqLayout = "14"
    case testmonialLayout = "15"
    case pendingReviewlayout = "17"
    case aboutUs = "16"
    case partyDress = "24"
    case newPredicition1 = "18"
    case parentCategory = "26"
    case homeSlider = "25"
    case newCategory = "27"
    case newTopBrand = "28"
    case trendingProduct = "29"
    case newProductLayout = "30"
    case newCategoryLayout = "31"
    case dualSquareBanner = "39"
    case reelCollectionLayout = "40"
}


struct HomePageSlidesModel : Codable {
    let slide_id : String?
    let slide_type : String?
    let slide_record_id : String?
    let slide_url : String?
    let slide_target : String?
    let slide_title : String?
    let promotion_id : String?
    let userBalance : String?
    let daily_cost : String?
    let weekly_cost : String?
    let monthly_cost : String?
    let total_cost : String?
    let promotion_budget : String?
    let promotion_duration : String?
    let slide_img_updated_on : String?
    let slide_image_url : String?
    let slide_url_title : String?
    let slide_url_type : String?

    enum CodingKeys: String, CodingKey {

        case slide_id = "slide_id"
        case slide_type = "slide_type"
        case slide_record_id = "slide_record_id"
        case slide_url = "slide_url"
        case slide_target = "slide_target"
        case slide_title = "slide_title"
        case promotion_id = "promotion_id"
        case userBalance = "userBalance"
        case daily_cost = "daily_cost"
        case weekly_cost = "weekly_cost"
        case monthly_cost = "monthly_cost"
        case total_cost = "total_cost"
        case promotion_budget = "promotion_budget"
        case promotion_duration = "promotion_duration"
        case slide_img_updated_on = "slide_img_updated_on"
        case slide_image_url = "slide_image_url"
        case slide_url_title = "slide_url_title"
        case slide_url_type = "slide_url_type"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        slide_id = try values.decodeIfPresent(String.self, forKey: .slide_id)
        slide_type = try values.decodeIfPresent(String.self, forKey: .slide_type)
        slide_record_id = try values.decodeIfPresent(String.self, forKey: .slide_record_id)
        slide_url = try values.decodeIfPresent(String.self, forKey: .slide_url)
        slide_target = try values.decodeIfPresent(String.self, forKey: .slide_target)
        slide_title = try values.decodeIfPresent(String.self, forKey: .slide_title)
        promotion_id = try values.decodeIfPresent(String.self, forKey: .promotion_id)
        userBalance = try values.decodeIfPresent(String.self, forKey: .userBalance)
        daily_cost = try values.decodeIfPresent(String.self, forKey: .daily_cost)
        weekly_cost = try values.decodeIfPresent(String.self, forKey: .weekly_cost)
        monthly_cost = try values.decodeIfPresent(String.self, forKey: .monthly_cost)
        total_cost = try values.decodeIfPresent(String.self, forKey: .total_cost)
        promotion_budget = try values.decodeIfPresent(String.self, forKey: .promotion_budget)
        promotion_duration = try values.decodeIfPresent(String.self, forKey: .promotion_duration)
        slide_img_updated_on = try values.decodeIfPresent(String.self, forKey: .slide_img_updated_on)
        slide_image_url = try values.decodeIfPresent(String.self, forKey: .slide_image_url)
        slide_url_title = try values.decodeIfPresent(String.self, forKey: .slide_url_title)
        slide_url_type = try values.decodeIfPresent(String.self, forKey: .slide_url_type)
    }
}


struct HomePageCollections : Codable {
    let collection_id : String?
    let collection_name : String?
    let collection_description : String?
    let collection_link_caption : String?
    let collection_link_url : String?
    let collection_url_type: String?
    let collection_url_title: String?
    let collection_layout_type : CollectionType?
    let collection_type : String?
    let collection_criteria : String?
    let collection_child_records : String?
    let collection_primary_records : String?
    let collection_display_media_only : String?
    let collection_for_app : String?
    let collection_for_web : String?
    let collection_display_order : String?
    let collection_image: String?
    
   
    let totShops : String?
    let totProducts : String?
    let totBrands : String?
    let totCategories : String?
    let shops : [HomePageShops]?
    let products : [CartItemProductModel]?
    let brands : [HomePageBrands]?
    let categories: [HomeCategoriesModel]?
    let pendingForReviews: [PendingForReviews]?
    let blogs: [HomeBlogsModel]?
    let testimonials : [Testimonials]?
    let faqs : [HomePageFaqs]?
    let banners:  HomePageBannerModel?
    let slides : [HomePageSlidesModel]?
    
    let listCategories: [HomePageFaqs]?

    enum CodingKeys: String, CodingKey {
        case collection_url_type = "collection_url_type"
         case collection_url_title = "collection_url_title"
        case collection_id = "collection_id"
        case collection_name = "collection_name"
        case collection_description = "collection_description"
        case collection_link_caption = "collection_link_caption"
        case collection_link_url = "collection_link_url"
        case collection_layout_type = "collection_layout_type"
        case collection_type = "collection_type"
        case collection_criteria = "collection_criteria"
        case collection_child_records = "collection_child_records"
        case collection_primary_records = "collection_primary_records"
        case collection_display_media_only = "collection_display_media_only"
        case collection_for_app = "collection_for_app"
        case collection_for_web = "collection_for_web"
        case collection_display_order = "collection_display_order"
        case collection_image = "collection_image"
        
        case totShops = "totShops"
        case shops = "shops"
        case products = "products"
        case totProducts = "totProducts"
        case totBrands = "totBrands"
        case brands = "brands"
        case totCategories = "totCategories"
        
        case pendingForReviews = "pendingForReviews"
        case blogs = "blogs"
        case testimonials = "testimonials"
        case faqs = "faqs"
        case banners = "banners"
        case listCategories = "listCategories"
        
        case categories = "categories"
        case slides = "slides"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        collection_id = try values.decodeIfPresent(String.self, forKey: .collection_id)
        collection_name = try values.decodeIfPresent(String.self, forKey: .collection_name)
        collection_description = try values.decodeIfPresent(String.self, forKey: .collection_description)
        collection_link_caption = try values.decodeIfPresent(String.self, forKey: .collection_link_caption)
        collection_link_url = try values.decodeIfPresent(String.self, forKey: .collection_link_url)
        collection_layout_type = try values.decode(CollectionType.self, forKey: .collection_layout_type)
        collection_type = try values.decodeIfPresent(String.self, forKey: .collection_type)
        collection_criteria = try values.decodeIfPresent(String.self, forKey: .collection_criteria)
        collection_child_records = try values.decodeIfPresent(String.self, forKey: .collection_child_records)
        collection_primary_records = try values.decodeIfPresent(String.self, forKey: .collection_primary_records)
        collection_display_media_only = try values.decodeIfPresent(String.self, forKey: .collection_display_media_only)
        collection_for_app = try values.decodeIfPresent(String.self, forKey: .collection_for_app)
        collection_for_web = try values.decodeIfPresent(String.self, forKey: .collection_for_web)
        collection_display_order = try values.decodeIfPresent(String.self, forKey: .collection_display_order)
        collection_image = try values.decodeIfPresent(String.self, forKey: .collection_image)
   
        collection_url_type = try values.decodeIfPresent(String.self, forKey: .collection_url_type)
        collection_url_title = try values.decodeIfPresent(String.self, forKey: .collection_url_title)
        totShops = try values.decodeIfPresent(String.self, forKey: .totShops)
        shops = try values.decodeIfPresent([HomePageShops].self, forKey: .shops)
        products = try values.decodeIfPresent([CartItemProductModel].self, forKey: .products)
        totProducts = try values.decodeIfPresent(String.self, forKey: .totProducts)
        totBrands = try values.decodeIfPresent(String.self, forKey: .totBrands)
        brands = try values.decodeIfPresent([HomePageBrands].self, forKey: .brands)
        totCategories = try values.decodeIfPresent(String.self, forKey: .totCategories)
       
        pendingForReviews = try values.decodeIfPresent([PendingForReviews].self, forKey: .pendingForReviews)
        blogs = try values.decodeIfPresent([HomeBlogsModel].self, forKey: .blogs)
        testimonials = try values.decodeIfPresent([Testimonials].self, forKey: .testimonials)
        faqs = try values.decodeIfPresent([HomePageFaqs].self, forKey: .faqs)
        banners = try values.decodeIfPresent(HomePageBannerModel.self, forKey: .banners)
        listCategories = try values.decodeIfPresent([HomePageFaqs].self, forKey: .listCategories)
        
        
        categories = try values.decodeIfPresent([HomeCategoriesModel].self, forKey: .categories)
        slides = try values.decodeIfPresent([HomePageSlidesModel].self, forKey: .slides)
        
    }

}

struct HomeCategoriesModel : Codable{
    var prodcat_id : String?
    var prodcat_name : String?
    var prodcat_description : String?
    var category_image_url : String?
    var products : [CartItemProductModel]?
    
    
    enum CodingKeys: String, CodingKey {

        case prodcat_id = "prodcat_id"
        case prodcat_name = "prodcat_name"
        case prodcat_description = "prodcat_description"
        case category_image_url = "category_image_url"
        case products = "products"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        prodcat_id = try values.decodeIfPresent(String.self, forKey: .prodcat_id)
        prodcat_name = try values.decodeIfPresent(String.self, forKey: .prodcat_name)
        prodcat_description = try values.decodeIfPresent(String.self, forKey: .prodcat_description)
        category_image_url = try values.decodeIfPresent(String.self, forKey: .category_image_url)
        products = try values.decodeIfPresent([CartItemProductModel].self, forKey: .products)
    }
}


struct HomePageShops : Codable {
    let ctr_display_order : String?
    let shop_id : String?
    let shop_user_id : String?
    let shop_name : String?
    let country_name : String?
    let state_name : String?
    let rating : String?
    let shop_logo : String?
    let shop_banner : String?

    enum CodingKeys: String, CodingKey {

        case ctr_display_order = "ctr_display_order"
        case shop_id = "shop_id"
        case shop_user_id = "shop_user_id"
        case shop_name = "shop_name"
        case country_name = "country_name"
        case state_name = "state_name"
        case rating = "rating"
        case shop_logo = "shop_logo"
        case shop_banner = "shop_banner"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        ctr_display_order = try values.decodeIfPresent(String.self, forKey: .ctr_display_order)
        shop_id = try values.decodeIfPresent(String.self, forKey: .shop_id)
        shop_user_id = try values.decodeIfPresent(String.self, forKey: .shop_user_id)
        shop_name = try values.decodeIfPresent(String.self, forKey: .shop_name)
        country_name = try values.decodeIfPresent(String.self, forKey: .country_name)
        state_name = try values.decodeIfPresent(String.self, forKey: .state_name)
        rating = try values.decodeIfPresent(String.self, forKey: .rating)
        shop_logo = try values.decodeIfPresent(String.self, forKey: .shop_logo)
        shop_banner = try values.decodeIfPresent(String.self, forKey: .shop_banner)
    }

}

struct Badges : Codable {
    let url : String?
    let badge_name : String?
    enum CodingKeys: String, CodingKey {

        case url = "url"
        case badge_name = "badge_name"
    }
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        url = try values.decodeIfPresent(String.self, forKey: .url)
        badge_name = try values.decodeIfPresent(String.self, forKey: .badge_name)
    }
}


struct Ribbons : Codable {
    let badge_display_inside : String?
    let badgelink_id : String?
    let badge_shape_type : String?
    let blinkcond_badge_id : String?
    let selprod_id : String?
    let badgelink_record_id : String?
    let blinkcond_id : String?
    let badge_name : String?
    let badge_color : String?
    let blinkcond_position : String?

    enum CodingKeys: String, CodingKey {

        case badge_display_inside = "badge_display_inside"
        case badgelink_id = "badgelink_id"
        case badge_shape_type = "badge_shape_type"
        case blinkcond_badge_id = "blinkcond_badge_id"
        case selprod_id = "selprod_id"
        case badgelink_record_id = "badgelink_record_id"
        case blinkcond_id = "blinkcond_id"
        case badge_name = "badge_name"
        case badge_color = "badge_color"
        case blinkcond_position = "blinkcond_position"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        badge_display_inside = try values.decodeIfPresent(String.self, forKey: .badge_display_inside)
        badgelink_id = try values.decodeIfPresent(String.self, forKey: .badgelink_id)
        badge_shape_type = try values.decodeIfPresent(String.self, forKey: .badge_shape_type)
        blinkcond_badge_id = try values.decodeIfPresent(String.self, forKey: .blinkcond_badge_id)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        badgelink_record_id = try values.decodeIfPresent(String.self, forKey: .badgelink_record_id)
        blinkcond_id = try values.decodeIfPresent(String.self, forKey: .blinkcond_id)
        badge_name = try values.decodeIfPresent(String.self, forKey: .badge_name)
        badge_color = try values.decodeIfPresent(String.self, forKey: .badge_color)
        blinkcond_position = try values.decodeIfPresent(String.self, forKey: .blinkcond_position)
    }
}

struct HomePageProducts : Codable {
    let is_in_any_wishlist : String?
    let product_id : String?
    let selprod_id : String?
    let product_name : String?
    let selprod_title : String?
    let product_updated_on : String?
    let special_price_found : String?
    let splprice_display_list_price : String?
    let splprice_display_dis_val : String?
    let splprice_display_dis_type : String?
    let theprice : String?
    let selprod_price : String?
    let selprod_stock : String?
    let selprod_condition : String?
    let prodcat_id : String?
    let prodcat_name : String?
    let selprod_sold_count : String?
    let in_stock : String?
    let prod_rating : String?
    let product_image_url : String?
    let ribbons : [Ribbons]?
    
    enum CodingKeys: String, CodingKey {
        case ribbons = "ribbons"
        case is_in_any_wishlist = "is_in_any_wishlist"
        case product_id = "product_id"
        case selprod_id = "selprod_id"
        case product_name = "product_name"
        case selprod_title = "selprod_title"
        case product_updated_on = "product_updated_on"
        case special_price_found = "special_price_found"
        case splprice_display_list_price = "splprice_display_list_price"
        case splprice_display_dis_val = "splprice_display_dis_val"
        case splprice_display_dis_type = "splprice_display_dis_type"
        case theprice = "theprice"
        case selprod_price = "selprod_price"
        case selprod_stock = "selprod_stock"
        case selprod_condition = "selprod_condition"
        case prodcat_id = "prodcat_id"
        case prodcat_name = "prodcat_name"
        case selprod_sold_count = "selprod_sold_count"
        case in_stock = "in_stock"
        case prod_rating = "prod_rating"
        case product_image_url = "product_image_url"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        is_in_any_wishlist = try values.decodeIfPresent(String.self, forKey: .is_in_any_wishlist)
        product_id = try values.decodeIfPresent(String.self, forKey: .product_id)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        product_updated_on = try values.decodeIfPresent(String.self, forKey: .product_updated_on)
        special_price_found = try values.decodeIfPresent(String.self, forKey: .special_price_found)
        splprice_display_list_price = try values.decodeIfPresent(String.self, forKey: .splprice_display_list_price)
        splprice_display_dis_val = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_val)
        splprice_display_dis_type = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_type)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
        selprod_price = try values.decodeIfPresent(String.self, forKey: .selprod_price)
        selprod_stock = try values.decodeIfPresent(String.self, forKey: .selprod_stock)
        selprod_condition = try values.decodeIfPresent(String.self, forKey: .selprod_condition)
        prodcat_id = try values.decodeIfPresent(String.self, forKey: .prodcat_id)
        prodcat_name = try values.decodeIfPresent(String.self, forKey: .prodcat_name)
        selprod_sold_count = try values.decodeIfPresent(String.self, forKey: .selprod_sold_count)
        in_stock = try values.decodeIfPresent(String.self, forKey: .in_stock)
        prod_rating = try values.decodeIfPresent(String.self, forKey: .prod_rating)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        ribbons = try values.decodeIfPresent([Ribbons].self, forKey: .ribbons)
    }

}


struct HomePageBrands : Codable {
    let brand_id : String?
    let brand_name : String?
    let brand_image : String?

    enum CodingKeys: String, CodingKey {

        case brand_id = "brand_id"
        case brand_name = "brand_name"
        case brand_image = "brand_image"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        brand_id = try values.decodeIfPresent(String.self, forKey: .brand_id)
        brand_name = try values.decodeIfPresent(String.self, forKey: .brand_name)
        brand_image = try values.decodeIfPresent(String.self, forKey: .brand_image)
    }

}


struct HomeBlogsModel : Codable {
    let post_title : String?
    let post_short_description : String?
    let post_id : String?
    let categoryNames : String?
    let post_updated_on : String?
    let post_image : String?
    let post_author_name : String?
    let post_description : String?
    let post_identifier : String?
    let post_published_on : String?
    let CategoryNAMES : String?
   

    enum CodingKeys: String, CodingKey {

        case post_title = "post_title"
        case post_short_description = "post_short_description"
        case post_id = "post_id"
        case categoryNames = "bpcategory_name"
        case post_updated_on = "post_updated_on"
        case post_image = "post_image"
        case post_author_name = "post_author_name"
        case post_description = "post_description"
        case post_identifier = "post_identifier"
        case post_published_on = "post_published_on"
        case CategoryNAMES = "categoryNames"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        post_title = try values.decodeIfPresent(String.self, forKey: .post_title)
        post_short_description = try values.decodeIfPresent(String.self, forKey: .post_short_description)
        post_id = try values.decodeIfPresent(String.self, forKey: .post_id)
        categoryNames = try values.decodeIfPresent(String.self, forKey: .categoryNames)
        post_updated_on = try values.decodeIfPresent(String.self, forKey: .post_updated_on)
        post_image = try values.decodeIfPresent(String.self, forKey: .post_image)
        post_author_name = try values.decodeIfPresent(String.self, forKey: .post_author_name)
        post_description = try values.decodeIfPresent(String.self, forKey: .post_description)
        post_identifier = try values.decodeIfPresent(String.self, forKey: .post_identifier)
        post_published_on = try values.decodeIfPresent(String.self, forKey: .post_published_on)
        CategoryNAMES = try values.decodeIfPresent(String.self, forKey: .CategoryNAMES)
    }

}


struct Testimonials : Codable {
    let testimonial_id : String?
    let testimonial_user_name : String?
    let testimonial_title : String?
    let testimonial_text : String?
    let user_image: String?

    enum CodingKeys: String, CodingKey {

        case testimonial_id = "testimonial_id"
        case testimonial_user_name = "testimonial_user_name"
        case testimonial_title = "testimonial_title"
        case testimonial_text = "testimonial_text"
        case user_image = "user_image"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        testimonial_id = try values.decodeIfPresent(String.self, forKey: .testimonial_id)
        testimonial_user_name = try values.decodeIfPresent(String.self, forKey: .testimonial_user_name)
        testimonial_title = try values.decodeIfPresent(String.self, forKey: .testimonial_title)
        testimonial_text = try values.decodeIfPresent(String.self, forKey: .testimonial_text)
        user_image = try values.decodeIfPresent(String.self, forKey: .user_image)
    }
}

struct HomePageFaqs : Codable {
    let faq_id : String?
    let faqcat_id : String?
    let faq_title : String?
    let faq_content : String?
    let faqcat_name : String?
    var isContentExpand: Bool = false
    let faq_count : String?
   
    enum CodingKeys: String, CodingKey {

        case faq_id = "faq_id"
        case faqcat_id = "faqcat_id"
        case faq_title = "faq_title"
        case faq_content = "faq_content"
        case faqcat_name = "faqcat_name"
        case faq_count = "faq_count"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        faq_id = try values.decodeIfPresent(String.self, forKey: .faq_id)
        faqcat_id = try values.decodeIfPresent(String.self, forKey: .faqcat_id)
        faq_title = try values.decodeIfPresent(String.self, forKey: .faq_title)
        faq_content = try values.decodeIfPresent(String.self, forKey: .faq_content)
        faqcat_name = try values.decodeIfPresent(String.self, forKey: .faqcat_name)
        faq_count = try values.decodeIfPresent(String.self, forKey: .faq_count)
    }
}
