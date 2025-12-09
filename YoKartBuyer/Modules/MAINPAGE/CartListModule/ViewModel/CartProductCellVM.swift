//
//  CartProductCellVM.swift
//  YoKartBuyer
//
//  Created by Mac on 10/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

protocol CartProductCellVMDelegate: AnyObject {
    func updateCartQuanity(_viewModel: CartProductCellVM, didUpdateCartQty qty: String, message: String, response: CartUpdateItemModel?)
    func updateQtyError(_viewModel:CartProductCellVM,didUpdateCartQty qty: String, didGetError error: YKApiError)
}


enum CartListSectionType {
    case nonDeliverable
    case avilable
    case saveforLater
    case cartPrice
    case addPromoCode
    case address
    case showSaveforLaterItems
    case emptyCartView
    case tax
    case shippingGuideLine
    case deliveryType
    case rewardsPoints
    case walletMoney
    case addCardForm
    case saveCardList
    case activePlugins
    case priceDetailsArray
    case loader
    case placeOrderButton
}


class CartDiscountCellViewModel {
    var couponCode: String?
    var couponsModel: CartDiscount?
    
    
    init(discountModel: CartDiscount?) {
        self.couponCode = discountModel?.coupon_code
        self.couponsModel = discountModel
    }
    
}

class CartProductCellVM {
    
    var type: CartListSectionType
    let productImageUrl: URL?
    let productName: NSMutableAttributedString?
    var options: String?
    var key: String?
    var selproductId: String
    var wishListId: String?
    var miniumPurchaseQty: String?
    let currency: String
    let isPhysicalProduct: String?
    let isDigitalProduct: String?
    let sellproductId: String?
    var isSelected:Bool = false
    var cartItemProductModel: CartItemProductModel?
    weak var delegate: CartProductCellVMDelegate?
    
    var sellProductPriceStr: NSMutableAttributedString? {
        return (self.sellProductPrice?.toString ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 15.0)!)
       // return self.sellProductPrice?.toString.toAttributedString()
    }
    var originalPriceStr: NSMutableAttributedString? {
        return (self.originalPrice ?? "").toAttributedString().addStrike()
        
        //return self.originalPrice?.toString.toAttributedString().addStrike()
    }
    var discountStr: NSMutableAttributedString?
    
    var itemQntStr: NSMutableAttributedString? {
        return self.itemQuantity?.toString.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15.0)!)
    }
    
    let shopName: NSMutableAttributedString?
    var itemQuantity: Int?
    let sellProductPrice: String?
    let originalPrice: String?
    let miniumPurchaseOrderQty: Int?
    var isDiscountAvailable: Bool = false
    var productCombinedPrice: NSMutableAttributedString?
    var isInAnyWishlist: String?
    
    init(model: CartItemProductModel,cartType: CartListSectionType, currency: String) {
        self.cartItemProductModel = model
        self.isInAnyWishlist = model.is_in_any_wishlist
        self.currency = currency
        self.type = cartType
        self.key = model.key
        self.miniumPurchaseQty = model.selprod_min_order_qty
        self.selproductId = model.selprod_id ?? ""
        self.productImageUrl = URL(string: model.imageUrl ?? "")
        self.productName = model.selprod_title?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.textBlackColor)
        self.isDigitalProduct = model.is_digital_product
        self.isPhysicalProduct = model.is_physical_product
        self.sellproductId = model.selprod_id
        
        var optionsStr = ""
        
        optionsStr = model.options?.map({($0.option_name ?? "") + ":" + ($0.optionvalue_name ?? "")}).joined(separator: "\n") ?? ""
        self.options = optionsStr
        self.wishListId = model.uwlp_uwlist_id
        //self.options = model.op
        let shopName:NSMutableAttributedString = "\("app_sold_by".localized): ".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.textBlackColor)
        shopName.append(NSAttributedString.init(string: " "))
        shopName.append("\(model.shop_name ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.deepOceanGrey))
        
        self.shopName = shopName
        self.itemQuantity = model.quantity?.toInt
        self.sellProductPrice = model.theprice
        self.originalPrice = model.selprod_price
        
        if let discount = model.discount?.emptyIsNIL {
            self.isDiscountAvailable = true
            self.discountStr = discount.toAttributedString()
        } else {
            self.isDiscountAvailable = false
        }
        
        let space = " ".toAttributedString()
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: model.theprice ?? "")
        productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 13.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice?.append(space)
        if isDiscountAvailable == true {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(model.selprod_price ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textLightColor)
            productCombinedPrice?.append(originalPrice)
            productCombinedPrice?.append(space)
            let discount = (model.discount ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice?.append(discount)
        }
        self.miniumPurchaseOrderQty = model.selprod_min_order_qty?.toInt
    }
    
    func updateQuanity(key: String, quantity: Int) {
        APIHelper.makeAPIRequest(forAPI: .cartQuantityUpdate(key: key, quantity: quantity), responseType: CartUpdateItemModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.updateQtyError(_viewModel: self, didUpdateCartQty: quantity.toString, didGetError: error)

            case .success(let responseData, let responseMessage):
                if let responseModel = responseData {
                    print(responseModel)
                }
                self.delegate?.updateCartQuanity(_viewModel: self, didUpdateCartQty: quantity.toString, message: responseMessage?.localizedDescription ?? "", response: responseData)
            }
        }
    }
}
