//
//  ShippingModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/12/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation


//MARK:- Shipping Summery Parsing
extension PostVM {
    func parseSummeryData(responseDict : ResponseJSON){
        var summeryResponseData : ShippingSummeryDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                summeryResponseData = try JSONDecoder().decode(ShippingSummeryDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        shippingResopnse = summeryResponseData
    }
}

struct ShippingSummeryDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    var products : [ShippingProduct]?
    let cartSummary : CartShippingSummary?
    //let shippingAddressDetail : ShippingAddressDetail?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case products = "products"
        case cartSummary = "cartSummary"
       // case shippingAddressDetail = "shippingAddressDetail"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        products = try values.decodeIfPresent([ShippingProduct].self, forKey: .products)
        cartSummary = try values.decodeIfPresent(CartShippingSummary.self, forKey: .cartSummary)
       // shippingAddressDetail = try values.decodeIfPresent(ShippingAddressDetail.self, forKey: .shippingAddressDetail)
    }
    
}

struct CartShippingSummary : Codable {
    let cartTotal : String?
    let shippingTotal : String?
    let originalShipping : String?
    let cartTaxTotal : String?
    let cartDiscounts : CartDiscounts?
    let cartVolumeDiscount : String?
    let cartRewardPoints : String?
    let cartWalletSelected : String?
    let siteCommission : String?
    var orderNetAmount : String?
    let walletAmountCharge : String?
    let isCodEnabled : String?
    let isCodValidForNetAmt : String?
    let orderPaymentGatewayCharges : String?
    let netChargeAmount : String?
    
    enum CodingKeys: String, CodingKey {
        
        case cartTotal = "cartTotal"
        case shippingTotal = "shippingTotal"
        case originalShipping = "originalShipping"
        case cartTaxTotal = "cartTaxTotal"
        case cartDiscounts = "cartDiscounts"
        case cartVolumeDiscount = "cartVolumeDiscount"
        case cartRewardPoints = "cartRewardPoints"
        case cartWalletSelected = "cartWalletSelected"
        case siteCommission = "siteCommission"
        case orderNetAmount = "orderNetAmount"
        case walletAmountCharge = "WalletAmountCharge"
        case isCodEnabled = "isCodEnabled"
        case isCodValidForNetAmt = "isCodValidForNetAmt"
        case orderPaymentGatewayCharges = "orderPaymentGatewayCharges"
        case netChargeAmount = "netChargeAmount"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        cartTotal = try values.decodeIfPresent(String.self, forKey: .cartTotal)
        shippingTotal = try values.decodeIfPresent(String.self, forKey: .shippingTotal)
        originalShipping = try values.decodeIfPresent(String.self, forKey: .originalShipping)
        cartTaxTotal = try values.decodeIfPresent(String.self, forKey: .cartTaxTotal)
        cartDiscounts = try values.decodeIfPresent(CartDiscounts.self, forKey: .cartDiscounts)
        cartVolumeDiscount = try values.decodeIfPresent(String.self, forKey: .cartVolumeDiscount)
        cartRewardPoints = try values.decodeIfPresent(String.self, forKey: .cartRewardPoints)
        cartWalletSelected = try values.decodeIfPresent(String.self, forKey: .cartWalletSelected)
        siteCommission = try values.decodeIfPresent(String.self, forKey: .siteCommission)
        orderNetAmount = try values.decodeIfPresent(String.self, forKey: .orderNetAmount)
        walletAmountCharge = try values.decodeIfPresent(String.self, forKey: .walletAmountCharge)
        isCodEnabled = try values.decodeIfPresent(String.self, forKey: .isCodEnabled)
        isCodValidForNetAmt = try values.decodeIfPresent(String.self, forKey: .isCodValidForNetAmt)
        orderPaymentGatewayCharges = try values.decodeIfPresent(String.self, forKey: .orderPaymentGatewayCharges)
        netChargeAmount = try values.decodeIfPresent(String.self, forKey: .netChargeAmount)
    }
    
}

struct CartDiscounts : Codable {
    let coupon_discount_type : String?
    let coupon_code : String?
    let coupon_discount_value : String?
    let coupon_discount_total : String?
    let coupon_info : CouponInfo?
  //  let discountedSelProdIds : DiscountedSelProdIds?
   // let discountedProdGroupIds : [String]?
    
    enum CodingKeys: String, CodingKey {
        
        case coupon_discount_type = "coupon_discount_type"
        case coupon_code = "coupon_code"
        case coupon_discount_value = "coupon_discount_value"
        case coupon_discount_total = "coupon_discount_total"
        case coupon_info = "coupon_info"
       // case discountedSelProdIds = "discountedSelProdIds"
       // case discountedProdGroupIds = "discountedProdGroupIds"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        coupon_discount_type = try values.decodeIfPresent(String.self, forKey: .coupon_discount_type)
        coupon_code = try values.decodeIfPresent(String.self, forKey: .coupon_code)
        coupon_discount_value = try values.decodeIfPresent(String.self, forKey: .coupon_discount_value)
        coupon_discount_total = try values.decodeIfPresent(String.self, forKey: .coupon_discount_total)
        coupon_info = try values.decodeIfPresent(CouponInfo.self, forKey: .coupon_info)
       // discountedSelProdIds = try values.decodeIfPresent(DiscountedSelProdIds.self, forKey: .discountedSelProdIds)
       // discountedProdGroupIds = try values.decodeIfPresent([String].self, forKey: .discountedProdGroupIds)
    }
    
}



struct ShippingProduct : Codable {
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
    let pship_id : String?
   // let shipping_rates : [String]?
    let shipping_free_availbilty : String?
    let shippingMethods : [ShippingMethods]?
    let productKey : String
    let optionsTitle : String?
    let product_image_url : String?
    var shipping_model : ShippingMethodModel?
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
        case pship_id = "pship_id"
       // case shipping_rates = "shipping_rates"
        case shipping_free_availbilty = "shipping_free_availbilty"
        case shippingMethods = "shippingMethods"
        case productKey =  "productKey"
        case optionsTitle = "optionsTitle"
        case product_image_url =  "product_image_url"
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
      //  shipping_address = try values.decodeIfPresent(Shipping_address.self, forKey: .shipping_address)
        seller_address = try values.decodeIfPresent(Seller_address.self, forKey: .seller_address)
        shop_eligible_for_free_shipping = try values.decodeIfPresent(String.self, forKey: .shop_eligible_for_free_shipping)
        totalPrice = try values.decodeIfPresent(String.self, forKey: .totalPrice)
        pship_id = try values.decodeIfPresent(String.self, forKey: .pship_id)
       // shipping_rates = try values.decodeIfPresent([String].self, forKey: .shipping_rates)
        shipping_free_availbilty = try values.decodeIfPresent(String.self, forKey: .shipping_free_availbilty)
        shippingMethods = try values.decodeIfPresent([ShippingMethods].self, forKey: .shippingMethods)
        productKey = try values.decode(String.self, forKey: .productKey)
        optionsTitle = try values.decode(String.self, forKey: .optionsTitle)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        optionRows = try values.decodeIfPresent([OptionRows].self, forKey: .optionRows)
    }
    
}

struct ShippingMethodModel : Codable {
    
    let shippingType : ShippingMethods
    let selectedShippingRate : Rates
    let selectedcarrier : CarrierServiceList?
    
    var toDict: [String: Any?] {
       
        if shippingType.value == "1"{
            return [
              "shipping_type": self.shippingType.value?.toInt,
              "shipping_locations" : self.selectedShippingRate.value?.toInt
             ]
         }
        else {
            return [
                "shipping_type": self.shippingType.value?.toInt,
                "shipping_carrier": self.selectedShippingRate.value,
                "shipping_services": self.selectedcarrier?.value
            ]
        }
      }
    
}

// Shipping Rates Model
struct Rates : Codable {
    let title : String?
    let value : String?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case value = "value"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        value = try values.decodeIfPresent(String.self, forKey: .value)
    }
    
}

//MARK:- Shipping Methods

struct ShippingMethods : Codable {
    let title : String?
    let value : String?
    let rates : [Rates]?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case value = "value"
        case rates = "rates"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        value = try values.decodeIfPresent(String.self, forKey: .value)
        rates = try values.decodeIfPresent([Rates].self, forKey: .rates)
    }
    
}



struct ShippingAddressDetail : Codable {
    let ua_id : String?
    let ua_user_id : String?
    let ua_identifier : String?
    let ua_name : String?
    let ua_address1 : String?
    let ua_address2 : String?
    let ua_city : String?
    let ua_state_id : String?
    let ua_country_id : String?
    let ua_phone : String?
    let ua_zip : String?
    let ua_is_default : String?
    let ua_deleted : String?
    let state_code : String?
    let country_code : String?
    let country_name : String?
    let state_name : String?
    
    enum CodingKeys: String, CodingKey {
        
        case ua_id = "ua_id"
        case ua_user_id = "ua_user_id"
        case ua_identifier = "ua_identifier"
        case ua_name = "ua_name"
        case ua_address1 = "ua_address1"
        case ua_address2 = "ua_address2"
        case ua_city = "ua_city"
        case ua_state_id = "ua_state_id"
        case ua_country_id = "ua_country_id"
        case ua_phone = "ua_phone"
        case ua_zip = "ua_zip"
        case ua_is_default = "ua_is_default"
        case ua_deleted = "ua_deleted"
        case state_code = "state_code"
        case country_code = "country_code"
        case country_name = "country_name"
        case state_name = "state_name"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        ua_id = try values.decodeIfPresent(String.self, forKey: .ua_id)
        ua_user_id = try values.decodeIfPresent(String.self, forKey: .ua_user_id)
        ua_identifier = try values.decodeIfPresent(String.self, forKey: .ua_identifier)
        ua_name = try values.decodeIfPresent(String.self, forKey: .ua_name)
        ua_address1 = try values.decodeIfPresent(String.self, forKey: .ua_address1)
        ua_address2 = try values.decodeIfPresent(String.self, forKey: .ua_address2)
        ua_city = try values.decodeIfPresent(String.self, forKey: .ua_city)
        ua_state_id = try values.decodeIfPresent(String.self, forKey: .ua_state_id)
        ua_country_id = try values.decodeIfPresent(String.self, forKey: .ua_country_id)
        ua_phone = try values.decodeIfPresent(String.self, forKey: .ua_phone)
        ua_zip = try values.decodeIfPresent(String.self, forKey: .ua_zip)
        ua_is_default = try values.decodeIfPresent(String.self, forKey: .ua_is_default)
        ua_deleted = try values.decodeIfPresent(String.self, forKey: .ua_deleted)
        state_code = try values.decodeIfPresent(String.self, forKey: .state_code)
        country_code = try values.decodeIfPresent(String.self, forKey: .country_code)
        country_name = try values.decodeIfPresent(String.self, forKey: .country_name)
        state_name = try values.decodeIfPresent(String.self, forKey: .state_name)
    }
    
}



//MARK:- Carrier List  Parsing
extension PostVM {
    func carrierListData(responseDict : ResponseJSON){
        var requestData : CarrierDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(CarrierDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        carrierList = requestData
    }
}


//MARK:- Carrier Data Model

struct CarrierDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let carrierServiceList : [CarrierServiceList]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case carrierServiceList = "carrierServiceList"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        carrierServiceList = try values.decodeIfPresent([CarrierServiceList].self, forKey: .carrierServiceList)
    }
    
}

struct CarrierServiceList : Codable {
    let title : String?
    let value : String?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case value = "value"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        value = try values.decodeIfPresent(String.self, forKey: .value)
    }
    
}

