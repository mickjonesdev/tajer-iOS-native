//
//  PaymentReviewDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/4/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation


extension PostVM {
    
    //MARK:- Chat List
    func paymentReview(responseDict : ResponseJSON){
        var requestData : ReviewDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(ReviewDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        paymentReviewData = requestData
    }
    
    func rewardsPoint(responseDict : ResponseJSON){
        var requestData : RewardsOffersDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(RewardsOffersDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        rewardsPointData = requestData
    }
    
}


struct RewardsOffersDataModel : Codable {
    let currencySymbol : String?
    let netPayable : NetPayable?
    let userWalletBalance : String?
    let canBeUseRPAmt : String?
    let cartItemsCount : String?
    let totalUnreadNotificationCount : String?
    let priceDetail : [PriceDetail]?
    let canBeUseRP : String?
    let totalUnreadMessageCount : String?
    let remainingWalletBalance : String?
    let totalFavouriteItems : String?
    let orderNetAmount : String?
    let rewardPoints : String?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case netPayable = "netPayable"
        case userWalletBalance = "userWalletBalance"
        case canBeUseRPAmt = "canBeUseRPAmt"
        case cartItemsCount = "cartItemsCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case priceDetail = "priceDetail"
        case canBeUseRP = "canBeUseRP"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case remainingWalletBalance = "remainingWalletBalance"
        case totalFavouriteItems = "totalFavouriteItems"
        case orderNetAmount = "orderNetAmount"
        case rewardPoints = "rewardPoints"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        netPayable = try values.decodeIfPresent(NetPayable.self, forKey: .netPayable)
        userWalletBalance = try values.decodeIfPresent(String.self, forKey: .userWalletBalance)
        canBeUseRPAmt = try values.decodeIfPresent(String.self, forKey: .canBeUseRPAmt)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        priceDetail = try values.decodeIfPresent([PriceDetail].self, forKey: .priceDetail)
        canBeUseRP = try values.decodeIfPresent(String.self, forKey: .canBeUseRP)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        remainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .remainingWalletBalance)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        orderNetAmount = try values.decodeIfPresent(String.self, forKey: .orderNetAmount)
        rewardPoints = try values.decodeIfPresent(String.self, forKey: .rewardPoints)
    }
    
}




struct ReviewDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let cartHasDigitalProduct : String?
    let cartHasPhysicalProduct : String?
    let products : [ReviewProductList]?
  //  let cartSummary : CartSummary?
    let billingAddress : AddressList?
    let shippingAddress : AddressList?
    let priceDetail : [PriceDetail]?
    let netPayable : NetPayable?
   
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case cartHasDigitalProduct = "cartHasDigitalProduct"
        case cartHasPhysicalProduct = "cartHasPhysicalProduct"
        case products = "products"
        //case cartSummary = "cartSummary"
        case billingAddress = "billingAddress"
        case shippingAddress = "shippingAddress"
        case priceDetail = "priceDetail"
        case netPayable = "netPayable"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        cartHasDigitalProduct = try values.decodeIfPresent(String.self, forKey: .cartHasDigitalProduct)
        cartHasPhysicalProduct = try values.decodeIfPresent(String.self, forKey: .cartHasPhysicalProduct)
        products = try values.decodeIfPresent([ReviewProductList].self, forKey: .products)
       // cartSummary = try values.decodeIfPresent(CartSummary.self, forKey: .cartSummary)
        billingAddress = try values.decodeIfPresent(AddressList.self, forKey: .billingAddress)
        shippingAddress = try values.decodeIfPresent(AddressList.self, forKey: .shippingAddress)
        priceDetail = try values.decodeIfPresent([PriceDetail].self, forKey: .priceDetail)
        netPayable = try values.decodeIfPresent(NetPayable.self, forKey: .netPayable)
        
    }
    
}

struct ReviewProductList : Codable {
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
    let selprod_cod_enabled : String?
    let product_name : String?
    let selprod_title : String?
    let brand_name : String?
    let shop_name : String?
    let is_in_any_wishlist : String?
    let ufp_id : String?
    let uwlp_uwlist_id : String?
    let volume_discount : String?
    let volume_discount_percentage : String?
    let volume_discount_total : String?
    let shipping_cost : String?
    let sduration_id : String?
    let commission_percentage : String?
    let commission : String?
    let tax : String?
    let total : String?
    let netTotal : String?
    let is_digital_product : String?
    let is_physical_product : String?
    let options : [Options]?
    let key : String?
    let is_batch : String?
    let is_cod_enabled : String?
    let quantity : String?
    let has_physical_product : String?
    let has_digital_product : String?
    let is_shipping_selected : String?
    let affiliate_commission_percentage : String?
    let affiliate_commission : String?
    let affiliate_user_id : String?
   // let shipping_address : Shipping_address?
    let seller_address : Seller_address?
    let shop_eligible_for_free_shipping : String?
    let totalPrice : String?
    let product_image_url : String?
    let optionsTitle : String?
    let selectedProductShippingMethod : SelectedProductShippingMethod?
    let optionRows:[OptionRows]?

    enum CodingKeys: String, CodingKey {
        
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
        case selprod_cod_enabled = "selprod_cod_enabled"
        case product_name = "product_name"
        case selprod_title = "selprod_title"
        case brand_name = "brand_name"
        case shop_name = "shop_name"
        case is_in_any_wishlist = "is_in_any_wishlist"
        case ufp_id = "ufp_id"
        case uwlp_uwlist_id = "uwlp_uwlist_id"
        case volume_discount = "volume_discount"
        case volume_discount_percentage = "volume_discount_percentage"
        case volume_discount_total = "volume_discount_total"
        case shipping_cost = "shipping_cost"
        case sduration_id = "sduration_id"
        case commission_percentage = "commission_percentage"
        case commission = "commission"
        case tax = "tax"
        case total = "total"
        case netTotal = "netTotal"
        case is_digital_product = "is_digital_product"
        case is_physical_product = "is_physical_product"
        case options = "options"
        case key = "key"
        case is_batch = "is_batch"
        case is_cod_enabled = "is_cod_enabled"
        case quantity = "quantity"
        case has_physical_product = "has_physical_product"
        case has_digital_product = "has_digital_product"
        case is_shipping_selected = "is_shipping_selected"
        case affiliate_commission_percentage = "affiliate_commission_percentage"
        case affiliate_commission = "affiliate_commission"
        case affiliate_user_id = "affiliate_user_id"
       // case shipping_address = "shipping_address"
        case seller_address = "seller_address"
        case shop_eligible_for_free_shipping = "shop_eligible_for_free_shipping"
        case totalPrice = "totalPrice"
        case product_image_url = "product_image_url"
        case optionsTitle      = "optionsTitle"
        case selectedProductShippingMethod = "selectedProductShippingMethod"
        case optionRows = "product_options"

    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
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
        selprod_cod_enabled = try values.decodeIfPresent(String.self, forKey: .selprod_cod_enabled)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        brand_name = try values.decodeIfPresent(String.self, forKey: .brand_name)
        shop_name = try values.decodeIfPresent(String.self, forKey: .shop_name)
        is_in_any_wishlist = try values.decodeIfPresent(String.self, forKey: .is_in_any_wishlist)
        ufp_id = try values.decodeIfPresent(String.self, forKey: .ufp_id)
        uwlp_uwlist_id = try values.decodeIfPresent(String.self, forKey: .uwlp_uwlist_id)
        volume_discount = try values.decodeIfPresent(String.self, forKey: .volume_discount)
        volume_discount_percentage = try values.decodeIfPresent(String.self, forKey: .volume_discount_percentage)
        volume_discount_total = try values.decodeIfPresent(String.self, forKey: .volume_discount_total)
        shipping_cost = try values.decodeIfPresent(String.self, forKey: .shipping_cost)
        sduration_id = try values.decodeIfPresent(String.self, forKey: .sduration_id)
        commission_percentage = try values.decodeIfPresent(String.self, forKey: .commission_percentage)
        commission = try values.decodeIfPresent(String.self, forKey: .commission)
        tax = try values.decodeIfPresent(String.self, forKey: .tax)
        total = try values.decodeIfPresent(String.self, forKey: .total)
        netTotal = try values.decodeIfPresent(String.self, forKey: .netTotal)
        is_digital_product = try values.decodeIfPresent(String.self, forKey: .is_digital_product)
        is_physical_product = try values.decodeIfPresent(String.self, forKey: .is_physical_product)
        options = try values.decodeIfPresent([Options].self, forKey: .options)
        key = try values.decodeIfPresent(String.self, forKey: .key)
        is_batch = try values.decodeIfPresent(String.self, forKey: .is_batch)
        is_cod_enabled = try values.decodeIfPresent(String.self, forKey: .is_cod_enabled)
        quantity = try values.decodeIfPresent(String.self, forKey: .quantity)
        has_physical_product = try values.decodeIfPresent(String.self, forKey: .has_physical_product)
        has_digital_product = try values.decodeIfPresent(String.self, forKey: .has_digital_product)
        is_shipping_selected = try values.decodeIfPresent(String.self, forKey: .is_shipping_selected)
        affiliate_commission_percentage = try values.decodeIfPresent(String.self, forKey: .affiliate_commission_percentage)
        affiliate_commission = try values.decodeIfPresent(String.self, forKey: .affiliate_commission)
        affiliate_user_id = try values.decodeIfPresent(String.self, forKey: .affiliate_user_id)
       // shipping_address = try values.decodeIfPresent(Shipping_address.self, forKey: .shipping_address)
        seller_address = try values.decodeIfPresent(Seller_address.self, forKey: .seller_address)
        shop_eligible_for_free_shipping = try values.decodeIfPresent(String.self, forKey: .shop_eligible_for_free_shipping)
        totalPrice = try values.decodeIfPresent(String.self, forKey: .totalPrice)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        optionsTitle = try values.decodeIfPresent(String.self, forKey: .optionsTitle)
        selectedProductShippingMethod = try values.decodeIfPresent(SelectedProductShippingMethod.self, forKey: .selectedProductShippingMethod)
        optionRows = try values.decodeIfPresent([OptionRows].self, forKey: .optionRows)
    }
    
}

struct SelectedProductShippingMethod : Codable {
    let selprod_id : String?
    let pship_id : String?
    let sduration_id : String?
    let sduration_name : String?
    let sduration_from : String?
    let sduration_to : String?
    let sduration_days_or_weeks : String?
    let mshipapi_id : String?
    let mshipcompany_id : String?
    let mshipcompany_name : String?
    let shipped_by_seller : String?
    let mshipapi_cost : String?
    let mshipapi_label : String?
    
    enum CodingKeys: String, CodingKey {
        
        case selprod_id = "selprod_id"
        case pship_id = "pship_id"
        case sduration_id = "sduration_id"
        case sduration_name = "sduration_name"
        case sduration_from = "sduration_from"
        case sduration_to = "sduration_to"
        case sduration_days_or_weeks = "sduration_days_or_weeks"
        case mshipapi_id = "mshipapi_id"
        case mshipcompany_id = "mshipcompany_id"
        case mshipcompany_name = "mshipcompany_name"
        case shipped_by_seller = "shipped_by_seller"
        case mshipapi_cost = "mshipapi_cost"
        case mshipapi_label = "mshipapi_label"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        pship_id = try values.decodeIfPresent(String.self, forKey: .pship_id)
        sduration_id = try values.decodeIfPresent(String.self, forKey: .sduration_id)
        sduration_name = try values.decodeIfPresent(String.self, forKey: .sduration_name)
        sduration_from = try values.decodeIfPresent(String.self, forKey: .sduration_from)
        sduration_to = try values.decodeIfPresent(String.self, forKey: .sduration_to)
        sduration_days_or_weeks = try values.decodeIfPresent(String.self, forKey: .sduration_days_or_weeks)
        mshipapi_id = try values.decodeIfPresent(String.self, forKey: .mshipapi_id)
        mshipcompany_id = try values.decodeIfPresent(String.self, forKey: .mshipcompany_id)
        mshipcompany_name = try values.decodeIfPresent(String.self, forKey: .mshipcompany_name)
        shipped_by_seller = try values.decodeIfPresent(String.self, forKey: .shipped_by_seller)
        mshipapi_cost = try values.decodeIfPresent(String.self, forKey: .mshipapi_cost)
        mshipapi_label = try values.decodeIfPresent(String.self, forKey: .mshipapi_label)
    }
    
}
