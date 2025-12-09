//
//  ProductDetailsModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/29/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

struct ProductModel: Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let pageCount : String?
    let cartHasProducts:String?
    let cartSellerId:String?
    var data : [ProductDataModel]?

    enum CodingKeys: String, CodingKey {
        case cartSellerId = "cartSellerId"
        case cartHasProducts = "cartHasProducts"
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case pageCount = "pageCount"
        case data = "data"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        cartSellerId = try values.decodeIfPresent(String.self, forKey: .cartSellerId)
        cartHasProducts = try values.decodeIfPresent(String.self, forKey: .cartHasProducts)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        data = try values.decodeIfPresent([ProductDataModel].self, forKey: .data)
    }

}

struct Content:Codable{
    var productImagesArr:[ProductImagesArr]?
    var optionRows:[OptionRows]?
    var procuctDetail:WishListProductsModel?
    var productSpecification:[ProductSpecficationArrayModel]?
    var volumeDiscount:[VolumeDiscountRows]?
    var description:String?
    var policies:[ProductPolicies]?
    var banners:[Banners]?
    var simillerProduct:[WishListProductsModel]?
    var recommendedProduct:[WishListProductsModel]?
    var buyTogether:[WishListProductsModel]?
    var shop:ShopData?
    var reviewData:ReviewData?
    var previewFilesData:PreviewFilesData?
    //var badges:[Badges]?
}
struct PreviewFilesData : Codable {
    let preview_links : [PreviewLinksData]?
    let preview_attachments : [PreviewAttachmentsData]?
    
    
    enum CodingKeys: String, CodingKey {
        
        case preview_links = "preview_links"
        case preview_attachments = "preview_attachments"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        preview_links = try values.decodeIfPresent([PreviewLinksData].self, forKey: .preview_links)
        preview_attachments = try values.decodeIfPresent([PreviewAttachmentsData].self, forKey: .preview_attachments)
    }
}
struct PreviewLinksData : Codable {
    let pddr_id : String?
    let pddr_record_id : String?
    let pddr_options_code : String?
    let pddr_type : String?
    let pdl_id : String?
    let pdl_record_id : String?
    let pdl_lang_id : String?
    let pdl_download_link : String?
    let pdl_preview_link : String?
    
    enum CodingKeys: String, CodingKey {
        
        case pddr_id = "pddr_id"
        case pddr_record_id = "pddr_record_id"
        case pddr_options_code = "pddr_options_code"
        case pddr_type = "pddr_type"
        case pdl_id = "pdl_id"
        case pdl_record_id = "pdl_record_id"
        case pdl_lang_id = "pdl_lang_id"
        case pdl_download_link = "pdl_download_link"
        case pdl_preview_link = "pdl_preview_link"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        pddr_id = try values.decodeIfPresent(String.self, forKey: .pddr_id)
        pddr_record_id = try values.decodeIfPresent(String.self, forKey: .pddr_record_id)
        pddr_options_code = try values.decodeIfPresent(String.self, forKey: .pddr_options_code)
        pddr_type = try values.decodeIfPresent(String.self, forKey: .pddr_type)
        pdl_id = try values.decodeIfPresent(String.self, forKey: .pdl_id)
        pdl_record_id = try values.decodeIfPresent(String.self, forKey: .pdl_record_id)
        pdl_lang_id = try values.decodeIfPresent(String.self, forKey: .pdl_lang_id)
        pdl_download_link = try values.decodeIfPresent(String.self, forKey: .pdl_download_link)
        pdl_preview_link = try values.decodeIfPresent(String.self, forKey: .pdl_preview_link)
    }
}
struct PreviewAttachmentsData : Codable {
    let prev_afile_id : String?
    let pddr_id : String?
    let pddr_options_code : String?
    let afile_record_id : String?
    let afile_record_subid : String?
    let afile_lang_id : String?
    let preview : String?
    let afile_type : String?
    let afile_id : String?
    let downloadUrl : String?
    
    
    enum CodingKeys: String, CodingKey {
        
        case prev_afile_id = "prev_afile_id"
        case pddr_id = "pddr_id"
        case pddr_options_code = "pddr_options_code"
        case afile_record_id = "afile_record_id"
        case afile_record_subid = "afile_record_subid"
        case afile_lang_id = "afile_lang_id"
        case preview = "preview"
        case afile_type = "afile_type"
        case afile_id = "afile_id"
        case downloadUrl = "downloadUrl"
        
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        prev_afile_id = try values.decodeIfPresent(String.self, forKey: .prev_afile_id)
        pddr_id = try values.decodeIfPresent(String.self, forKey: .pddr_id)
        pddr_options_code = try values.decodeIfPresent(String.self, forKey: .pddr_options_code)
        afile_record_id = try values.decodeIfPresent(String.self, forKey: .afile_record_id)
        afile_record_subid = try values.decodeIfPresent(String.self, forKey: .afile_record_subid)
        afile_lang_id = try values.decodeIfPresent(String.self, forKey: .afile_lang_id)
        preview = try values.decodeIfPresent(String.self, forKey: .preview)
        afile_type = try values.decodeIfPresent(String.self, forKey: .afile_type)
        afile_id = try values.decodeIfPresent(String.self, forKey: .afile_id)
        downloadUrl = try values.decodeIfPresent(String.self, forKey: .downloadUrl)
    }
}
struct ShopData : Codable {
    let shop_id : String?
    let user_name : String?
    let user_regdate : String?
    let shop_user_id : String?
    let shop_ltemplate_id : String?
    let shop_created_on : String?
    let shop_name : String?
    let shop_description : String?
    let shop_country_name : String?
    let shop_state_name : String?
    let shop_city : String?
    let is_favorite : String?
    let shop_owner_name : String?
    let shop_owner_username : String?
    let rating : String?
    let shop_logo : String?
    let shop_banner : String?
    let shopLogo : String?
    let moreSellersArr:[MoreSellersData]?
    let shopTotalReviews: String?
    let shop_rating : String?
    
    enum CodingKeys: String, CodingKey {
        
        case shop_id = "shop_id"
        case user_name = "user_name"
        case user_regdate = "user_regdate"
        case shop_user_id = "shop_user_id"
        case shop_ltemplate_id = "shop_ltemplate_id"
        case shop_created_on = "shop_created_on"
        case shop_name = "shop_name"
        case shop_description = "shop_description"
        case shop_country_name = "shop_country_name"
        case shop_state_name = "shop_state_name"
        case shop_city = "shop_city"
        case is_favorite = "is_favorite"
        case shop_owner_name = "shop_owner_name"
        case shop_owner_username = "shop_owner_username"
        case rating = "rating"
        case shop_logo = "shop_logo"
        case shop_banner = "shop_banner"
        case shopLogo = "shopLogo"
        case moreSellersArr = "moreSellersArr"
        case shopTotalReviews = "shopTotalReviews"
        case shop_rating = "shop_rating"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        shop_id = try values.decodeIfPresent(String.self, forKey: .shop_id)
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        user_regdate = try values.decodeIfPresent(String.self, forKey: .user_regdate)
        shop_user_id = try values.decodeIfPresent(String.self, forKey: .shop_user_id)
        shop_ltemplate_id = try values.decodeIfPresent(String.self, forKey: .shop_ltemplate_id)
        shop_created_on = try values.decodeIfPresent(String.self, forKey: .shop_created_on)
        shop_name = try values.decodeIfPresent(String.self, forKey: .shop_name)
        shop_description = try values.decodeIfPresent(String.self, forKey: .shop_description)
        shop_country_name = try values.decodeIfPresent(String.self, forKey: .shop_country_name)
        shop_state_name = try values.decodeIfPresent(String.self, forKey: .shop_state_name)
        shop_city = try values.decodeIfPresent(String.self, forKey: .shop_city)
        is_favorite = try values.decodeIfPresent(String.self, forKey: .is_favorite)
        shop_owner_name = try values.decodeIfPresent(String.self, forKey: .shop_owner_name)
        shop_owner_username = try values.decodeIfPresent(String.self, forKey: .shop_owner_username)
        rating = try values.decodeIfPresent(String.self, forKey: .rating)
        shop_logo = try values.decodeIfPresent(String.self, forKey: .shop_logo)
        shop_banner = try values.decodeIfPresent(String.self, forKey: .shop_banner)
        shopLogo = try values.decodeIfPresent(String.self, forKey: .shopLogo)
        moreSellersArr = try values.decodeIfPresent([MoreSellersData].self, forKey: .moreSellersArr)
        shopTotalReviews = try values.decodeIfPresent(String.self, forKey: .shopTotalReviews)
        shop_rating = try values.decodeIfPresent(String.self, forKey: .shop_rating)
    }
}
struct MoreSellersData : Codable {
    let shippingProfile:String?
    let availableInLocation:String?
    let selprod_id:String?
    let selprod_user_id:String?
    let selprod_price:String?
    let special_price_found:String?
    let theprice:String?
    let shop_id:String?
    let shop_name:String?
    let shop_user_id:String?
    let product_seller_id:String?
    let product_id:String?
    let shop_country_name:String?
    let shop_state_name:String?
    let shop_city:String?
    let selprod_cod_enabled:String?
    let product_cod_enabled:String?
    let in_stock:String?
    let selprod_min_order_qty:String?
    let selprod_available_from:String?
    let shop_lat:String?
    let shop_lng:String?
    let product_updated_on:String?
    let selprod_title:String?
    let selprod_code:String?
    let shop_rating:String?
    let shopTotalReviews:String?
    let discount:String?
    let badges:[Badges]?
    
    enum CodingKeys: String, CodingKey {
        
        case shippingProfile = "shippingProfile"
        case availableInLocation = "availableInLocation"
        case selprod_id = "selprod_id"
        case selprod_user_id = "selprod_user_id"
        case selprod_price = "selprod_price"
        case special_price_found = "special_price_found"
        case theprice = "theprice"
        case shop_id = "shop_id"
        case shop_name = "shop_name"
        case shop_user_id = "shop_user_id"
        case product_seller_id = "product_seller_id"
        case product_id = "product_id"
        case shop_country_name = "shop_country_name"
        case shop_state_name = "shop_state_name"
        case shop_city = "shop_city"
        case selprod_cod_enabled = "selprod_cod_enabled"
        case product_cod_enabled = "product_cod_enabled"
        case in_stock = "in_stock"
        case selprod_min_order_qty = "selprod_min_order_qty"
        case selprod_available_from = "selprod_available_from"
        case shop_lat = "shop_lat"
        case shop_lng = "shop_lng"
        case product_updated_on = "product_updated_on"
        case selprod_title = "selprod_title"
        case selprod_code = "selprod_code"
        case shop_rating = "shop_rating"
        case shopTotalReviews = "shopTotalReviews"
        case discount = "discount"
        case badges = "badges"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        shippingProfile = try values.decodeIfPresent(String.self, forKey: .shippingProfile)
        badges = try values.decodeIfPresent([Badges].self, forKey: .badges)
        discount = try values.decodeIfPresent(String.self, forKey: .discount)
        shopTotalReviews = try values.decodeIfPresent(String.self, forKey: .shopTotalReviews)
        shop_rating = try values.decodeIfPresent(String.self, forKey: .shop_rating)
        selprod_code = try values.decodeIfPresent(String.self, forKey: .selprod_code)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        product_updated_on = try values.decodeIfPresent(String.self, forKey: .product_updated_on)
        shop_country_name = try values.decodeIfPresent(String.self, forKey: .shop_country_name)
        shop_state_name = try values.decodeIfPresent(String.self, forKey: .shop_state_name)
        shop_city = try values.decodeIfPresent(String.self, forKey: .shop_city)
        shop_lng = try values.decodeIfPresent(String.self, forKey: .shop_lng)
        shop_lat = try values.decodeIfPresent(String.self, forKey: .shop_lat)
        selprod_available_from = try values.decodeIfPresent(String.self, forKey: .selprod_available_from)
        selprod_min_order_qty = try values.decodeIfPresent(String.self, forKey: .selprod_min_order_qty)
        in_stock = try values.decodeIfPresent(String.self, forKey: .in_stock)
        product_cod_enabled = try values.decodeIfPresent(String.self, forKey: .product_cod_enabled)
        selprod_cod_enabled = try values.decodeIfPresent(String.self, forKey: .selprod_cod_enabled)
        product_id = try values.decodeIfPresent(String.self, forKey: .product_id)
        product_seller_id = try values.decodeIfPresent(String.self, forKey: .product_seller_id)
        shop_user_id = try values.decodeIfPresent(String.self, forKey: .shop_user_id)
        shop_name = try values.decodeIfPresent(String.self, forKey: .shop_name)
        shop_id = try values.decodeIfPresent(String.self, forKey: .shop_id)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
        selprod_price = try values.decodeIfPresent(String.self, forKey: .selprod_price)
        special_price_found = try values.decodeIfPresent(String.self, forKey: .special_price_found)
        selprod_user_id = try values.decodeIfPresent(String.self, forKey: .selprod_user_id)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        availableInLocation = try values.decodeIfPresent(String.self, forKey: .availableInLocation)
    }
}


struct ReviewData : Codable {
    var withoutImagesDict : withoutImages?
    let withImagesDict : withImages?
   
    enum CodingKeys: String, CodingKey {
        
        case withoutImagesDict = "withoutImages"
        case withImagesDict = "withImages"
        
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        withoutImagesDict = try values.decodeIfPresent(withoutImages.self, forKey: .withoutImagesDict)
        withImagesDict = try values.decodeIfPresent(withImages.self, forKey: .withImagesDict)
        
    }
}

struct withoutImages : Codable {
    
    let rated_1 : String?
    let rated_3 : String?
    let prod_rating : String?
    let rated_4 : String?
    let rated_5 : String?
    let rated_2 : String?
    let spreview_product_id : String?
    let totReviews : String?
    let totalType : String?
    let spreview_selprod_id : String?
    let totRatings : String?
    var ReviewsListArr :[ReviewsList]?
   
    
    enum CodingKeys: String, CodingKey {
        
        case rated_1 = "rated_1"
        case rated_3 = "rated_3"
        case prod_rating = "prod_rating"
        case rated_4 = "rated_4"
        case rated_5 = "rated_5"
        case rated_2 = "rated_2"
        case spreview_product_id = "spreview_product_id"
        case totReviews = "totReviews"
        case totalType = "totalType"
        case spreview_selprod_id = "spreview_selprod_id"
        case totRatings = "totRatings"
        case ReviewsListArr = "reviewsList"
        
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        rated_1 = try values.decodeIfPresent(String.self, forKey: .rated_1)
        rated_3 = try values.decodeIfPresent(String.self, forKey: .rated_3)
        prod_rating = try values.decodeIfPresent(String.self, forKey: .prod_rating)
        rated_4 = try values.decodeIfPresent(String.self, forKey: .rated_4)
        rated_5 = try values.decodeIfPresent(String.self, forKey: .rated_5)
        rated_2 = try values.decodeIfPresent(String.self, forKey: .rated_2)
        spreview_product_id = try values.decodeIfPresent(String.self, forKey: .spreview_product_id)
        totReviews = try values.decodeIfPresent(String.self, forKey: .totReviews)
        totalType = try values.decodeIfPresent(String.self, forKey: .totalType)
        spreview_selprod_id = try values.decodeIfPresent(String.self, forKey: .spreview_selprod_id)
        totRatings = try values.decodeIfPresent(String.self, forKey: .totRatings)
        ReviewsListArr = try values.decodeIfPresent([ReviewsList].self, forKey: .ReviewsListArr)
        
    }
}


struct withImages : Codable {
    
    let imageReviewsList : [ImageReviewsList]?
  
    enum CodingKeys: String, CodingKey {
        
        case imageReviewsList = "imageReviewsList"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        imageReviewsList = try values.decodeIfPresent([ImageReviewsList].self, forKey: .imageReviewsList)
     
    }
}

struct ImageReviewsList : Codable {
    
    
    let reviewImagesListArr :[ReviewImages]?
   
    
    enum CodingKeys: String, CodingKey {
        
        case reviewImagesListArr = "images"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        reviewImagesListArr = try values.decodeIfPresent([ReviewImages].self, forKey: .reviewImagesListArr)
    }
}




struct ReviewsLists : Codable {
    
    let helpful : String?
    let usersMarked : String?
    let user_updated_on : String?
    let spreview_description : String?
    let spreview_id : String?
    let user_image : String?
    let spreview_title : String?
    let countUsersMarked : String?
    let spreview_posted_on : String?
    let user_name : String?
    let notHelpful : String?
    let spreview_selprod_id : String?
    let spreview_postedby_user_id : String?
    let ratingAspects : [RatingAspects]?
   
    
    enum CodingKeys: String, CodingKey {
        
        case helpful = "helpful"
        case usersMarked = "usersMarked"
        case user_updated_on = "user_updated_on"
        case spreview_description = "spreview_description"
        case spreview_id = "spreview_id"
        case user_image = "user_image"
        case spreview_title = "spreview_title"
        case countUsersMarked = "countUsersMarked"
        case spreview_posted_on = "spreview_posted_on"
        case user_name = "user_name"
        case notHelpful = "notHelpful"
        case spreview_selprod_id = "spreview_selprod_id"
        case spreview_postedby_user_id = "spreview_postedby_user_id"
        case ratingAspects = "ratingAspects"
        
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        helpful = try values.decodeIfPresent(String.self, forKey: .helpful)
        usersMarked = try values.decodeIfPresent(String.self, forKey: .usersMarked)
        user_updated_on = try values.decodeIfPresent(String.self, forKey: .user_updated_on)
        spreview_description = try values.decodeIfPresent(String.self, forKey: .spreview_description)
        spreview_id = try values.decodeIfPresent(String.self, forKey: .spreview_id)
        user_image = try values.decodeIfPresent(String.self, forKey: .user_image)
        spreview_title = try values.decodeIfPresent(String.self, forKey: .spreview_title)
        countUsersMarked = try values.decodeIfPresent(String.self, forKey: .countUsersMarked)
        spreview_posted_on = try values.decodeIfPresent(String.self, forKey: .spreview_posted_on)
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        notHelpful = try values.decodeIfPresent(String.self, forKey: .notHelpful)
        spreview_selprod_id = try values.decodeIfPresent(String.self, forKey: .spreview_selprod_id)
        spreview_postedby_user_id = try values.decodeIfPresent(String.self, forKey: .spreview_postedby_user_id)
        ratingAspects = try values.decodeIfPresent([RatingAspects].self, forKey: .ratingAspects)
        
    }
}




struct ProductDataModel : Codable {
    let type : String?
    let title : String?
    var content:Content?
    let isSizeChartAvailable: String?
    let sizeChartImage: String?
    let customType:ProductDetailsCellType?
    enum CodingKeys: String, CodingKey {
        case type = "type"
        case title = "title"
        case content = "content"
        case isSizeChartAvailable = "isSizeChartAvailable"
        case sizeChartImage = "sizeChartImage"
    }
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        //let singleContainer = try decoder.singleValueContainer()
        type = try values.decodeIfPresent(String.self, forKey: .type)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        isSizeChartAvailable = try values.decodeIfPresent(String.self, forKey: .isSizeChartAvailable)
        sizeChartImage = try values.decodeIfPresent(String.self, forKey: .sizeChartImage)
        switch type {
        case "2":
            let productImages =  try values.decodeIfPresent([ProductImagesArr].self, forKey:.content)
            content = Content(productImagesArr: productImages)
            customType = .productImages
        case "1":
            let productDetail =  try values.decodeIfPresent(WishListProductsModel.self, forKey:.content)
            content = Content(procuctDetail: productDetail)
            customType = .productDetail
        case "3":
            let optionRow = try values.decodeIfPresent([OptionRows].self, forKey:.content)
            content = Content(optionRows: optionRow)
            customType = .productOption
        case "4":
            let productSpecficationArrayModel = try values.decodeIfPresent([ProductSpecficationArrayModel].self, forKey:.content)
            content = Content(productSpecification:productSpecficationArrayModel)
            customType = .productSpecifications
        case "5":
            let volumeDiscountRows = try values.decodeIfPresent([VolumeDiscountRows].self, forKey:.content)
            content = Content(volumeDiscount:volumeDiscountRows)
            customType = .volumeDiscount
        case "15":
            let description = try values.decodeIfPresent(String.self, forKey:.content)
            content = Content(description: description)
            customType = .productdescription
        case "14":
            let productPolicies = try values.decodeIfPresent([ProductPolicies].self, forKey:.content)
            content = Content(policies: productPolicies)
            customType = .productPolicies
        case "10":
            let banners = try values.decodeIfPresent([Banners].self, forKey:.content)
            content = Content(banners: banners)
            customType = .banner
        case "7":
            let simillerProduct =  try values.decodeIfPresent([WishListProductsModel].self, forKey:.content)
            content = Content(simillerProduct: simillerProduct)
            customType = .similarProducts
        case "8":
            let recommendedProduct =  try values.decodeIfPresent([WishListProductsModel].self, forKey:.content)
            content = Content(recommendedProduct: recommendedProduct)
            customType = .recommendedProducts
        case "6":
            let buyTogather =  try values.decodeIfPresent([WishListProductsModel].self, forKey:.content)
            content = Content(buyTogether:buyTogather)
            customType = .buytogether
        case "13":
            let shopData =  try values.decodeIfPresent(ShopData.self, forKey:.content)
            content = Content(shop:shopData)
            customType = .Shop
            
        case "9":
            let reviewData =  try values.decodeIfPresent(ReviewData.self, forKey:.content)
            content = Content(reviewData:reviewData)
            customType = .reviews
            
        case "16":
            let previewFilesData =  try values.decodeIfPresent(PreviewFilesData.self, forKey:.content)
            content = Content(previewFilesData: previewFilesData)
            customType = .previewFiles
            
        default:
            customType = nil
            content = nil
        }
    }

}
struct ProductImagesArr : Codable {
    var afile_id : String?
    var afile_type : String?
    var afile_record_id : String?
    var afile_record_subid : String?
    var afile_lang_id : String?
    var afile_screen : String?
    var afile_physical_path : String?
    var afile_name : String?
    var afile_display_order : String?
    var afile_downloaded_times : String?
    var product_image_url : String?
    var isYouTubeLinkAvliable: Bool = false
    var thumbImage: String?
    var youTubeLink: String?
    init() {
        
    }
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
        case product_image_url = "product_image_url"
    }
    
    init(imageURL: String) {
        self.product_image_url = imageURL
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
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
    }
    
}
struct OptionRows : Codable {
    let option_id : String?
    let option_is_color : String?
    let option_name : String?
    var values : [Values]?
    
    enum CodingKeys: String, CodingKey {
        case option_id = "option_id"
        case option_is_color = "option_is_color"
        case option_name = "option_name"
        case values = "values"
    }
    
    init(from decoder: Decoder) throws {
        let valuesData = try decoder.container(keyedBy: CodingKeys.self)
        option_id = try valuesData.decodeIfPresent(String.self, forKey: .option_id)
        option_is_color = try valuesData.decodeIfPresent(String.self, forKey: .option_is_color)
        option_name = try valuesData.decodeIfPresent(String.self, forKey: .option_name)
        values = try valuesData.decodeIfPresent([Values].self, forKey: .values)
    }
}
struct ProductDetail : Codable {
    let shippingProfile:String?
    let availableInLocation:String?
    let is_in_any_wishlist:String?
    let product_id:String?
    let selprod_sku:String?
    let prduct_identifier:String?
    let product_name:String?
    let product_seller_id:String?
    let product_model:String?
    let product_type:String?
    let prodcat_id:String?
    let prodcat_name:String?
    let product_upc:String?
    let product_isbn:String?
    let product_short_description:String?
    let product_description:String?
    let selprod_id:String?
    let selprod_user_id:String?
    let selprod_code:String?
    let selprod_condition:String?
    let selprod_price:String?
    let special_price_found:String?
    let splprice_start_date:String?
    let splprice_end_date:String?
    let selprod_title:String?
    let selprod_warranty:String?
    let selprod_return_policy:String?
    let selprodComments:String?
    let theprice:String?
    let selprod_stock:String?
    let selprod_threshold_stock_level:String?
    let in_stock:String?
    let brand_id:String?
    let brand_name:String?
    let brand_short_description:String?
    let user_name:String?
    let shop_id:String?
    let shop_name:String?
    let prod_rating:String?
    let totReviews:String?
    let splprice_display_dis_type:String?
    let splprice_display_dis_val:String?
    let splprice_display_list_price:String?
    let product_attrgrp_id:String?
    let product_youtube_video:String?
    let product_cod_enabled:String?
    let selprod_cod_enabled:String?
    let selprod_available_from:String?
    let selprod_min_order_qty:String?
    let product_updated_on:String?
    let product_warranty:String?
    let selprod_return_age:String?
    let selprod_cancellation_age:String?
    let shop_return_age:String?
    let shop_cancellation_age:String?
    let selprod_fulfillment_type:String?
    let shop_fulfillment_type:String?
    let product_fulfillment_type:String?
    let product_attachements_with_inventory:String?
    let selprod_product_id:String?
    let shop_state_name:String?
    let shop_country_name:String?
    let product_warranty_unit:String?
    let youtubeUrlThumbnail:String?
    let ribbons:[Ribbons]?
   
    
    enum CodingKeys: String, CodingKey {
        case shippingProfile = "shippingProfile"
        case availableInLocation = "availableInLocation"
        case is_in_any_wishlist = "is_in_any_wishlist"
        case product_id = "product_id"
        case selprod_sku = "selprod_sku"
        case prduct_identifier = "prduct_identifier"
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
        case selprod_min_order_qty = "selprod_min_order_qty"
        case product_updated_on = "product_updated_on"
        case product_warranty = "product_warranty"
        case selprod_return_age = "selprod_return_age"
        case selprod_cancellation_age = "selprod_cancellation_age"
        case shop_return_age = "shop_return_age"
        case shop_cancellation_age = "shop_cancellation_age"
        case selprod_fulfillment_type = "selprod_fulfillment_type"
        case shop_fulfillment_type = "shop_fulfillment_type"
        case product_fulfillment_type = "product_fulfillment_type"
        case product_attachements_with_inventory = "product_attachements_with_inventory"
        case selprod_product_id = "selprod_product_id"
        case shop_state_name = "shop_state_name"
        case shop_country_name = "shop_country_name"
        case product_warranty_unit = "product_warranty_unit"
        case youtubeUrlThumbnail = "youtubeUrlThumbnail"
        case ribbons = "ribbons"
    }
    
    init(from decoder: Decoder) throws {
        let valuesData = try decoder.container(keyedBy: CodingKeys.self)
        shippingProfile = try valuesData.decodeIfPresent(String.self, forKey: .shippingProfile)
        availableInLocation = try valuesData.decodeIfPresent(String.self, forKey: .availableInLocation)
        is_in_any_wishlist = try valuesData.decodeIfPresent(String.self, forKey: .is_in_any_wishlist)
        product_id = try valuesData.decodeIfPresent(String.self, forKey: .product_id)
        
        selprod_sku = try valuesData.decodeIfPresent(String.self, forKey: .selprod_sku)
        prduct_identifier = try valuesData.decodeIfPresent(String.self, forKey: .prduct_identifier)
        product_name = try valuesData.decodeIfPresent(String.self, forKey: .product_name)
        product_seller_id = try valuesData.decodeIfPresent(String.self, forKey: .product_seller_id)
        product_model = try valuesData.decodeIfPresent(String.self, forKey: .product_model)
        product_type = try valuesData.decodeIfPresent(String.self, forKey: .product_type)
        prodcat_id = try valuesData.decodeIfPresent(String.self, forKey: .prodcat_id)
        prodcat_name = try valuesData.decodeIfPresent(String.self, forKey: .prodcat_name)
        product_upc = try valuesData.decodeIfPresent(String.self, forKey: .product_upc)
        product_isbn = try valuesData.decodeIfPresent(String.self, forKey: .product_isbn)
        product_short_description = try valuesData.decodeIfPresent(String.self, forKey: .product_short_description)
        product_description = try valuesData.decodeIfPresent(String.self, forKey: .product_description)
        selprod_id = try valuesData.decodeIfPresent(String.self, forKey: .selprod_id)
        selprod_user_id = try valuesData.decodeIfPresent(String.self, forKey: .selprod_user_id)
        selprod_code = try valuesData.decodeIfPresent(String.self, forKey: .selprod_code)
        selprod_condition = try valuesData.decodeIfPresent(String.self, forKey: .selprod_condition)
        selprod_price = try valuesData.decodeIfPresent(String.self, forKey: .selprod_price)
        special_price_found = try valuesData.decodeIfPresent(String.self, forKey: .special_price_found)
        splprice_start_date = try valuesData.decodeIfPresent(String.self, forKey: .splprice_start_date)
        splprice_end_date = try valuesData.decodeIfPresent(String.self, forKey: .splprice_end_date)
        selprod_title = try valuesData.decodeIfPresent(String.self, forKey: .selprod_title)
        selprod_warranty = try valuesData.decodeIfPresent(String.self, forKey: .selprod_warranty)
        selprod_return_policy = try valuesData.decodeIfPresent(String.self, forKey: .selprod_return_policy)
        selprodComments = try valuesData.decodeIfPresent(String.self, forKey: .selprodComments)
        theprice = try valuesData.decodeIfPresent(String.self, forKey: .theprice)
        selprod_stock = try valuesData.decodeIfPresent(String.self, forKey: .selprod_stock)
        selprod_threshold_stock_level = try valuesData.decodeIfPresent(String.self, forKey: .selprod_threshold_stock_level)
        in_stock = try valuesData.decodeIfPresent(String.self, forKey: .in_stock)
        brand_id = try valuesData.decodeIfPresent(String.self, forKey: .brand_id)
        brand_name = try valuesData.decodeIfPresent(String.self, forKey: .brand_name)
        brand_short_description = try valuesData.decodeIfPresent(String.self, forKey: .brand_short_description)
        user_name = try valuesData.decodeIfPresent(String.self, forKey: .user_name)
        shop_id = try valuesData.decodeIfPresent(String.self, forKey: .shop_id)
        shop_name = try valuesData.decodeIfPresent(String.self, forKey: .shop_name)
        prod_rating = try valuesData.decodeIfPresent(String.self, forKey: .prod_rating)
        totReviews = try valuesData.decodeIfPresent(String.self, forKey: .totReviews)
        splprice_display_dis_type = try valuesData.decodeIfPresent(String.self, forKey: .splprice_display_dis_type)
        splprice_display_dis_val = try valuesData.decodeIfPresent(String.self, forKey: .splprice_display_dis_val)
        splprice_display_list_price = try valuesData.decodeIfPresent(String.self, forKey: .splprice_display_list_price)
        product_attrgrp_id = try valuesData.decodeIfPresent(String.self, forKey: .product_attrgrp_id)
        product_youtube_video = try valuesData.decodeIfPresent(String.self, forKey: .product_youtube_video)
        product_cod_enabled = try valuesData.decodeIfPresent(String.self, forKey: .product_cod_enabled)
        selprod_cod_enabled = try valuesData.decodeIfPresent(String.self, forKey: .selprod_cod_enabled)
        selprod_available_from = try valuesData.decodeIfPresent(String.self, forKey: .selprod_available_from)
        selprod_min_order_qty = try valuesData.decodeIfPresent(String.self, forKey: .selprod_min_order_qty)
        product_updated_on = try valuesData.decodeIfPresent(String.self, forKey: .product_updated_on)
        product_warranty = try valuesData.decodeIfPresent(String.self, forKey: .product_warranty)
        selprod_return_age = try valuesData.decodeIfPresent(String.self, forKey: .selprod_return_age)
        
        selprod_cancellation_age = try valuesData.decodeIfPresent(String.self, forKey: .selprod_cancellation_age)
        shop_return_age = try valuesData.decodeIfPresent(String.self, forKey: .shop_return_age)
        shop_cancellation_age = try valuesData.decodeIfPresent(String.self, forKey: .shop_cancellation_age)
        selprod_fulfillment_type = try valuesData.decodeIfPresent(String.self, forKey: .selprod_fulfillment_type)
        shop_fulfillment_type = try valuesData.decodeIfPresent(String.self, forKey: .shop_fulfillment_type)
        product_fulfillment_type = try valuesData.decodeIfPresent(String.self, forKey: .product_fulfillment_type)
        product_attachements_with_inventory = try valuesData.decodeIfPresent(String.self, forKey: .product_attachements_with_inventory)
        selprod_product_id = try valuesData.decodeIfPresent(String.self, forKey: .selprod_product_id)
        shop_state_name = try valuesData.decodeIfPresent(String.self, forKey: .shop_state_name)
        shop_country_name = try valuesData.decodeIfPresent(String.self, forKey: .shop_country_name)
        product_warranty_unit = try valuesData.decodeIfPresent(String.self, forKey: .product_warranty_unit)
        youtubeUrlThumbnail = try valuesData.decodeIfPresent(String.self, forKey: .youtubeUrlThumbnail)
        ribbons = try valuesData.decodeIfPresent([Ribbons].self, forKey: .ribbons)
        
        
    }
}


struct SingleProductModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    // let reviews : Reviews?
    let codEnabled : String?
    //  let shippingRates : [ShippingRates]?
    let shippingDetails : ShippingDetails?
    let optionRows : [OptionRows]?
    let productSpecifications : ProductSpecifications?
    let banners : [Banners]?
    let product : SingleproductDetails?
    let shop_rating : String?
    let shop : Shop?
    let shopTotalReviews : String?
    let productImagesArr : [ProductImagesArr]?
    let volumeDiscountRows : [VolumeDiscountRows]?
    let socialShareContent : SocialShareContent?
    let buyTogether : BuyTogether?
    let relatedProducts : RelatedProducts?
    let recommendedProducts : RecommendedProducts?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
       // case reviews = "reviews"
        case codEnabled = "codEnabled"
       // case shippingRates = "shippingRates"
        case shippingDetails = "shippingDetails"
        case optionRows = "optionRows"
        case productSpecifications = "productSpecifications"
        case banners = "banners"
        case product = "product"
        case shop_rating = "shop_rating"
        case shop = "shop"
        case shopTotalReviews = "shopTotalReviews"
        case productImagesArr = "productImagesArr"
        case volumeDiscountRows = "volumeDiscountRows"
        case socialShareContent = "socialShareContent"
        case buyTogether = "buyTogether"
        case relatedProducts = "relatedProducts"
        case recommendedProducts = "recommendedProducts"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        // reviews = try values.decodeIfPresent(Reviews.self, forKey: .reviews)
        codEnabled = try values.decodeIfPresent(String.self, forKey: .codEnabled)
        // shippingRates = try values.decodeIfPresent([ShippingRates].self, forKey: .shippingRates)
        shippingDetails = try values.decodeIfPresent(ShippingDetails.self, forKey: .shippingDetails)
        optionRows = try values.decodeIfPresent([OptionRows].self, forKey: .optionRows)
        productSpecifications = try values.decodeIfPresent(ProductSpecifications.self, forKey: .productSpecifications)
        banners = try values.decodeIfPresent([Banners].self, forKey: .banners)
        product = try values.decodeIfPresent(SingleproductDetails.self, forKey: .product)
        shop_rating = try values.decodeIfPresent(String.self, forKey: .shop_rating)
        shop = try values.decodeIfPresent(Shop.self, forKey: .shop)
        shopTotalReviews = try values.decodeIfPresent(String.self, forKey: .shopTotalReviews)
        productImagesArr = try values.decodeIfPresent([ProductImagesArr].self, forKey: .productImagesArr)
        volumeDiscountRows = try values.decodeIfPresent([VolumeDiscountRows].self, forKey: .volumeDiscountRows)
        socialShareContent = try values.decodeIfPresent(SocialShareContent.self, forKey: .socialShareContent)
        buyTogether = try values.decodeIfPresent(BuyTogether.self, forKey: .buyTogether)
        relatedProducts = try values.decodeIfPresent(RelatedProducts.self, forKey: .relatedProducts)
        recommendedProducts = try values.decodeIfPresent(RecommendedProducts.self, forKey: .recommendedProducts)
    }
    
}

struct BuyTogether : Codable {
    let title : String?
    let data : [WishListProductsModel]?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case data = "data"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        data = try values.decodeIfPresent([WishListProductsModel].self, forKey: .data)
    }
    
}


struct SingleproductDetails : Codable {
    let title : String?
    let data : WishListProductsModel?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case data = "data"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        data = try values.decodeIfPresent(WishListProductsModel.self, forKey: .data)
    }
    
}





struct ProductSpecifications : Codable {
    let title : String?
    let data : [ProductSpecficationArrayModel]?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case data = "data"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        data = try values.decodeIfPresent([ProductSpecficationArrayModel].self, forKey: .data)
    }
    
}

struct ProductSpecficationArrayModel : Codable {
    let prodspec_id : String?
    let prodspec_name : String?
    let prodspec_value : String?
    
    enum CodingKeys: String, CodingKey {
        
        case prodspec_id = "prodspec_id"
        case prodspec_name = "prodspec_name"
        case prodspec_value = "prodspec_value"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        prodspec_id = try values.decodeIfPresent(String.self, forKey: .prodspec_id)
        prodspec_name = try values.decodeIfPresent(String.self, forKey: .prodspec_name)
        prodspec_value = try values.decodeIfPresent(String.self, forKey: .prodspec_value)
    }
    
}


struct RecommendedProducts : Codable {
    let title : String?
    let data : [WishListProductsModel]?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case data = "data"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        data = try values.decodeIfPresent([WishListProductsModel].self, forKey: .data)
    }
    
}

struct RelatedProducts : Codable {
    let title : String?
    let data : [WishListProductsModel]?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case data = "data"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        data = try values.decodeIfPresent([WishListProductsModel].self, forKey: .data)
    }
    
}

//

struct ShippingDetails : Codable {
    let ps_product_id : String?
    let ps_user_id : String?
    let ps_from_country_id : String?
    let ps_free : String?
    
    enum CodingKeys: String, CodingKey {
        
        case ps_product_id = "ps_product_id"
        case ps_user_id = "ps_user_id"
        case ps_from_country_id = "ps_from_country_id"
        case ps_free = "ps_free"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        ps_product_id = try values.decodeIfPresent(String.self, forKey: .ps_product_id)
        ps_user_id = try values.decodeIfPresent(String.self, forKey: .ps_user_id)
        ps_from_country_id = try values.decodeIfPresent(String.self, forKey: .ps_from_country_id)
        ps_free = try values.decodeIfPresent(String.self, forKey: .ps_free)
    }
    
}

struct Selprod_warranty_policies : Codable {
    let ppoint_id : String?
    let ppoint_title : String?
    
    enum CodingKeys: String, CodingKey {
        
        case ppoint_id = "ppoint_id"
        case ppoint_title = "ppoint_title"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        ppoint_id = try values.decodeIfPresent(String.self, forKey: .ppoint_id)
        ppoint_title = try values.decodeIfPresent(String.self, forKey: .ppoint_title)
    }
    
}

struct Selprod_return_policies : Codable {
    let ppoint_id : String?
    let ppoint_title : String?
    
    enum CodingKeys: String, CodingKey {
        
        case ppoint_id = "ppoint_id"
        case ppoint_title = "ppoint_title"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        ppoint_id = try values.decodeIfPresent(String.self, forKey: .ppoint_id)
        ppoint_title = try values.decodeIfPresent(String.self, forKey: .ppoint_title)
    }
    
}

struct SocialShareContent : Codable {
    let type : String?
    let title : String?
    let description : String?
    let image : String?
    let blogLink : String?
    
    enum CodingKeys: String, CodingKey {
        
        case type = "type"
        case title = "title"
        case description = "description"
        case image = "image"
        case blogLink = "blogLink"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        type = try values.decodeIfPresent(String.self, forKey: .type)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        description = try values.decodeIfPresent(String.self, forKey: .description)
        image = try values.decodeIfPresent(String.self, forKey: .image)
        blogLink = try values.decodeIfPresent(String.self, forKey: .blogLink)
    }
    
}

class Values : Codable {
    let product_name : String?
    let selprod_id : String?
    let selprod_user_id : String?
    let selprod_code : String?
    let option_id : String?
    let optionvalue_name : String?
    let theprice : String?
    let optionvalue_id : String?
    let optionvalue_color_code : String?
    let optionUrlValue : String?
    let isAvailable : String?
    var isSelected : String?
    var isOptionSelected : Bool = false
    
    enum CodingKeys: String, CodingKey {
        
        case product_name = "product_name"
        case selprod_id = "selprod_id"
        case selprod_user_id = "selprod_user_id"
        case selprod_code = "selprod_code"
        case option_id = "option_id"
        case optionvalue_name = "optionvalue_name"
        case theprice = "theprice"
        case optionvalue_id = "optionvalue_id"
        case optionvalue_color_code = "optionvalue_color_code"
        case optionUrlValue = "optionUrlValue"
        case isAvailable = "isAvailable"
        case isSelected = "isSelected"
    }
    
    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        selprod_user_id = try values.decodeIfPresent(String.self, forKey: .selprod_user_id)
        selprod_code = try values.decodeIfPresent(String.self, forKey: .selprod_code)
        option_id = try values.decodeIfPresent(String.self, forKey: .option_id)
        optionvalue_name = try values.decodeIfPresent(String.self, forKey: .optionvalue_name)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
        optionvalue_id = try values.decodeIfPresent(String.self, forKey: .optionvalue_id)
        optionvalue_color_code = try values.decodeIfPresent(String.self, forKey: .optionvalue_color_code)
        optionUrlValue = try values.decodeIfPresent(String.self, forKey: .optionUrlValue)
        isAvailable = try values.decodeIfPresent(String.self, forKey: .isAvailable)
        isSelected = try values.decodeIfPresent(String.self, forKey: .isSelected)
    }
    
}


struct VolumeDiscountRows : Codable {
    let voldiscount_min_qty : String?
    let voldiscount_percentage : String?
    let price:String?
    let theprice:String?
    
    enum CodingKeys: String, CodingKey {
        
        case voldiscount_min_qty = "voldiscount_min_qty"
        case voldiscount_percentage = "voldiscount_percentage"
        case price = "price"
        case theprice = "theprice"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        voldiscount_min_qty = try values.decodeIfPresent(String.self, forKey: .voldiscount_min_qty)
        voldiscount_percentage = try values.decodeIfPresent(String.self, forKey: .voldiscount_percentage)
        price = try values.decodeIfPresent(String.self, forKey: .price)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
    }
    
}

struct ProductPolicies : Codable {
    let title : String?
    let icon : String?
    let shippingRatesDetail : ShippingRatesDetail?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case icon = "icon"
        case shippingRatesDetail = "shippingRatesDetail"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        icon = try values.decodeIfPresent(String.self, forKey: .icon)
        shippingRatesDetail = try values.decodeIfPresent(ShippingRatesDetail.self, forKey: .shippingRatesDetail)
    }
}

struct ShippingRatesDetail : Codable {
    let country_name : ShippinGChargesArray?
    let pship_charges : ShippinGChargesArray?
    let pship_additional_charges : ShippinGChargesArray?
    
    enum CodingKeys: String, CodingKey {
        
        case country_name = "country_name"
        case pship_charges = "pship_charges"
        case pship_additional_charges = "pship_additional_charges"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        country_name = try values.decodeIfPresent(ShippinGChargesArray.self, forKey: .country_name)
        pship_charges = try values.decodeIfPresent(ShippinGChargesArray.self, forKey: .pship_charges)
        pship_additional_charges = try values.decodeIfPresent(ShippinGChargesArray.self, forKey: .pship_additional_charges)
    }
}

struct ShippinGChargesArray : Codable {
    let rate : [String]?
    let title : String?
    
    enum CodingKeys: String, CodingKey {
        
        case rate = "rate"
        case title = "title"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        rate = try values.decodeIfPresent([String].self, forKey: .rate)
        title = try values.decodeIfPresent(String.self, forKey: .title)
    }
}


struct MoreSellersArr : Codable {
    let selprod_id : String?
    let selprod_user_id : String?
    let selprod_price : String?
    let special_price_found : String?
    let theprice : String?
    let shop_id : String?
    let shop_name : String?
    let product_seller_id : String?
    let product_id : String?
    let shop_country_name : String?
    let shop_state_name : String?
    let shop_city : String?
    let selprod_cod_enabled : String?
    let product_cod_enabled : String?
    let in_stock : String?
    let selprod_min_order_qty : String?
    let selprod_available_from : String?
    let discount : String?
    
    enum CodingKeys: String, CodingKey {
        
        case selprod_id = "selprod_id"
        case selprod_user_id = "selprod_user_id"
        case selprod_price = "selprod_price"
        case special_price_found = "special_price_found"
        case theprice = "theprice"
        case shop_id = "shop_id"
        case shop_name = "shop_name"
        case product_seller_id = "product_seller_id"
        case product_id = "product_id"
        case shop_country_name = "shop_country_name"
        case shop_state_name = "shop_state_name"
        case shop_city = "shop_city"
        case selprod_cod_enabled = "selprod_cod_enabled"
        case product_cod_enabled = "product_cod_enabled"
        case in_stock = "in_stock"
        case selprod_min_order_qty = "selprod_min_order_qty"
        case selprod_available_from = "selprod_available_from"
        case discount = "discount"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        selprod_user_id = try values.decodeIfPresent(String.self, forKey: .selprod_user_id)
        selprod_price = try values.decodeIfPresent(String.self, forKey: .selprod_price)
        special_price_found = try values.decodeIfPresent(String.self, forKey: .special_price_found)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
        shop_id = try values.decodeIfPresent(String.self, forKey: .shop_id)
        shop_name = try values.decodeIfPresent(String.self, forKey: .shop_name)
        product_seller_id = try values.decodeIfPresent(String.self, forKey: .product_seller_id)
        product_id = try values.decodeIfPresent(String.self, forKey: .product_id)
        shop_country_name = try values.decodeIfPresent(String.self, forKey: .shop_country_name)
        shop_state_name = try values.decodeIfPresent(String.self, forKey: .shop_state_name)
        shop_city = try values.decodeIfPresent(String.self, forKey: .shop_city)
        selprod_cod_enabled = try values.decodeIfPresent(String.self, forKey: .selprod_cod_enabled)
        product_cod_enabled = try values.decodeIfPresent(String.self, forKey: .product_cod_enabled)
        in_stock = try values.decodeIfPresent(String.self, forKey: .in_stock)
        selprod_min_order_qty = try values.decodeIfPresent(String.self, forKey: .selprod_min_order_qty)
        selprod_available_from = try values.decodeIfPresent(String.self, forKey: .selprod_available_from)
        discount = try values.decodeIfPresent(String.self, forKey: .discount)
    }
}
