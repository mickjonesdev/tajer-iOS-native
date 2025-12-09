//
//  HomeCellViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

class HomeCellViewModel {
    
    var homeslides: [SliderCellViewModel]?
    var collections: [CollectionsCellViewModel]?
    
    init(homeslides:[SliderCellViewModel]?, collections: [CollectionsCellViewModel]?  ) {
        self.homeslides = homeslides
        self.collections = collections
    }
}

class CollectionsCellViewModel {
    let collectionId: String?
    var collectionName: String?
    let collectionLayoutType: CollectionType
    let collectionType: String?
    let isCollectionMediaType: String?
    let collectionImage: String?
    let currency: String?
    let collection_link_url:String?
    let collection_url_type:String?
    let collection_url_title:String?
    let collections: HomePageCollections?
    var products :[HomeProductCellViewModel]?
    var shop: [HomeShopCellViewModel]?
    var category: [HomeCategoryCellViewModel]?
    var brand: [HomeBrandCellViewModel]?
    var pendingReview: [PendingReviewCellViewModel]?
    var testmonials: [TestimonialsCellViewModel]?
    var faqList: [HomePageFaqsCellViewModel]?
    var blogList: [HomeBlogCellViewModel]?
    var homebanner: [BannerCellViewModel]?
    var homeslides: [SliderCellViewModel]?
  
    
    
    
    init(model: HomePageCollections?, currency: String?) {
        self.collection_link_url = model?.collection_link_url
        self.collection_url_title = model?.collection_url_title
        self.collection_url_type = model?.collection_url_type
        self.currency = currency
        self.collectionId = model?.collection_id
        self.collectionName = model?.collection_name
        self.collectionLayoutType = model?.collection_layout_type ?? CollectionType.productLayout1
        self.collectionType = model?.collection_type
        self.isCollectionMediaType = model?.collection_display_media_only
        self.collectionImage = model?.collection_image
        self.collections = model
        self.products = model?.products?.map({ HomeProductCellViewModel(model: $0, currency: currency ?? "$")})
        self.shop = model?.shops?.map({ HomeShopCellViewModel(model: $0)})
        self.category = model?.categories?.map({ HomeCategoryCellViewModel(model: $0)})
        self.brand = model?.brands?.map({ HomeBrandCellViewModel(model: $0)})
        
        if (model?.pendingForReviews?.count ?? 0) != 0 {
            self.pendingReview = model?.pendingForReviews?.map({ PendingReviewCellViewModel(model: $0, currency: currency ?? "$")})
        }
        
        self.testmonials = model?.testimonials?.map({ TestimonialsCellViewModel(model: $0)})
        self.faqList = model?.faqs?.map({ HomePageFaqsCellViewModel(model: $0) })
        self.blogList = model?.blogs?.map({ HomeBlogCellViewModel(model: $0) })
        
        if (model?.banners?.banners?.count ?? 0) != 0 {
             self.homebanner = model?.banners?.banners?.map( { BannerCellViewModel(model: $0)})
        }
        
        self.homeslides = model?.slides?.map({ SliderCellViewModel(model: $0)})
    }
}

class SliderCellViewModel {
    let slidesModel: HomePageSlidesModel?
    let slideImage: String?
   
    init(model: HomePageSlidesModel?) {
        self.slidesModel = model
        self.slideImage = model?.slide_image_url
    }
}

class HomeProductCellViewModel {
    
    let productModel: CartItemProductModel?
    let orginalPrice: NSMutableAttributedString?
    let sellingPrice: NSMutableAttributedString?
    let productImage: String?
    let sellproductTitle: NSMutableAttributedString?
    var isWishList: String?
    var favouriteId: String?
    let disCo: Double?
    var wishListId: String?
    let currency: String?
    var discount: String = ""
    var isProductAvliable: Bool = true
    var description: NSMutableAttributedString?
    var ratings: Double?
    var isSoldOut: Bool = false
    var isDiscountAvailable: Bool = false
    var productCombinedPrice: NSMutableAttributedString?
    var categoryName: NSMutableAttributedString?
    var isRibbonsAvailable: Bool = false
    var ribbons: [Ribbons]?
    var options: [Options]?
    
    init(model: CartItemProductModel?, currency: String) {
        self.productModel = model
        self.categoryName = model?.brand_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 10.0)!).addForgroundColor(.textLightColor)
        isRibbonsAvailable = (self.productModel?.ribbons?.count ?? 0) > 0 ? true : false
        self.ribbons = productModel?.ribbons
        
        let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(model?.selprod_price ?? "")" )
        self.orginalPrice = "\(currency)\(finalPrice ?? "")".toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!)
        
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: model?.theprice ?? "")
        self.sellingPrice = "\( discountPrice ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 10.0)!)

         self.ratings = model?.prod_rating?.toDouble
        
        self.isWishList = model?.is_in_any_wishlist
        self.productImage = model?.product_image_url
        self.sellproductTitle = model?.selprod_title?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        self.favouriteId = model?.ufp_id
        self.wishListId = model?.uwlp_uwlist_id
        self.disCo = 0.0
        self.currency = currency
        if model?.availableInLocation == "0" {
            self.isProductAvliable = false
        }  else {
            self.isProductAvliable = true
        }
        
        if let discount = model?.discount?.emptyIsNIL {
            self.isDiscountAvailable = true
            self.discount = discount
        } else {
            self.isDiscountAvailable = false
        }
        
        var stockItemsCount = 1
        var selelr_Qty = 0
        if let stockItemsCoun = model?.selprod_stock?.emptyIsNIL {
            stockItemsCount = stockItemsCoun.toInt ?? 0
        }
        
        if let seller_prod_qty = model?.selprod_min_order_qty?.emptyIsNIL {
            selelr_Qty = seller_prod_qty.toInt ?? 0
        }
        
        var isOutOfMinOrderQty = 0
        
        if let isOutOfMinOrderQtyStr = model?.isOutOfMinOrderQty?.emptyIsNIL {
            isOutOfMinOrderQty = isOutOfMinOrderQtyStr.toInt ?? 0
        }
        
        if stockItemsCount == 0 || isOutOfMinOrderQty != 0 {
            self.isSoldOut = true
        }  else {
            self.isSoldOut = false
        }
        
        let space = " ".toAttributedString()
        let discountedPrice = Utils.topViewController()?.getFormattedPrice(cost: model?.theprice ?? "")
        productCombinedPrice = (discountedPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice?.append(space)
        if isDiscountAvailable == true {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(model?.selprod_price ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 10.0)!).addForgroundColor(.textLightColor)
            productCombinedPrice?.append(originalPrice)
            productCombinedPrice?.append(space)
            let discount = (model?.discount ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 10.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice?.append(discount)
        }
        self.options = self.productModel?.options ?? []
    }
    
}

class HomeShopCellViewModel {
   
    let shopNamee: NSMutableAttributedString?
    let shopName: String?
    let shopLogo: URL?
    let shopId: String?
    let shopAddress: NSMutableAttributedString?
    let shopRating: NSMutableAttributedString?
        
    init(model: HomePageShops?) {
        self.shopId = model?.shop_id
        self.shopName = model?.shop_name

        self.shopLogo = URL(string: model?.shop_logo ?? "")
        self.shopNamee = model?.shop_name?.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansExtraBold, size: 15.0)!).addForgroundColor(.textBlackColor)
        var addressTxt: String = ""
        if let state =  model?.state_name?.emptyIsNIL {
            addressTxt += state + ", "
        }
        
        if let country =  model?.country_name?.emptyIsNIL {
            addressTxt += country
        }
        
        self.shopAddress = addressTxt.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 13.0)!).addForgroundColor(.lightTextColor)
        self.shopRating = model?.rating?.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.textBlackColor)
    }
}

class HomeCategoryCellViewModel {
    let categoryId: String?
    let categoryName: String?
    let categoryNamee: NSMutableAttributedString?
    let categoryImage: String?
    var products :  [CartItemProductModel]?
    
    init(model: HomeCategoriesModel?) {
        self.categoryId = model?.prodcat_id
        let name = model?.prodcat_name?.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansExtraBold, size: 13.0)!).addForgroundColor(.textBlackColor)
       
//        if let image = UIImage.init(named: "forward") {
//            name?.append(NSMutableAttributedString.init(string:"  "))
//            name?.addImageAttachment(image: image.setColor(with: .appThemeNavigationColor), font: UIFont.appFont(DefaultFont.NunitoSansExtraBold, size: 6.0)!, textColor: .appThemeNavigationColor)
//        }
        self.categoryNamee = name
        self.categoryName = model?.prodcat_name
        self.categoryImage = model?.category_image_url
        
        self.products = model?.products
       
    }
}

class HomeBrandCellViewModel {
    let brandId: String?
    let brandName: String?
    let brandImage: String?
    
    init(model: HomePageBrands?) {
        self.brandImage = model?.brand_image
        self.brandId = model?.brand_id
        self.brandName = model?.brand_name
    }
    
}


class HomeBlogCellViewModel {
    let blogImage: String?
    let blogTitleStr: String?
    let blogShortDesc: NSMutableAttributedString?
    let blogId: String?
    let blogUserName: NSMutableAttributedString?
    let updatedDate: NSMutableAttributedString?
    let blogTitle: NSMutableAttributedString?

    
    init(model: HomeBlogsModel?) {
        self.blogId = model?.post_id
        self.blogTitleStr = model?.post_title
        self.blogTitle = (model?.post_title ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansExtraBold, size: 18.0)!).addForgroundColor(UIColor.textBlackColor)
        self.blogShortDesc = model?.post_description?.htmlStringToAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!)
        self.blogImage = model?.post_image
        
        self.blogUserName = (model?.post_author_name ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.darkGray)
        self.updatedDate = model?.post_updated_on?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.darkGray)
    }
}


class PendingReviewCellViewModel {
    let sellingPrice: String?
    let productImage: String?
    let orderID: String?
    let sellproductTitle: String?
    let options: String?
    let orderProductId: String?
    let currency: String?
    
    init(model: PendingForReviews?, currency: String) {
        self.sellingPrice = model?.op_unit_price
        self.orderID = model?.op_order_id
        self.sellproductTitle = model?.selprod_title
        self.productImage = model?.product_image_url
        self.options = model?.op_selprod_options
        self.orderProductId = model?.op_id
        self.currency = currency
    }
    
}



class TestimonialsCellViewModel {
    
    let userName: NSMutableAttributedString?
    let userImage: String?
    let title: String?
    let reviewTxt: NSMutableAttributedString?
    let ratings: String?
    
    init(model: Testimonials?) {
        self.userName = model?.testimonial_user_name?.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.textBlackColor)
        self.userImage = model?.user_image
        self.title = model?.testimonial_title
        self.reviewTxt = model?.testimonial_text?.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        self.ratings = model?.testimonial_text
    }
}


class HomePageFaqsCellViewModel {
    
    let faqModel: HomePageFaqs?
    let faqCategory: NSMutableAttributedString?
    let faqTitle: String?
    let faqDesc: NSMutableAttributedString?
    var isDescExpand: Bool
    
    init(model: HomePageFaqs?) {
        self.faqModel = model
        self.faqCategory = model?.faqcat_name?.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansExtraBold, size: 15.0)!).addForgroundColor(.textBlackColor)
        self.faqTitle = model?.faq_title
        self.faqDesc =  (model?.faq_count ?? "0" + " " + "app_questions".localized).toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 13.0)!).addForgroundColor(.lightTextColor)
        self.isDescExpand = model?.isContentExpand ?? false
    }
}


class BannerCellViewModel  {
    
    let bannerId: String?
    let bannerType: String?
    let bannerTitle: String?
    let bannerUrl: String?
    let bannerImage: String?
    let banner: Banners?
    
    init(model: Banners?) {
        self.banner = model
        self.bannerId = model?.banner_id
        self.bannerUrl = model?.banner_url
        self.bannerTitle = model?.banner_title
        self.bannerType = model?.banner_type
        self.bannerImage = model?.banner_image
    }
    
}
