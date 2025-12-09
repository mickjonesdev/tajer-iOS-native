//
//  CartListingBaseModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


struct CartListingBaseModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let products : CartListingTypeModel?
    var cartSummary : CartSummary?
    let cartSelectedBillingAddress : SeletedPickupAddressModel?
    let cartSelectedShippingAddress : SeletedPickupAddressModel?
    let hasPhysicalProduct : String?
    let isShippingSameAsBilling : String?
    let selectedBillingAddressId : String?
    let selectedShippingAddressId : String?
    let userWalletBalance : String?
    let displayUserWalletBalance : String?
    let rewardPoints : String?
    let canBeUseRP : String?
    let canBeUseRPAmt : String?
    let walletCharged : String?
    let remainingWalletBalance : String?
    let displayRemainingWalletBalance : String?
    var orderNetAmount : String?
    var netPayable: NetPayable?
    var priceDetail : [PriceDetail]?
    let shippingGuidelines: ShippingGuidelines?
    let rates: RatesListDataModel?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case products = "products"
        case cartSummary = "cartSummary"
        case cartSelectedBillingAddress = "cartSelectedBillingAddress"
        case cartSelectedShippingAddress = "cartSelectedShippingAddress"
        case hasPhysicalProduct = "hasPhysicalProduct"
        case isShippingSameAsBilling = "isShippingSameAsBilling"
        case selectedBillingAddressId = "selectedBillingAddressId"
        case selectedShippingAddressId = "selectedShippingAddressId"
        case userWalletBalance = "userWalletBalance"
        case displayUserWalletBalance = "displayUserWalletBalance"
        case rewardPoints = "rewardPoints"
        case canBeUseRP = "canBeUseRP"
        case canBeUseRPAmt = "canBeUseRPAmt"
        case walletCharged = "walletCharged"
        case remainingWalletBalance = "remainingWalletBalance"
        case displayRemainingWalletBalance = "displayRemainingWalletBalance"
        case orderNetAmount = "orderNetAmount"
        case netPayable = "netPayable"
        case priceDetail = "priceDetail"
        case shippingGuidelines = "shippingGuidelines"
        case rates = "rates"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        products = try values.decodeIfPresent(CartListingTypeModel.self, forKey: .products)
        cartSummary = try values.decodeIfPresent(CartSummary.self, forKey: .cartSummary)
        cartSelectedBillingAddress = try values.decodeIfPresent(SeletedPickupAddressModel.self, forKey: .cartSelectedBillingAddress)
        cartSelectedShippingAddress = try values.decodeIfPresent(SeletedPickupAddressModel.self, forKey: .cartSelectedShippingAddress)
        hasPhysicalProduct = try values.decodeIfPresent(String.self, forKey: .hasPhysicalProduct)
        isShippingSameAsBilling = try values.decodeIfPresent(String.self, forKey: .isShippingSameAsBilling)
        selectedBillingAddressId = try values.decodeIfPresent(String.self, forKey: .selectedBillingAddressId)
        selectedShippingAddressId = try values.decodeIfPresent(String.self, forKey: .selectedShippingAddressId)
        userWalletBalance = try values.decodeIfPresent(String.self, forKey: .userWalletBalance)
        displayUserWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayUserWalletBalance)
        rewardPoints = try values.decodeIfPresent(String.self, forKey: .rewardPoints)
        canBeUseRP = try values.decodeIfPresent(String.self, forKey: .canBeUseRP)
        canBeUseRPAmt = try values.decodeIfPresent(String.self, forKey: .canBeUseRPAmt)
        walletCharged = try values.decodeIfPresent(String.self, forKey: .walletCharged)
        remainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .remainingWalletBalance)
        displayRemainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayRemainingWalletBalance)
        orderNetAmount = try values.decodeIfPresent(String.self, forKey: .orderNetAmount)
        priceDetail = try values.decodeIfPresent([PriceDetail].self, forKey: .priceDetail)
        netPayable = try values.decodeIfPresent(NetPayable.self, forKey: .netPayable)
        shippingGuidelines = try values.decodeIfPresent(ShippingGuidelines.self, forKey: .shippingGuidelines)
        rates = try values.decodeIfPresent(RatesListDataModel.self, forKey: .rates)
    }

}


struct CartListingTypeModel : Codable {
    let notAvailable : [CartItemProductModel]?
    let available : [CartItemProductModel]?
    let saveForLater : [CartItemProductModel]?

    enum CodingKeys: String, CodingKey {

        case notAvailable = "notAvailable"
        case available = "available"
        case saveForLater = "saveForLater"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        notAvailable = try values.decodeIfPresent([CartItemProductModel].self, forKey: .notAvailable)
        available = try values.decodeIfPresent([CartItemProductModel].self, forKey: .available)
        saveForLater = try values.decodeIfPresent([CartItemProductModel].self, forKey: .saveForLater)
    }

}



struct SaveForLater : Codable {
    let uwlp_uwlist_id : String?
    let selprod_id : String?
    let selprod_title : String?
    let product_id : String?
    let product_name : String?
    let in_stock : String?
    let theprice : String?
    let options : [Options]?
    let productUrl : String?
    let imageUrl : String?

    enum CodingKeys: String, CodingKey {

        case uwlp_uwlist_id = "uwlp_uwlist_id"
        case selprod_id = "selprod_id"
        case selprod_title = "selprod_title"
        case product_id = "product_id"
        case product_name = "product_name"
        case in_stock = "in_stock"
        case theprice = "theprice"
        case options = "options"
        case productUrl = "productUrl"
        case imageUrl = "imageUrl"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        uwlp_uwlist_id = try values.decodeIfPresent(String.self, forKey: .uwlp_uwlist_id)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        product_id = try values.decodeIfPresent(String.self, forKey: .product_id)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        in_stock = try values.decodeIfPresent(String.self, forKey: .in_stock)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
        options = try values.decodeIfPresent([Options].self, forKey: .options)
        productUrl = try values.decodeIfPresent(String.self, forKey: .productUrl)
        imageUrl = try values.decodeIfPresent(String.self, forKey: .imageUrl)
    }
}
struct CartItemProductModel : Codable {
    let prodcat_name: String?
    let product_id : String?
    let product_type : String?
    let product_length : String?
    let product_width : String?
    let product_height : String?
    let product_ship_free : String?
    let product_dimension_unit : String?
    let product_weight : String?
    let product_weight_unit : String?
    let selprod_id : String?
    let selprod_code : String?
    let selprod_stock : String?
    let selprod_user_id : String?
    let in_stock : String?
    let selprod_min_order_qty : String?
    let special_price_found : String?
    let theprice : String?
    let shop_id : String?
    let shop_free_ship_upto : String?
    let splprice_display_list_price : String?
    let splprice_display_dis_val : String?
    let splprice_display_dis_type : String?
    let selprod_price : String?
    let selprod_cost : String?
    let psbs_user_id : String?
    let product_seller_id : String?
    let product_cod_enabled : String?
    let shop_fulfillment_type : String?
    let selprod_fulfillment_type : String?
    let selprod_cod_enabled : String?
    let shippack_length : String?
    let shippack_width : String?
    let shippack_height : String?
    let shippack_units : String?
    let product_name : String?
    let selprod_title : String?
    let brand_name : String?
    let brand_id : String?
    let shop_name : String?
    var is_in_any_wishlist : String?
    let uwlp_uwlist_id : String?
    let volume_discount : String?
    let volume_discount_percentage : String?
    let volume_discount_total : String?
    let shipping_cost : String?
    let opshipping_rate_id : String?
    let commission_percentage : String?
    let commission : String?
    let tax : String?
    let taxCode : String?
    let total : String?
    let netTotal : String?
    let is_digital_product : String?
    let is_physical_product : String?
    let options : [Options]?
    let isProductShippedBySeller : String?
    let fulfillment_type : String?
  //  let shipping_address : [Shipping_address]?
   // let taxOptions : TaxOptions?
    let key : String?
    let is_batch : String?
    let is_cod_enabled : String?
    let quantity : String?
    let has_physical_product : String?
    let has_digital_product : String?
    let affiliate_commission_percentage : String?
    let affiliate_commission : String?
    let affiliate_user_id : String?
    let seller_address : Seller_address?
    var shipping_address : AddressListingDataModel?
    let productUrl : String?
    let shopUrl : String?
    let imageUrl : String?
    var ufp_id : String?
    let product_image_url: String?
    let prod_rating: String?
    let availableInLocation: String?
    let discount: String?
    let ribbons : [Ribbons]?
    let isOutOfMinOrderQty:String?
    let optionRows:[OptionRows]?
    var isComingsoon:String?
    var product_video_url:URL?
    var shop_logo_url:URL?

    enum CodingKeys: String, CodingKey {
        case isComingsoon = "isComingsoon"
        case isOutOfMinOrderQty = "isOutOfMinOrderQty"
        case prodcat_name = "prodcat_name"
        case product_id = "product_id"
        case product_type = "product_type"
        case product_length = "product_length"
        case product_width = "product_width"
        case product_height = "product_height"
        case product_ship_free = "product_ship_free"
        case product_dimension_unit = "product_dimension_unit"
        case product_weight = "product_weight"
        case product_weight_unit = "product_weight_unit"
        case selprod_id = "selprod_id"
        case selprod_code = "selprod_code"
        case selprod_stock = "selprod_stock"
        case selprod_user_id = "selprod_user_id"
        case in_stock = "in_stock"
        case selprod_min_order_qty = "selprod_min_order_qty"
        case special_price_found = "special_price_found"
        case theprice = "theprice"
        case shop_id = "shop_id"
        case shop_free_ship_upto = "shop_free_ship_upto"
        case splprice_display_list_price = "splprice_display_list_price"
        case splprice_display_dis_val = "splprice_display_dis_val"
        case splprice_display_dis_type = "splprice_display_dis_type"
        case selprod_price = "selprod_price"
        case selprod_cost = "selprod_cost"
        case psbs_user_id = "psbs_user_id"
        case product_seller_id = "product_seller_id"
        case product_cod_enabled = "product_cod_enabled"
        case shop_fulfillment_type = "shop_fulfillment_type"
        case selprod_fulfillment_type = "selprod_fulfillment_type"
        case selprod_cod_enabled = "selprod_cod_enabled"
        case shippack_length = "shippack_length"
        case shippack_width = "shippack_width"
        case shippack_height = "shippack_height"
        case shippack_units = "shippack_units"
        case product_name = "product_name"
        case selprod_title = "selprod_title"
        case brand_name = "brand_name"
        case brand_id = "brand_id"
        case shop_name = "shop_name"
        case is_in_any_wishlist = "is_in_any_wishlist"
        case uwlp_uwlist_id = "uwlp_uwlist_id"
        case volume_discount = "volume_discount"
        case volume_discount_percentage = "volume_discount_percentage"
        case volume_discount_total = "volume_discount_total"
        case shipping_cost = "shipping_cost"
        case opshipping_rate_id = "opshipping_rate_id"
        case commission_percentage = "commission_percentage"
        case commission = "commission"
        case tax = "tax"
        case taxCode = "taxCode"
        case total = "total"
        case netTotal = "netTotal"
        case is_digital_product = "is_digital_product"
        case is_physical_product = "is_physical_product"
        case isProductShippedBySeller = "isProductShippedBySeller"
        case fulfillment_type = "fulfillment_type"
       // case shipping_address = "shipping_address"
        //case taxOptions = "taxOptions"
        case key = "key"
        case is_batch = "is_batch"
        case is_cod_enabled = "is_cod_enabled"
        case quantity = "quantity"
        case has_physical_product = "has_physical_product"
        case has_digital_product = "has_digital_product"
        case affiliate_commission_percentage = "affiliate_commission_percentage"
        case affiliate_commission = "affiliate_commission"
        case affiliate_user_id = "affiliate_user_id"
        case seller_address = "seller_address"
        case productUrl = "product_detail_url"
        case shopUrl = "shopUrl"
        case imageUrl = "imageUrl"
        case product_image_url = "product_image_url"
        case ufp_id = "ufp_id"
        case prod_rating = "prod_rating"
        case availableInLocation = "availableInLocation"
        case discount = "discount"
        case ribbons = "ribbons"
        case optionRows = "product_options"
        case options = "options"
        case shipping_address = "shipping_address"
        case product_video_url = "product_video_url"
        case shop_logo_url = "shop_logo_url"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        isOutOfMinOrderQty = try values.decodeIfPresent(String.self, forKey: .isOutOfMinOrderQty)
        isComingsoon = try values.decodeIfPresent(String.self, forKey: .isComingsoon)
        prodcat_name = try values.decodeIfPresent(String.self, forKey: .prodcat_name)
        product_id = try values.decodeIfPresent(String.self, forKey: .product_id)
        product_type = try values.decodeIfPresent(String.self, forKey: .product_type)
        product_length = try values.decodeIfPresent(String.self, forKey: .product_length)
        product_width = try values.decodeIfPresent(String.self, forKey: .product_width)
        product_height = try values.decodeIfPresent(String.self, forKey: .product_height)
        product_ship_free = try values.decodeIfPresent(String.self, forKey: .product_ship_free)
        product_dimension_unit = try values.decodeIfPresent(String.self, forKey: .product_dimension_unit)
        product_weight = try values.decodeIfPresent(String.self, forKey: .product_weight)
        product_weight_unit = try values.decodeIfPresent(String.self, forKey: .product_weight_unit)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        selprod_code = try values.decodeIfPresent(String.self, forKey: .selprod_code)
        selprod_stock = try values.decodeIfPresent(String.self, forKey: .selprod_stock)
        selprod_user_id = try values.decodeIfPresent(String.self, forKey: .selprod_user_id)
        in_stock = try values.decodeIfPresent(String.self, forKey: .in_stock)
        selprod_min_order_qty = try values.decodeIfPresent(String.self, forKey: .selprod_min_order_qty)
        special_price_found = try values.decodeIfPresent(String.self, forKey: .special_price_found)
        theprice = try values.decodeIfPresent(String.self, forKey: .theprice)
        shop_id = try values.decodeIfPresent(String.self, forKey: .shop_id)
        shop_free_ship_upto = try values.decodeIfPresent(String.self, forKey: .shop_free_ship_upto)
        splprice_display_list_price = try values.decodeIfPresent(String.self, forKey: .splprice_display_list_price)
        splprice_display_dis_val = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_val)
        splprice_display_dis_type = try values.decodeIfPresent(String.self, forKey: .splprice_display_dis_type)
        selprod_price = try values.decodeIfPresent(String.self, forKey: .selprod_price)
        selprod_cost = try values.decodeIfPresent(String.self, forKey: .selprod_cost)
        psbs_user_id = try values.decodeIfPresent(String.self, forKey: .psbs_user_id)
        product_seller_id = try values.decodeIfPresent(String.self, forKey: .product_seller_id)
        product_cod_enabled = try values.decodeIfPresent(String.self, forKey: .product_cod_enabled)
        shop_fulfillment_type = try values.decodeIfPresent(String.self, forKey: .shop_fulfillment_type)
        selprod_fulfillment_type = try values.decodeIfPresent(String.self, forKey: .selprod_fulfillment_type)
        selprod_cod_enabled = try values.decodeIfPresent(String.self, forKey: .selprod_cod_enabled)
        shippack_length = try values.decodeIfPresent(String.self, forKey: .shippack_length)
        shippack_width = try values.decodeIfPresent(String.self, forKey: .shippack_width)
        shippack_height = try values.decodeIfPresent(String.self, forKey: .shippack_height)
        shippack_units = try values.decodeIfPresent(String.self, forKey: .shippack_units)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        brand_name = try values.decodeIfPresent(String.self, forKey: .brand_name)
        brand_id = try values.decodeIfPresent(String.self, forKey: .brand_id)
        shop_name = try values.decodeIfPresent(String.self, forKey: .shop_name)
        is_in_any_wishlist = try values.decodeIfPresent(String.self, forKey: .is_in_any_wishlist)
        uwlp_uwlist_id = try values.decodeIfPresent(String.self, forKey: .uwlp_uwlist_id)
        volume_discount = try values.decodeIfPresent(String.self, forKey: .volume_discount)
        volume_discount_percentage = try values.decodeIfPresent(String.self, forKey: .volume_discount_percentage)
        volume_discount_total = try values.decodeIfPresent(String.self, forKey: .volume_discount_total)
        shipping_cost = try values.decodeIfPresent(String.self, forKey: .shipping_cost)
        opshipping_rate_id = try values.decodeIfPresent(String.self, forKey: .opshipping_rate_id)
        commission_percentage = try values.decodeIfPresent(String.self, forKey: .commission_percentage)
        commission = try values.decodeIfPresent(String.self, forKey: .commission)
        tax = try values.decodeIfPresent(String.self, forKey: .tax)
        taxCode = try values.decodeIfPresent(String.self, forKey: .taxCode)
        total = try values.decodeIfPresent(String.self, forKey: .total)
        netTotal = try values.decodeIfPresent(String.self, forKey: .netTotal)
        is_digital_product = try values.decodeIfPresent(String.self, forKey: .is_digital_product)
        is_physical_product = try values.decodeIfPresent(String.self, forKey: .is_physical_product)
        options = try values.decodeIfPresent([Options].self, forKey: .options)
        isProductShippedBySeller = try values.decodeIfPresent(String.self, forKey: .isProductShippedBySeller)
        fulfillment_type = try values.decodeIfPresent(String.self, forKey: .fulfillment_type)
        //shipping_address = try values.decodeIfPresent([Shipping_address].self, forKey: .shipping_address)
      //  taxOptions = try values.decodeIfPresent(TaxOptions.self, forKey: .taxOptions)
        key = try values.decodeIfPresent(String.self, forKey: .key)
        is_batch = try values.decodeIfPresent(String.self, forKey: .is_batch)
        is_cod_enabled = try values.decodeIfPresent(String.self, forKey: .is_cod_enabled)
        quantity = try values.decodeIfPresent(String.self, forKey: .quantity)
        has_physical_product = try values.decodeIfPresent(String.self, forKey: .has_physical_product)
        has_digital_product = try values.decodeIfPresent(String.self, forKey: .has_digital_product)
        affiliate_commission_percentage = try values.decodeIfPresent(String.self, forKey: .affiliate_commission_percentage)
        affiliate_commission = try values.decodeIfPresent(String.self, forKey: .affiliate_commission)
        affiliate_user_id = try values.decodeIfPresent(String.self, forKey: .affiliate_user_id)
        seller_address = try values.decodeIfPresent(Seller_address.self, forKey: .seller_address)
        productUrl = try values.decodeIfPresent(String.self, forKey: .productUrl)
        shopUrl = try values.decodeIfPresent(String.self, forKey: .shopUrl)
        imageUrl = try values.decodeIfPresent(String.self, forKey: .imageUrl)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        ufp_id = try values.decodeIfPresent(String.self, forKey: .ufp_id)
        prod_rating = try values.decodeIfPresent(String.self, forKey: .prod_rating)
        availableInLocation = try values.decodeIfPresent(String.self, forKey: .availableInLocation)
        discount = try values.decodeIfPresent(String.self, forKey: .discount)
        product_video_url = try values.decodeIfPresent(String.self, forKey: .product_video_url).flatMap { URL(string: $0) }
        shop_logo_url = try values.decodeIfPresent(String.self, forKey: .shop_logo_url).flatMap { URL(string: $0) }
        ribbons = try values.decodeIfPresent([Ribbons].self, forKey: .ribbons)
        optionRows = try values.decodeIfPresent([OptionRows].self, forKey: .optionRows)
//        shipping_address = try values.decodeIfPresent(AddressListingDataModel.self, forKey: .shipping_address)
        
        if let addressContainer = try? values.decodeIfPresent(AddressListingDataModel.self, forKey: .shipping_address) {
            self.shipping_address = addressContainer
        }
        else if let emptyArray = try? values.decodeIfPresent([AddressListingDataModel].self, forKey: .shipping_address), emptyArray.isEmpty {
            self.shipping_address = nil
        }
        else if let containsAddresses = try? values.decodeIfPresent([AddressListingDataModel].self, forKey: .shipping_address), !containsAddresses.isEmpty {
            self.shipping_address = containsAddresses.first
        }
        else {
            self.shipping_address = nil
        }

    }
}
