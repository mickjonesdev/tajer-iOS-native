//
//  HomeDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/8/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

extension UserVM {
    func parseHomePage(responseDict : ResponseJSON){
       
        //Local Variables
        let data = responseDict["data"].dictionary
        let currency  = data?["currencySymbol"]?.string
        let totalUnreadNotificationCount = data?["totalUnreadNotificationCount"]?.string
        let cartItemsCount = data?["cartItemsCount"]?.string
        let isWishlistEnable = data?["isWishlistEnable"]?.string
        
        var sponsoredProds : SponsoredProductDataModel?
        var sponsoredShop : SponsoredshopModel?
        var slidesArray =  [SliderModel]()
        var pendingReview : [PendingForReviews] = []
        var collections = [CollectionDataModel]()
        var topHomeBanner : HomePageBannerModel?
        var middleBanner : HomePageBannerModel?
        var bottomHomeBanner : HomePageBannerModel?
        
        let homeData = responseDict["data"]
        let sponsProDic = homeData["sponsoredProds"]
        var sponsProduct = [WishListProductsModel]()
        let title = sponsProDic["title"].string ?? ""
        if let prodcutArrayData = try? sponsProDic["data"].rawData() {
            do {
                sponsProduct = try JSONDecoder().decode([WishListProductsModel].self, from: prodcutArrayData)
                sponsoredProds = SponsoredProductDataModel.init(title: title, products: sponsProduct)
            } catch let error {
                print("Error: Parsing Addresses error ", error)
            }
        }
        
        let sponsShops = homeData["sponsoredShops"]
        let newtitle = sponsShops["title"].string ?? ""
        //var shopData : ShopDatModel?
        var shopsModels: [ShopDatModel] = []
         if let shopJSONArray = sponsShops["data"].array {
            do {
                try shopJSONArray.forEach { (shopJSON) in
                    let shopData: Data = try shopJSON["shopData"].rawData()
                    let shop = try JSONDecoder().decode(ShopDatModel.self, from: shopData)
                    shopsModels.append(shop)
                }
            } catch let error {
                print("Error: Parsing shop error ", error)
            }
          sponsoredShop = SponsoredshopModel.init(title: newtitle, shopData: shopsModels, products: [])
        }
        
    
        
        if let slidesArrayData = try? homeData["slides"].rawData() {
            do {
                slidesArray = try JSONDecoder().decode([SliderModel].self, from: slidesArrayData)
            } catch let error {
                print("Error: Parsing sliders error ", error)
                slidesArray = []
            }
        }
     
        if let collectionyData = try? homeData["collections"].rawData() {
            do {
                collections = try JSONDecoder().decode([CollectionDataModel].self, from: collectionyData)
            } catch let error {
                print("Error: Parsing collection error ", error)
               
            }
        }
        
        if let topBannerData = try? homeData["Home_Page_Top_Banner"].rawData() {
            do {
                topHomeBanner = try JSONDecoder().decode(HomePageBannerModel.self, from: topBannerData)
            } catch let error {
                print("Error: topbanner Addresses error ", error)
                
            }
        }
        
        
        if let bottomBannerData = try? homeData["Home_Page_Bottom_Banner"].rawData() {
            do {
                bottomHomeBanner = try JSONDecoder().decode(HomePageBannerModel.self, from: bottomBannerData)
            } catch let error {
                print("Error: bottombanner Addresses error ", error)
            }
          }
        
        if let middleBannerData = try? homeData["Home_Page_Middle_Banner"].rawData() {
            do {
                middleBanner = try JSONDecoder().decode(HomePageBannerModel.self, from: middleBannerData)
            } catch let error {
                print("Error: Middle Banner error ", error)
            }
        }
        
        if let pendingReviewData = try? homeData["pendingForReviews"].rawData() {
            do {
                pendingReview = try JSONDecoder().decode([PendingForReviews].self, from: pendingReviewData)
            } catch let error {
                print("Error: Middle Banner error ", error)
            }
        }
        UserDeafultData.isWishlistEnable = isWishlistEnable
        
      //
        homepageData = HomeDataModel.init(currencySymbol: currency, totalFavouriteItems: "", totalUnreadMessageCount: "", totalUnreadNotificationCount: totalUnreadNotificationCount, cartItemsCount: cartItemsCount, sponsoredProds: sponsoredProds, sponsoredShops: sponsoredShop, slides: slidesArray, pendingForReviews: pendingReview, collections: collections, Home_Page_Bottom_Banner: bottomHomeBanner, Home_page_Top_Banner: topHomeBanner, Home_Page_Middle_Banner: middleBanner)
    
    }
   }



struct HomeDataModel : Decodable {
    var currencySymbol : String?
    var totalFavouriteItems : String?
    var totalUnreadMessageCount : String?
    var totalUnreadNotificationCount : String?
    var cartItemsCount : String?
    var sponsoredProds : SponsoredProductDataModel?
    var sponsoredShops : SponsoredshopModel?
    var slides : [SliderModel]
    var pendingForReviews : [PendingForReviews]?
    var collections : [CollectionDataModel]?
    var Home_Page_Bottom_Banner : HomePageBannerModel?
    var Home_page_Top_Banner : HomePageBannerModel?
    var Home_Page_Middle_Banner : HomePageBannerModel?
  
}

struct SponsoredProductDataModel : Codable{
    var title : String?
    var products : [WishListProductsModel]?
}

struct SponsoredshopModel : Codable {
    var title : String?
    var shopData : [ShopDatModel]?
    var products : [WishListProductsModel]
}

struct ShopDatModel : Codable {
    let promotion_id : String?
    let promotion_identifier : String?
    let promotion_user_id : String?
    let promotion_type : String?
    let promotion_record_id : String?
    let promotion_budget : String?
    let promotion_cpc : String?
    let promotion_duration : String?
    let promotion_start_date : String?
    let promotion_end_date : String?
    let promotion_start_time : String?
    let promotion_end_time : String?
    let promotion_active : String?
    let promotion_added_on : String?
    let promotion_approved : String?
    let promotion_deleted : String?
    let promotionlang_promotion_id : String?
    let promotionlang_lang_id : String?
    let promotion_name : String?
    let user_id : String?
    let user_name : String?
    let user_phone : String?
    let user_dob : String?
    let user_profile_info : String?
    let user_address1 : String?
    let user_address2 : String?
    let user_zip : String?
    let user_country_id : String?
    let user_state_id : String?
    let user_city : String?
    let user_is_buyer : String?
    let user_is_supplier : String?
    let user_is_advertiser : String?
    let user_is_affiliate : String?
    let user_is_shipping_company : String?
    let user_autorenew_subscription : String?
    let user_facebook_id : String?
    let user_googleplus_id : String?
    let user_fb_access_token : String?
    let user_referral_code : String?
    let user_referrer_user_id : String?
    let user_affiliate_referrer_user_id : String?
    let user_preferred_dashboard : String?
    let user_regdate : String?
    let user_company : String?
    let user_products_services : String?
    let user_affiliate_commission : String?
    let user_registered_initially_for : String?
    let user_order_tracking_url : String?
    let user_deleted : String?
    let credential_user_id : String?
    let credential_username : String?
    let credential_email : String?
    let credential_password : String?
    let credential_active : String?
    let credential_verified : String?
    let shop_id : String?
    let shop_user_id : String?
    let shop_ltemplate_id : String?
    let shop_identifier : String?
    let shop_postalcode : String?
    let shop_country_id : String?
    let shop_state_id : String?
    let shop_phone : String?
    let shop_custom_color_status : String?
    let shop_theme_background_color : String?
    let shop_theme_header_color : String?
    let shop_theme_text_color : String?
    let shop_theme_button_text_color : String?
    let shop_active : String?
    let shop_featured : String?
    let shop_cod_min_wallet_balance : String?
    let shop_supplier_display_status : String?
    let shop_created_on : String?
    let shop_updated_on : String?
    let shop_free_ship_upto : String?
    let shoplang_shop_id : String?
    let shoplang_lang_id : String?
    let shop_name : String?
    let shop_contact_person : String?
    let shop_description : String?
    let shop_address_line_1 : String?
    let shop_address_line_2 : String?
    let shop_city : String?
    let shop_payment_policy : String?
    let shop_delivery_policy : String?
    let shop_refund_policy : String?
    let shop_additional_info : String?
    let shop_seller_info : String?
    let country_id : String?
    let country_code : String?
    let country_active : String?
    let country_currency_id : String?
    let country_language_id : String?
    let countrylang_country_id : String?
    let countrylang_lang_id : String?
    let country_name : String?
    let state_id : String?
    let state_code : String?
    let state_country_id : String?
    let state_identifier : String?
    let state_active : String?
    let statelang_state_id : String?
    let statelang_lang_id : String?
    let state_name : String?
    let userBalance : String?
    let utxn_user_id : String?
    let pclick_promotion_id : String?
    let daily_cost : String?
    let weekly_cost : String?
    let monthly_cost : String?
    let total_cost : String?
    let rating : String?
    let shop_logo : String?
    let shop_banner : String?
}

struct SliderModel : Codable {
    let slide_id : String?
    let slide_type : String?
    let slide_url_type : String?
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
    let slide_image_url : String?
    let slide_url_title : String?
}

struct CollectionDataModel : Decodable {
    let collection_id : String
    let collection_name : String?
    let collection_description : String?
    let collection_link_caption : String?
    let collection_link_url : String?
    let collection_type : String?
    let collection_criteria : String?
    let collection_child_records : String?
    let collection_primary_records : String?
    let totProducts : String?
    let totCategories : String?
    let totBrands : String?
    let totShops : String?
    let collection_display_media_only : String?
    let collection_image : String?
    let collection_layout_type : String?
    let products : [WishListProductsModel]?
    var categories : [CategoriesModel]?
    var brands : [BrandsModel]?
    var shops : [ShopDatModel]?
    var blogs : [BlogsModel]?
    
}


struct CategoriesModel : Codable{
    var prodcat_id : String?
    var prodcat_name : String?
    var prodcat_description : String?
    var category_image_url : String?
}

 struct BrandsModel : Codable{
    var brand_id : String
    var brand_name : String?
    var brand_image : String?
    var isSeletedBrand : Bool? = false
}

struct HomePageBannerModel : Codable{
    let blocation_id : String?
    let blocation_blocation_key : String?
    let blocation_identifier : String?
    let blocation_banner_count : String?
    let blocation_promotion_cost : String?
    let blocation_active : String?
    let bldimension_blocation_id : String?
    let bldimension_device_type : String?
    let blocation_banner_width : String?
    let blocation_banner_height : String?
    let banners : [Banners]?
}

struct Banners : Codable {
    let banner_id : String?
    let banner_blocation_id : String?
    let banner_type : String?
    let banner_record_id : String?
    let banner_url : String?
    let banner_url_type : String?
    let banner_target : String?
    let banner_title : String?
    let promotion_id : String?
    let userBalance : String?
    let daily_cost : String?
    let weekly_cost : String?
    let monthly_cost : String?
    let total_cost : String?
    let promotion_budget : String?
    let promotion_duration : String?
    let banner_image_url : String?
    let banner_image: String?
    let banner_url_title : String?
}


struct PendingForReviews : Codable {
    let op_order_id : String?
    let optionsTitle : String?
    let product_image_url : String?
    let op_id : String?
    let op_selprod_id : String?
    let selprod_product_id : String?
    let selprod_title : String?
    let op_unit_price: String?
    let op_selprod_options: String?
    
    
    enum CodingKeys: String, CodingKey {
        
        case op_order_id = "op_order_id"
        case optionsTitle = "optionsTitle"
        case product_image_url = "product_image_url"
        case op_id = "op_id"
        case op_selprod_id = "op_selprod_id"
        case selprod_product_id = "selprod_product_id"
        case selprod_title = "selprod_title"
        case op_unit_price = "op_unit_price"
        case op_selprod_options = "op_selprod_options"
        
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        op_order_id = try values.decodeIfPresent(String.self, forKey: .op_order_id)
        optionsTitle = try values.decodeIfPresent(String.self, forKey: .optionsTitle)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        op_id = try values.decodeIfPresent(String.self, forKey: .op_id)
        op_selprod_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_id)
        selprod_product_id = try values.decodeIfPresent(String.self, forKey: .selprod_product_id)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        op_unit_price = try values.decodeIfPresent(String.self, forKey: .op_unit_price)
        op_selprod_options = try values.decodeIfPresent(String.self, forKey: .op_selprod_options)
    }
    
}

struct BlogsModel : Decodable {
    let post_title : String?
    let post_short_description : String?
    let post_id : String?
    let categoryNames : String?
    let post_updated_on : String?
    let post_image : String?
    let post_author_name : String?
    let post_description : NSMutableAttributedString?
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
        post_description = try values.decodeIfPresent(String.self, forKey: .post_description)?.htmlStringToAttributedString()
        post_identifier = try values.decodeIfPresent(String.self, forKey: .post_identifier)
        post_published_on = try values.decodeIfPresent(String.self, forKey: .post_published_on)
        CategoryNAMES = try values.decodeIfPresent(String.self, forKey: .CategoryNAMES)
    }

}
