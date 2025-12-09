//
//  CartDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

//MARK:- Cart List Data Model
struct CartDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let products : [CartProducts]?
     let cartSummary : CartSummary?
    let cartSelectedBillingAddress : CartSelectedBillingAddress?
    let cartSelectedShippingAddress : CartSelectedShippingAddress?
    let hasPhysicalProduct : String?
    let isShippingSameAsBilling : String?
    let selectedBillingAddressId : String?
    let selectedShippingAddressId : String?
    var priceDetail : [PriceDetail]?
    var netPayable : NetPayable?
    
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
        products = try values.decodeIfPresent([CartProducts].self, forKey: .products)
        cartSummary = try values.decodeIfPresent(CartSummary.self, forKey: .cartSummary)
        cartSelectedBillingAddress = try values.decodeIfPresent(CartSelectedBillingAddress.self, forKey: .cartSelectedBillingAddress)
        cartSelectedShippingAddress = try values.decodeIfPresent(CartSelectedShippingAddress.self, forKey: .cartSelectedShippingAddress)
        hasPhysicalProduct = try values.decodeIfPresent(String.self, forKey: .hasPhysicalProduct)
        isShippingSameAsBilling = try values.decodeIfPresent(String.self, forKey: .isShippingSameAsBilling)
        selectedBillingAddressId = try values.decodeIfPresent(String.self, forKey: .selectedBillingAddressId)
        selectedShippingAddressId = try values.decodeIfPresent(String.self, forKey: .selectedShippingAddressId)
        priceDetail = try values.decodeIfPresent([PriceDetail].self, forKey: .priceDetail)
        netPayable = try values.decodeIfPresent(NetPayable.self, forKey: .netPayable)
    }
    
}

//MARK:- Card Seleted Billing Address
struct CartSelectedBillingAddress : Codable {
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
    }
    
}


// Mark:- Seleted Shipping Address Model

struct CartSelectedShippingAddress : Codable {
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
    }
    
}



//MARK:- Options Data Model
struct Options : Codable {
    let option_id : String?
    let optionvalue_id : String?
    let option_name : String?
    let optionvalue_name : String?
    
    enum CodingKeys: String, CodingKey {
        
        case option_id = "option_id"
        case optionvalue_id = "optionvalue_id"
        case option_name = "option_name"
        case optionvalue_name = "optionvalue_name"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        option_id = try values.decodeIfPresent(String.self, forKey: .option_id)
        optionvalue_id = try values.decodeIfPresent(String.self, forKey: .optionvalue_id)
        option_name = try values.decodeIfPresent(String.self, forKey: .option_name)
        optionvalue_name = try values.decodeIfPresent(String.self, forKey: .optionvalue_name)
    }
    
}

//MARK:- Price Details Data Model
struct PriceDetail : Codable {
    var key : String?
    var value : String?
    
    init() {
        
    }
    
    enum CodingKeys: String, CodingKey {
        
        case key = "key"
        case value = "value"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        key = try values.decodeIfPresent(String.self, forKey: .key)
        value = try values.decodeIfPresent(String.self, forKey: .value)
    }
    
}

//MARK:- Cart Item Data Model
struct CartProducts : Codable {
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
  //  let shipping_address : Shipping_address?
    let seller_address : Seller_address?
    let shop_eligible_for_free_shipping : String?
    let totalPrice : String?
    let optionsTitle : String?
    let product_image_url : String?
    let discount: String?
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
      //  case shipping_address = "shipping_address"
        case seller_address = "seller_address"
        case shop_eligible_for_free_shipping = "shop_eligible_for_free_shipping"
        case totalPrice = "totalPrice"
        case optionsTitle = "optionsTitle"
        case product_image_url = "product_image_url"
        case discount = "discount"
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
        optionsTitle = try values.decodeIfPresent(String.self, forKey: .optionsTitle)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        discount = try values.decodeIfPresent(String.self, forKey: .discount)
        optionRows = try values.decodeIfPresent([OptionRows].self, forKey: .optionRows)
    }
    
}

//MARK:- Seller Address Data Model

struct Seller_address : Codable {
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
    let state_id : String?
    let state_code : String?
    let state_country_id : String?
    let state_identifier : String?
    let state_active : String?
    let country_id : String?
    let country_code : String?
    let country_active : String?
    let country_currency_id : String?
    let country_language_id : String?
    let shop_phone_dcode: String?
    
    enum CodingKeys: String, CodingKey {
        
        case shop_id = "shop_id"
        case shop_user_id = "shop_user_id"
        case shop_ltemplate_id = "shop_ltemplate_id"
        case shop_identifier = "shop_identifier"
        case shop_postalcode = "shop_postalcode"
        case shop_country_id = "shop_country_id"
        case shop_state_id = "shop_state_id"
        case shop_phone = "shop_phone"
        case shop_custom_color_status = "shop_custom_color_status"
        case shop_theme_background_color = "shop_theme_background_color"
        case shop_theme_header_color = "shop_theme_header_color"
        case shop_theme_text_color = "shop_theme_text_color"
        case shop_theme_button_text_color = "shop_theme_button_text_color"
        case shop_active = "shop_active"
        case shop_featured = "shop_featured"
        case shop_cod_min_wallet_balance = "shop_cod_min_wallet_balance"
        case shop_supplier_display_status = "shop_supplier_display_status"
        case shop_created_on = "shop_created_on"
        case shop_updated_on = "shop_updated_on"
        case shop_free_ship_upto = "shop_free_ship_upto"
        case shoplang_shop_id = "shoplang_shop_id"
        case shoplang_lang_id = "shoplang_lang_id"
        case shop_name = "shop_name"
        case shop_contact_person = "shop_contact_person"
        case shop_description = "shop_description"
        case shop_address_line_1 = "shop_address_line_1"
        case shop_address_line_2 = "shop_address_line_2"
        case shop_city = "shop_city"
        case shop_payment_policy = "shop_payment_policy"
        case shop_delivery_policy = "shop_delivery_policy"
        case shop_refund_policy = "shop_refund_policy"
        case shop_additional_info = "shop_additional_info"
        case shop_seller_info = "shop_seller_info"
        case state_id = "state_id"
        case state_code = "state_code"
        case state_country_id = "state_country_id"
        case state_identifier = "state_identifier"
        case state_active = "state_active"
        case country_id = "country_id"
        case country_code = "country_code"
        case country_active = "country_active"
        case country_currency_id = "country_currency_id"
        case country_language_id = "country_language_id"
        case shop_phone_dcode = "shop_phone_dcode"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        shop_id = try values.decodeIfPresent(String.self, forKey: .shop_id)
        shop_user_id = try values.decodeIfPresent(String.self, forKey: .shop_user_id)
        shop_ltemplate_id = try values.decodeIfPresent(String.self, forKey: .shop_ltemplate_id)
        shop_identifier = try values.decodeIfPresent(String.self, forKey: .shop_identifier)
        shop_postalcode = try values.decodeIfPresent(String.self, forKey: .shop_postalcode)
        shop_country_id = try values.decodeIfPresent(String.self, forKey: .shop_country_id)
        shop_state_id = try values.decodeIfPresent(String.self, forKey: .shop_state_id)
        shop_phone = try values.decodeIfPresent(String.self, forKey: .shop_phone)
        shop_custom_color_status = try values.decodeIfPresent(String.self, forKey: .shop_custom_color_status)
        shop_theme_background_color = try values.decodeIfPresent(String.self, forKey: .shop_theme_background_color)
        shop_theme_header_color = try values.decodeIfPresent(String.self, forKey: .shop_theme_header_color)
        shop_theme_text_color = try values.decodeIfPresent(String.self, forKey: .shop_theme_text_color)
        shop_theme_button_text_color = try values.decodeIfPresent(String.self, forKey: .shop_theme_button_text_color)
        shop_active = try values.decodeIfPresent(String.self, forKey: .shop_active)
        shop_featured = try values.decodeIfPresent(String.self, forKey: .shop_featured)
        shop_cod_min_wallet_balance = try values.decodeIfPresent(String.self, forKey: .shop_cod_min_wallet_balance)
        shop_supplier_display_status = try values.decodeIfPresent(String.self, forKey: .shop_supplier_display_status)
        shop_created_on = try values.decodeIfPresent(String.self, forKey: .shop_created_on)
        shop_updated_on = try values.decodeIfPresent(String.self, forKey: .shop_updated_on)
        shop_free_ship_upto = try values.decodeIfPresent(String.self, forKey: .shop_free_ship_upto)
        shoplang_shop_id = try values.decodeIfPresent(String.self, forKey: .shoplang_shop_id)
        shoplang_lang_id = try values.decodeIfPresent(String.self, forKey: .shoplang_lang_id)
        shop_name = try values.decodeIfPresent(String.self, forKey: .shop_name)
        shop_contact_person = try values.decodeIfPresent(String.self, forKey: .shop_contact_person)
        shop_description = try values.decodeIfPresent(String.self, forKey: .shop_description)
        shop_address_line_1 = try values.decodeIfPresent(String.self, forKey: .shop_address_line_1)
        shop_address_line_2 = try values.decodeIfPresent(String.self, forKey: .shop_address_line_2)
        shop_city = try values.decodeIfPresent(String.self, forKey: .shop_city)
        shop_payment_policy = try values.decodeIfPresent(String.self, forKey: .shop_payment_policy)
        shop_delivery_policy = try values.decodeIfPresent(String.self, forKey: .shop_delivery_policy)
        shop_refund_policy = try values.decodeIfPresent(String.self, forKey: .shop_refund_policy)
        shop_additional_info = try values.decodeIfPresent(String.self, forKey: .shop_additional_info)
        shop_seller_info = try values.decodeIfPresent(String.self, forKey: .shop_seller_info)
        state_id = try values.decodeIfPresent(String.self, forKey: .state_id)
        state_code = try values.decodeIfPresent(String.self, forKey: .state_code)
        state_country_id = try values.decodeIfPresent(String.self, forKey: .state_country_id)
        state_identifier = try values.decodeIfPresent(String.self, forKey: .state_identifier)
        state_active = try values.decodeIfPresent(String.self, forKey: .state_active)
        country_id = try values.decodeIfPresent(String.self, forKey: .country_id)
        country_code = try values.decodeIfPresent(String.self, forKey: .country_code)
        country_active = try values.decodeIfPresent(String.self, forKey: .country_active)
        country_currency_id = try values.decodeIfPresent(String.self, forKey: .country_currency_id)
        country_language_id = try values.decodeIfPresent(String.self, forKey: .country_language_id)
        shop_phone_dcode = try values.decodeIfPresent(String.self, forKey: .shop_phone_dcode)
    }
}

//MARK:- Shipping Address Data Model

struct Shipping_address : Codable {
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

//MARK:- Cart Discount
struct CartDiscount : Codable {
    let coupon_discount_type : String?
    let coupon_code : String?
    let coupon_discount_value : String?
    var coupon_discount_total : String?
    let coupon_info : String?
    
    enum CodingKeys: String, CodingKey {
        
        case coupon_discount_type = "coupon_discount_type"
        case coupon_code = "coupon_code"
        case coupon_discount_value = "coupon_discount_value"
        case coupon_discount_total = "coupon_discount_total"
        case coupon_info = "coupon_info"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        coupon_discount_type = try values.decodeIfPresent(String.self, forKey: .coupon_discount_type)
        coupon_code = try values.decodeIfPresent(String.self, forKey: .coupon_code)
        coupon_discount_value = try values.decodeIfPresent(String.self, forKey: .coupon_discount_value)
        coupon_discount_total = try values.decodeIfPresent(String.self, forKey: .coupon_discount_total)
        coupon_info = try values.decodeIfPresent(String.self, forKey: .coupon_info)
    }
    
}

struct CouponInfo: Codable {
    let couponLabel: String?
    let couponId: Int?
    let couponDiscountInPercent: Int?
    let maxDiscountValue: Int?

    enum CodingKeys: String, CodingKey {
        case couponLabel = "coupon_label"
        case couponId = "coupon_id"
        case couponDiscountInPercent = "coupon_discount_in_percent"
        case maxDiscountValue = "max_discount_value"
    }
}

//MARK:- Cart Summary  Data Model
struct CartSummary : Codable {
    let cartTotal : String?
    let shippingTotal : String?
    let originalShipping : String?
    let cartTaxTotal : String?
    var cartDiscounts : CartDiscount?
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
    let min_cod_order_limit : String?
    let max_cod_order_limit : String?
    let isFreeShipping: String?
    
    enum CodingKeys: String, CodingKey {
        
        case cartTotal = "cartTotal"
        case shippingTotal = "shippingTotal"
        case originalShipping = "originalShipping"
        case cartTaxTotal = "cartTaxTotal"
        case isCodValidForNetAmt = "isCodValidForNetAmt"
        case cartDiscounts = "cartDiscounts"
        case cartVolumeDiscount = "cartVolumeDiscount"
        case cartRewardPoints = "cartRewardPoints"
        case cartWalletSelected = "cartWalletSelected"
        case siteCommission = "siteCommission"
        case orderNetAmount = "orderNetAmount"
        case walletAmountCharge = "WalletAmountCharge"
        case isCodEnabled = "isCodEnabled"
        case orderPaymentGatewayCharges = "orderPaymentGatewayCharges"
        case netChargeAmount = "netChargeAmount"
        case min_cod_order_limit = "min_cod_order_limit"
        case max_cod_order_limit = "max_cod_order_limit"
        case isFreeShipping = "isFreeShipping"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        cartTotal = try values.decodeIfPresent(String.self, forKey: .cartTotal)
        shippingTotal = try values.decodeIfPresent(String.self, forKey: .shippingTotal)
        originalShipping = try values.decodeIfPresent(String.self, forKey: .originalShipping)
        cartTaxTotal = try values.decodeIfPresent(String.self, forKey: .cartTaxTotal)
        
        // Try decoding as CartDiscount
        if let discount = try? values.decode(CartDiscount.self, forKey: .cartDiscounts) {
            cartDiscounts = discount
        }
        // If it's a blank string, fallback to nil
        else if let stringValue = try? values.decode(String.self, forKey: .cartDiscounts), stringValue.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            cartDiscounts = nil
        }
        // Unexpected type — throw error or fallback
        else {
            cartDiscounts = nil
        }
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
        min_cod_order_limit = try values.decodeIfPresent(String.self, forKey: .min_cod_order_limit)
        max_cod_order_limit = try values.decodeIfPresent(String.self, forKey: .max_cod_order_limit)
        isFreeShipping = try values.decodeIfPresent(String.self, forKey: .isFreeShipping)
    }
    
}

//MARK:- Net Payable Data Model
struct NetPayable : Codable {
    let key : String?
    var value : String?
    
    enum CodingKeys: String, CodingKey {
        
        case key = "key"
        case value = "value"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        key = try values.decodeIfPresent(String.self, forKey: .key)
        value = try values.decodeIfPresent(String.self, forKey: .value)
    }
    
}

//MARK:- Parse Category View
extension PostVM {
   func cartItemsResponse(cartDetailsData : JSON){
        var cartItemResponseData : CartDataModel?
        if let responseData = try? cartDetailsData["data"].rawData() {
            do {
                cartItemResponseData = try JSONDecoder().decode(CartDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        cartDetaisResponse = cartItemResponseData
    }
    
}
