//
//  ProductCellViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 8/18/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit
class ProductCellViewModel {
    
    //MARK:- Variables
    var product: WishListProductsModel?
    let orginalPrice: String?
    let sellingPrice: String?
    let productImage: String?
    let sellproductTitle: String?
    var isWishList: String?
    var favouriteId: String?
    var discount: String? = ""
  //  let discountDouble: Double?
    let disCo: Double?
    var wishListId: String?
    let currency: String?
    var isProductAvliable: Bool = true
    var isSoldOut: Bool = false
    var availableInLocation: String
    var isDiscountAvailable: Bool = false
    var productCombinedPrice: NSMutableAttributedString?
    var ribbons: [Ribbons]?
    var isRibbonAvailable: Bool = false
    var prodcat_name: String?
    
    var sellingPriceAmt: NSMutableAttributedString {
        return (self.sellingPrice ?? "").toAttributedString()
    }
    
    var originalPriceAmt: NSMutableAttributedString {
        return (self.orginalPrice ?? "").toAttributedString().addStrike()
    }
    
    var originalPriceDouble : Double {
        return orginalPrice?.toDouble ?? 0.0
    }
    var sellingPriceDouble: Double {
        return sellingPrice?.toDouble ?? 0.0
    }
    
    
    
    //MARK:- Initializer
    
    init(product: WishListProductsModel?, currency: String?) {
        self.product = product
        if let ribbons = product?.ribbons, ribbons.count > 0 {
            isRibbonAvailable = true
            self.ribbons = ribbons
        }
        self.currency = currency
        self.orginalPrice = product?.selprod_price
        self.sellingPrice = product?.theprice
        self.isWishList = product?.is_in_any_wishlist
        self.productImage = product?.product_image_url
        self.sellproductTitle = product?.selprod_title
        self.favouriteId = product?.ufp_id
        self.wishListId = product?.uwlp_uwlist_id
        self.disCo = 0.0
        self.prodcat_name = product?.brand_name
        self.availableInLocation = product?.availableInLocation ?? ""
        if product?.availableInLocation == "0" {
            self.isProductAvliable = false
        } else {
            self.isProductAvliable = true
        }
        
        if let discount = product?.discount?.emptyIsNIL {
            self.isDiscountAvailable = true
            self.discount = discount
        } else {
            self.isDiscountAvailable = false
        }
        
        var stockItemsCount = 1
        var selelr_Qty = 0
        if let stockItemsCoun = product?.selprod_stock?.emptyIsNIL {
            stockItemsCount = stockItemsCoun.toInt ?? 0
        }
        
        if let seller_prod_qty = product?.selprod_min_order_qty?.emptyIsNIL {
            selelr_Qty = seller_prod_qty.toInt ?? 0
        }
        var isOutOfMinOrderQty = 0
        
        if let isOutOfMinOrderQtyStr = product?.isOutOfMinOrderQty?.emptyIsNIL {
            isOutOfMinOrderQty = isOutOfMinOrderQtyStr.toInt ?? 0
        }
        if stockItemsCount == 0 || isOutOfMinOrderQty != 0 {
            self.isSoldOut = true
        }  else {
            self.isSoldOut = false
        }
        
        let space = " ".toAttributedString()
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: product?.theprice ?? "")
        productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice?.append(space)
        if isDiscountAvailable == true {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(product?.selprod_price ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice?.append(originalPrice)
            productCombinedPrice?.append(space)
            let discount = (product?.discount ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice?.append(discount)
        }
        
    }
}
