//
//  OrderViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/16/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//
import Foundation

//MARK:- Order List Parsing
extension PostVM {
    func parseViewOdersData(responseDict : ResponseJSON){
        var orderView : ViewOrderData?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                orderView = try JSONDecoder().decode(ViewOrderData.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        orderViewResponse = orderView
    }
}

struct ViewOrderData : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let orderDetail : ViewOrderDetail?
    let childOrderDetail : [ChildOrderDetail]?
    let primaryOrder : String?
    let orderSummary : [PriceDetail]?

    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case orderDetail = "orderDetail"
        case childOrderDetail = "childOrderDetail"
        case orderSummary = "orderSummary"
       // case orderStatuses = "orderStatuses"
        case primaryOrder = "primaryOrder"
//        case digitalDownloads = "digitalDownloads"
//        case digitalDownloadLinks = "digitalDownloadLinks"
//        case languages = "languages"
//        case yesNoArr = "yesNoArr"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        orderDetail = try values.decodeIfPresent(ViewOrderDetail.self, forKey: .orderDetail)
        childOrderDetail = try values.decodeIfPresent([ChildOrderDetail].self, forKey: .childOrderDetail)
       // orderStatuses = try values.decodeIfPresent(OrderStatuses.self, forKey: .orderStatuses)
        primaryOrder = try values.decodeIfPresent(String.self, forKey: .primaryOrder)
         orderSummary = try values.decodeIfPresent([PriceDetail].self, forKey: .orderSummary)
//        digitalDownloads = try values.decodeIfPresent(DigitalDownloads.self, forKey: .digitalDownloads)
//        digitalDownloadLinks = try values.decodeIfPresent(DigitalDownloadLinks.self, forKey: .digitalDownloadLinks)
//        languages = try values.decodeIfPresent(Languages.self, forKey: .languages)
//        yesNoArr = try values.decodeIfPresent(YesNoArr.self, forKey: .yesNoArr)
    }
    
}

struct OrderProgress : Codable {
    let title : String?
    let active : String?
    
    enum CodingKeys: String, CodingKey {
        
        case title = "title"
        case active = "active"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        active = try values.decodeIfPresent(String.self, forKey: .active)
    }
    
}

struct ViewOrderDetail : Codable {
    let order_id : String?
    let order_type : String?
    let order_user_id : String?
    let order_is_paid : String?
    let order_status : String?
    let order_net_amount : String?
    let order_is_wallet_selected : String?
    let order_wallet_amount_charge : String?
    let order_tax_charged : String?
    let order_site_commission : String?
    let order_discount_coupon_code : String?
    let order_discount_type : String?
    let order_discount_value : String?
    let order_discount_total : String?
    let order_discount_info : String?
    let order_volume_discount_total : String?
    let order_reward_point_used : String?
    let order_reward_point_value : String?
    let order_user_comments : String?
    let order_admin_comments : String?
    let order_language_id : String?
    let order_language_code : String?
    let order_currency_id : String?
    let order_currency_code : String?
    let order_currency_value : String?
    let order_shippingapi_id : String?
    let order_shippingapi_code : String?
    let order_pmethod_id : String?
    let order_date_added : String?
    let order_date_updated : String?
    let order_referrer_user_id : String?
    let order_referrer_reward_points : String?
    let order_referral_reward_points : String?
    let order_affiliate_user_id : String?
    let order_affiliate_total_commission : String?
    let order_cart_data : String?
    let order_renew : String?
    let orderlang_order_id : String?
    let orderlang_lang_id : String?
    let order_shippingapi_name : String?
    let charges : Charges?
    let billingAddress : ShippingAddress?
    let shippingAddress : ShippingAddress?
    let comments : [Comments]?
    let pickupAddress : PickupAddress?
    let pickupDetail : PickupDetail?
    var order_number:String?
    enum CodingKeys: String, CodingKey {
        
        case order_id = "order_id"
        case order_type = "order_type"
        case order_user_id = "order_user_id"
        case order_is_paid = "order_is_paid"
        case order_status = "order_status"
        case order_net_amount = "order_net_amount"
        case order_is_wallet_selected = "order_is_wallet_selected"
        case order_wallet_amount_charge = "order_wallet_amount_charge"
        case order_tax_charged = "order_tax_charged"
        case order_site_commission = "order_site_commission"
        case order_discount_coupon_code = "order_discount_coupon_code"
        case order_discount_type = "order_discount_type"
        case order_discount_value = "order_discount_value"
        case order_discount_total = "order_discount_total"
        case order_discount_info = "order_discount_info"
        case order_volume_discount_total = "order_volume_discount_total"
        case order_reward_point_used = "order_reward_point_used"
        case order_reward_point_value = "order_reward_point_value"
        case order_user_comments = "order_user_comments"
        case order_admin_comments = "order_admin_comments"
        case order_language_id = "order_language_id"
        case order_language_code = "order_language_code"
        case order_currency_id = "order_currency_id"
        case order_currency_code = "order_currency_code"
        case order_currency_value = "order_currency_value"
        case order_shippingapi_id = "order_shippingapi_id"
        case order_shippingapi_code = "order_shippingapi_code"
        case order_pmethod_id = "order_pmethod_id"
        case order_date_added = "order_date_added"
        case order_date_updated = "order_date_updated"
        case order_referrer_user_id = "order_referrer_user_id"
        case order_referrer_reward_points = "order_referrer_reward_points"
        case order_referral_reward_points = "order_referral_reward_points"
        case order_affiliate_user_id = "order_affiliate_user_id"
        case order_affiliate_total_commission = "order_affiliate_total_commission"
        case order_cart_data = "order_cart_data"
        case order_renew = "order_renew"
        case orderlang_order_id = "orderlang_order_id"
        case orderlang_lang_id = "orderlang_lang_id"
        case order_shippingapi_name = "order_shippingapi_name"
        case charges = "charges"
        case billingAddress = "billingAddress"
        case shippingAddress = "shippingAddress"
        case comments = "comments"
        case pickupAddress = "pickupAddress"
        case pickupDetail = "pickupDetail"
        case order_number = "order_number"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        order_id = try values.decodeIfPresent(String.self, forKey: .order_id)
        order_type = try values.decodeIfPresent(String.self, forKey: .order_type)
        order_user_id = try values.decodeIfPresent(String.self, forKey: .order_user_id)
        order_is_paid = try values.decodeIfPresent(String.self, forKey: .order_is_paid)
        order_status = try values.decodeIfPresent(String.self, forKey: .order_status)
        order_net_amount = try values.decodeIfPresent(String.self, forKey: .order_net_amount)
        order_is_wallet_selected = try values.decodeIfPresent(String.self, forKey: .order_is_wallet_selected)
        order_wallet_amount_charge = try values.decodeIfPresent(String.self, forKey: .order_wallet_amount_charge)
        order_tax_charged = try values.decodeIfPresent(String.self, forKey: .order_tax_charged)
        order_site_commission = try values.decodeIfPresent(String.self, forKey: .order_site_commission)
        order_discount_coupon_code = try values.decodeIfPresent(String.self, forKey: .order_discount_coupon_code)
        order_discount_type = try values.decodeIfPresent(String.self, forKey: .order_discount_type)
        order_discount_value = try values.decodeIfPresent(String.self, forKey: .order_discount_value)
        order_discount_total = try values.decodeIfPresent(String.self, forKey: .order_discount_total)
        order_discount_info = try values.decodeIfPresent(String.self, forKey: .order_discount_info)
        order_volume_discount_total = try values.decodeIfPresent(String.self, forKey: .order_volume_discount_total)
        order_reward_point_used = try values.decodeIfPresent(String.self, forKey: .order_reward_point_used)
        order_reward_point_value = try values.decodeIfPresent(String.self, forKey: .order_reward_point_value)
        order_user_comments = try values.decodeIfPresent(String.self, forKey: .order_user_comments)
        order_admin_comments = try values.decodeIfPresent(String.self, forKey: .order_admin_comments)
        order_language_id = try values.decodeIfPresent(String.self, forKey: .order_language_id)
        order_language_code = try values.decodeIfPresent(String.self, forKey: .order_language_code)
        order_currency_id = try values.decodeIfPresent(String.self, forKey: .order_currency_id)
        order_currency_code = try values.decodeIfPresent(String.self, forKey: .order_currency_code)
        order_currency_value = try values.decodeIfPresent(String.self, forKey: .order_currency_value)
        order_shippingapi_id = try values.decodeIfPresent(String.self, forKey: .order_shippingapi_id)
        order_shippingapi_code = try values.decodeIfPresent(String.self, forKey: .order_shippingapi_code)
        order_pmethod_id = try values.decodeIfPresent(String.self, forKey: .order_pmethod_id)
        order_date_added = try values.decodeIfPresent(String.self, forKey: .order_date_added)
        order_date_updated = try values.decodeIfPresent(String.self, forKey: .order_date_updated)
        order_referrer_user_id = try values.decodeIfPresent(String.self, forKey: .order_referrer_user_id)
        order_referrer_reward_points = try values.decodeIfPresent(String.self, forKey: .order_referrer_reward_points)
        order_referral_reward_points = try values.decodeIfPresent(String.self, forKey: .order_referral_reward_points)
        order_affiliate_user_id = try values.decodeIfPresent(String.self, forKey: .order_affiliate_user_id)
        order_affiliate_total_commission = try values.decodeIfPresent(String.self, forKey: .order_affiliate_total_commission)
        order_cart_data = try values.decodeIfPresent(String.self, forKey: .order_cart_data)
        order_renew = try values.decodeIfPresent(String.self, forKey: .order_renew)
        orderlang_order_id = try values.decodeIfPresent(String.self, forKey: .orderlang_order_id)
        orderlang_lang_id = try values.decodeIfPresent(String.self, forKey: .orderlang_lang_id)
        order_shippingapi_name = try values.decodeIfPresent(String.self, forKey: .order_shippingapi_name)
        charges = try values.decodeIfPresent(Charges.self, forKey: .charges)
        billingAddress = try values.decodeIfPresent(ShippingAddress.self, forKey: .billingAddress)
        shippingAddress = try values.decodeIfPresent(ShippingAddress.self, forKey: .shippingAddress)
         comments = try values.decodeIfPresent([Comments].self, forKey: .comments)
        pickupAddress = try values.decodeIfPresent(PickupAddress.self, forKey: .pickupAddress)
        pickupDetail = try values.decodeIfPresent(PickupDetail.self, forKey: .pickupDetail)
        order_number = try values.decodeIfPresent(String.self, forKey: .order_number)
    }

}

struct PickupDetail : Codable {
    let opshipping_date : String?
    let opshipping_time_slot_from : String?
    let opshipping_time_slot_to : String?

    enum CodingKeys: String, CodingKey {

        case opshipping_date = "opshipping_date"
        case opshipping_time_slot_from = "opshipping_time_slot_from"
        case opshipping_time_slot_to = "opshipping_time_slot_to"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        opshipping_date = try values.decodeIfPresent(String.self, forKey: .opshipping_date)
        opshipping_time_slot_from = try values.decodeIfPresent(String.self, forKey: .opshipping_time_slot_from)
        opshipping_time_slot_to = try values.decodeIfPresent(String.self, forKey: .opshipping_time_slot_to)
    }

}



struct PickupAddress : Codable {
    let oua_country : String?
    let oua_type : String?
    let oua_address2 : String?
    let oua_name : String?
    let oua_state_code : String?
    let oua_zip : String?
    let oua_address1 : String?
    let oua_state : String?
    let oua_country_code : String?
    let oua_op_id : String?
    let oua_order_id : String?
    let oua_phone : String?
    let oua_city : String?
    let oua_phone_dcode: String?

    enum CodingKeys: String, CodingKey {

        case oua_country = "oua_country"
        case oua_type = "oua_type"
        case oua_address2 = "oua_address2"
        case oua_name = "oua_name"
        case oua_state_code = "oua_state_code"
        case oua_zip = "oua_zip"
        case oua_address1 = "oua_address1"
        case oua_state = "oua_state"
        case oua_country_code = "oua_country_code"
        case oua_op_id = "oua_op_id"
        case oua_order_id = "oua_order_id"
        case oua_phone = "oua_phone"
        case oua_city = "oua_city"
        case oua_phone_dcode = "oua_phone_dcode"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        oua_country = try values.decodeIfPresent(String.self, forKey: .oua_country)
        oua_type = try values.decodeIfPresent(String.self, forKey: .oua_type)
        oua_address2 = try values.decodeIfPresent(String.self, forKey: .oua_address2)
        oua_name = try values.decodeIfPresent(String.self, forKey: .oua_name)
        oua_state_code = try values.decodeIfPresent(String.self, forKey: .oua_state_code)
        oua_zip = try values.decodeIfPresent(String.self, forKey: .oua_zip)
        oua_address1 = try values.decodeIfPresent(String.self, forKey: .oua_address1)
        oua_state = try values.decodeIfPresent(String.self, forKey: .oua_state)
        oua_country_code = try values.decodeIfPresent(String.self, forKey: .oua_country_code)
        oua_op_id = try values.decodeIfPresent(String.self, forKey: .oua_op_id)
        oua_order_id = try values.decodeIfPresent(String.self, forKey: .oua_order_id)
        oua_phone = try values.decodeIfPresent(String.self, forKey: .oua_phone)
        oua_city = try values.decodeIfPresent(String.self, forKey: .oua_city)
        oua_phone_dcode = try values.decodeIfPresent(String.self, forKey: .oua_phone_dcode)
    }

}



struct Charges : Codable {
    let opcharge_type : String?
    let opcharge_amount : String?
    
    enum CodingKeys: String, CodingKey {
        
        case opcharge_type = "opcharge_type"
        case opcharge_amount = "opcharge_amount"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        opcharge_type = try values.decodeIfPresent(String.self, forKey: .opcharge_type)
        opcharge_amount = try values.decodeIfPresent(String.self, forKey: .opcharge_amount)
    }
    
}

struct BillingAddress : Codable {
    let oua_order_id : String?
    let oua_type : String?
    let oua_name : String?
    let oua_address1 : String?
    let oua_address2 : String?
    let oua_city : String?
    let oua_state : String?
    let oua_country : String?
    let oua_country_code : String?
    let oua_phone : String?
    let oua_zip : String?
    let oua_phone_dcode: String?
    
    enum CodingKeys: String, CodingKey {
        
        case oua_order_id = "oua_order_id"
        case oua_type = "oua_type"
        case oua_name = "oua_name"
        case oua_address1 = "oua_address1"
        case oua_address2 = "oua_address2"
        case oua_city = "oua_city"
        case oua_state = "oua_state"
        case oua_country = "oua_country"
        case oua_country_code = "oua_country_code"
        case oua_phone = "oua_phone"
        case oua_zip = "oua_zip"
        case oua_phone_dcode = "oua_phone_dcode"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        oua_order_id = try values.decodeIfPresent(String.self, forKey: .oua_order_id)
        oua_type = try values.decodeIfPresent(String.self, forKey: .oua_type)
        oua_name = try values.decodeIfPresent(String.self, forKey: .oua_name)
        oua_address1 = try values.decodeIfPresent(String.self, forKey: .oua_address1)
        oua_address2 = try values.decodeIfPresent(String.self, forKey: .oua_address2)
        oua_city = try values.decodeIfPresent(String.self, forKey: .oua_city)
        oua_state = try values.decodeIfPresent(String.self, forKey: .oua_state)
        oua_country = try values.decodeIfPresent(String.self, forKey: .oua_country)
        oua_country_code = try values.decodeIfPresent(String.self, forKey: .oua_country_code)
        oua_phone = try values.decodeIfPresent(String.self, forKey: .oua_phone)
        oua_zip = try values.decodeIfPresent(String.self, forKey: .oua_zip)
        oua_phone_dcode = try values.decodeIfPresent(String.self, forKey: .oua_phone_dcode)
    }
    
}

struct ShippingAddress : Codable {
    let oua_order_id : String?
    let oua_type : String?
    let oua_name : String?
    let oua_address1 : String?
    let oua_address2 : String?
    let oua_city : String?
    let oua_state : String?
    let oua_country : String?
    let oua_country_code : String?
    let oua_phone : String?
    let oua_zip : String?
    let oua_phone_dcode: String?
    
    let oua_unit_no : String?
    let oua_street : String?
    let oua_building_no : String?
    let oua_zone: String?
    
    enum CodingKeys: String, CodingKey {
        
        case oua_order_id = "oua_order_id"
        case oua_type = "oua_type"
        case oua_name = "oua_name"
        case oua_address1 = "oua_address1"
        case oua_address2 = "oua_address2"
        case oua_city = "oua_city"
        case oua_state = "oua_state"
        case oua_country = "oua_country"
        case oua_country_code = "oua_country_code"
        case oua_phone = "oua_phone"
        case oua_zip = "oua_zip"
        case oua_phone_dcode = "oua_phone_dcode"
        
        case oua_unit_no = "oua_unit_no"
        case oua_street = "oua_street"
        case oua_building_no = "oua_building_no"
        case oua_zone = "oua_zone"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        oua_order_id = try values.decodeIfPresent(String.self, forKey: .oua_order_id)
        oua_type = try values.decodeIfPresent(String.self, forKey: .oua_type)
        oua_name = try values.decodeIfPresent(String.self, forKey: .oua_name)
        oua_address1 = try values.decodeIfPresent(String.self, forKey: .oua_address1)
        oua_address2 = try values.decodeIfPresent(String.self, forKey: .oua_address2)
        oua_city = try values.decodeIfPresent(String.self, forKey: .oua_city)
        oua_state = try values.decodeIfPresent(String.self, forKey: .oua_state)
        oua_country = try values.decodeIfPresent(String.self, forKey: .oua_country)
        oua_country_code = try values.decodeIfPresent(String.self, forKey: .oua_country_code)
        oua_phone = try values.decodeIfPresent(String.self, forKey: .oua_phone)
        oua_zip = try values.decodeIfPresent(String.self, forKey: .oua_zip)
        oua_phone_dcode = try values.decodeIfPresent(String.self, forKey: .oua_phone_dcode)
        
        oua_unit_no = try values.decodeIfPresent(String.self, forKey: .oua_unit_no)
        oua_street = try values.decodeIfPresent(String.self, forKey: .oua_street)
        oua_building_no = try values.decodeIfPresent(String.self, forKey: .oua_building_no)
        oua_zone = try values.decodeIfPresent(String.self, forKey: .oua_zone)
    }
    
}

struct ChildOrderDetail : Codable {
    let canCancelOrder : String?
    let canReturnOrder : String?
    let canExchangeOrder: String?
    let canSubmitFeedback : String?
    let orderstatus_color_code : String?
    let op_id : String?
    let op_order_id : String?
    let op_invoice_number : String?
    let op_selprod_id : String?
    let op_is_batch : String?
    let op_selprod_user_id : String?
    let op_selprod_code : String?
    let op_batch_selprod_id : String?
    let op_qty : String?
    let op_unit_price : String?
    let op_unit_cost : String?
    let op_selprod_sku : String?
    let op_commission_charged : String?
    let op_commission_percentage : String?
    let op_affiliate_commission_charged : String?
    let op_affiliate_commission_percentage : String?
    let op_selprod_condition : String?
    let op_product_model : String?
    let op_product_type : String?
    let op_product_length : String?
    let op_product_width : String?
    let op_product_height : String?
    let op_product_dimension_unit : String?
    let op_product_weight : String?
    let op_product_weight_unit : String?
    let op_shop_id : String?
    let op_shop_owner_name : String?
    let op_shop_owner_username : String?
    let op_shop_owner_email : String?
    let op_shop_owner_phone : String?
    let op_sduration_id : String?
    let op_status_id : String?
    let op_refund_qty : String?
    let op_refund_amount : String?
    let op_refund_commission : String?
    let op_refund_shipping : String?
    let op_refund_affiliate_commission : String?
    let op_shipped_date : String?
    let op_completion_date : String?
    let op_sent_review_reminder : String?
    let op_review_reminder_count : String?
    let op_sent_last_reminder : String?
    let op_selprod_max_download_times : String?
    let op_selprod_download_validity_in_days : String?
    let op_free_ship_upto : String?
    let op_actual_shipping_charges : String?
    let oplang_op_id : String?
    let oplang_lang_id : String?
    let oplang_order_id : String?
    let op_product_name : String?
    let op_selprod_title : String?
    let op_selprod_options : String?
    let op_brand_name : String?
    let op_shop_name : String?
    let op_shipping_duration_name : String?
    let op_shipping_durations : String?
    let op_products_dimension_unit_name : String?
    let op_product_weight_unit_name : String?
    let order_id : String?
    let order_type : String?
    let order_user_id : String?
    let order_is_paid : String?
    let order_status : String?
    let order_net_amount : String?
    let order_is_wallet_selected : String?
    let order_wallet_amount_charge : String?
    let order_tax_charged : String?
    let order_site_commission : String?
    let order_discount_coupon_code : String?
    let order_discount_type : String?
    let order_discount_value : String?
    let order_discount_total : String?
    let order_discount_info : String?
    let order_volume_discount_total : String?
    let order_reward_point_used : String?
    let order_reward_point_value : String?
    let order_user_comments : String?
    let order_admin_comments : String?
    let order_language_id : String?
    let order_language_code : String?
    let order_currency_id : String?
    let order_currency_code : String?
    let order_currency_value : String?
    let order_shippingapi_id : String?
    let order_shippingapi_code : String?
    let order_pmethod_id : String?
    let order_date_added : String?
    let order_date_updated : String?
    let order_referrer_user_id : String?
    let order_referrer_reward_points : String?
    let order_referral_reward_points : String?
    let order_affiliate_user_id : String?
    let order_affiliate_total_commission : String?
    let order_cart_data : String?
    let order_renew : String?
    let orderstatus_id : String?
    let orderstatus_identifier : String?
    let orderstatus_type : String?
    let orderstatus_priority : String?
    let orderstatus_is_active : String?
    let orderstatus_is_digital : String?
    let orderstatuslang_orderstatus_id : String?
    let orderstatuslang_lang_id : String?
    let orderstatus_name : String?
    let opsetting_op_id : String?
    let op_commission_include_tax : String?
    let op_commission_include_shipping : String?
    let op_tax_collected_by_seller : String?
    let pmethod_id : String?
    let pmethod_identifier : String?
    let pmethod_code : String?
    let pmethod_active : String?
    let pmethod_display_order : String?
    let pmethodlang_pmethod_id : String?
    let pmethodlang_lang_id : String?
    let pmethod_name : String?
    let pmethod_description : String?
    let selprod_id : String?
    let selprod_user_id : String?
    let selprod_product_id : String?
    let selprod_code : String?
    let selprod_price : String?
    let selprod_cost : String?
    let selprod_stock : String?
    let selprod_min_order_qty : String?
    let selprod_subtract_stock : String?
    let selprod_track_inventory : String?
    let selprod_threshold_stock_level : String?
    let selprod_sku : String?
    let selprod_condition : String?
    let selprod_added_on : String?
    let selprod_available_from : String?
    let selprod_comments : String?
    let selprod_active : String?
    let selprod_cod_enabled : String?
    let selprod_sold_count : String?
   // let selprod_url_selprod_url_keywordword : String?
    let selprod_max_download_times : String?
    let selprod_downloadable_link : String?
    let selprod_download_validity_in_days : String?
    let selprod_urlrewrite_id : String?
    let selprod_deleted : String?
    let selprodlang_selprod_id : String?
    let selprodlang_lang_id : String?
    let selprod_title : String?
    let selprod_features : String?
    let selprod_warranty : String?
    let selprod_return_policy : String?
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
    let opcharge_op_id : String?
    let op_other_charges : String?
    //let charges : [Charges]?
    let priceDetail : [PriceDetail]?
    let product_image_url : String?
    let totalAmount : NetPayable?
    let orderProgress : [OrderProgress]?
    let reviewsAllowed : String?
    let opshipping_label: String?
    let plugin_name: String?
    let plugin_code: String?
    let op_shop_owner_phone_dcode : String?
    let user_phone_dcode: String?
    let addr_phone_dcode: String?
    let opship_tracking_url: String?
    let prod_rating:  String?
    let op_selprod_price:  String?
    let op_comments :String?
    let opshipping_date:String?
    
    enum CodingKeys: String, CodingKey {
        case op_comments = "op_comments"
        case op_selprod_price = "op_selprod_price"
        case prod_rating = "prod_rating"
        case canCancelOrder = "canCancelOrder"
        case canReturnOrder = "canReturnOrder"
        case  canExchangeOrder = "canExchangeOrder"
        case canSubmitFeedback = "canSubmitFeedback"
        case orderstatus_color_code = "orderstatus_color_code"
        case op_id = "op_id"
        case op_order_id = "op_order_id"
        case op_invoice_number = "op_invoice_number"
        case op_selprod_id = "op_selprod_id"
        case op_is_batch = "op_is_batch"
        case op_selprod_user_id = "op_selprod_user_id"
        case op_selprod_code = "op_selprod_code"
        case op_batch_selprod_id = "op_batch_selprod_id"
        case op_qty = "op_qty"
        case op_unit_price = "op_unit_price"
        case op_unit_cost = "op_unit_cost"
        case op_selprod_sku = "op_selprod_sku"
        case op_commission_charged = "op_commission_charged"
        case op_commission_percentage = "op_commission_percentage"
        case op_affiliate_commission_charged = "op_affiliate_commission_charged"
        case op_affiliate_commission_percentage = "op_affiliate_commission_percentage"
        case op_selprod_condition = "op_selprod_condition"
        case op_product_model = "op_product_model"
        case op_product_type = "op_product_type"
        case op_product_length = "op_product_length"
        case op_product_width = "op_product_width"
        case op_product_height = "op_product_height"
        case op_product_dimension_unit = "op_product_dimension_unit"
        case op_product_weight = "op_product_weight"
        case op_product_weight_unit = "op_product_weight_unit"
        case op_shop_id = "op_shop_id"
        case op_shop_owner_name = "op_shop_owner_name"
        case op_shop_owner_username = "op_shop_owner_username"
        case op_shop_owner_email = "op_shop_owner_email"
        case op_shop_owner_phone = "op_shop_owner_phone"
        case op_sduration_id = "op_sduration_id"
        case op_status_id = "op_status_id"
        case op_refund_qty = "op_refund_qty"
        case op_refund_amount = "op_refund_amount"
        case op_refund_commission = "op_refund_commission"
        case op_refund_shipping = "op_refund_shipping"
        case op_refund_affiliate_commission = "op_refund_affiliate_commission"
        case op_shipped_date = "op_shipped_date"
        case op_completion_date = "op_completion_date"
        case op_sent_review_reminder = "op_sent_review_reminder"
        case op_review_reminder_count = "op_review_reminder_count"
        case op_sent_last_reminder = "op_sent_last_reminder"
        case op_selprod_max_download_times = "op_selprod_max_download_times"
        case op_selprod_download_validity_in_days = "op_selprod_download_validity_in_days"
        case op_free_ship_upto = "op_free_ship_upto"
        case op_actual_shipping_charges = "op_actual_shipping_charges"
        case oplang_op_id = "oplang_op_id"
        case oplang_lang_id = "oplang_lang_id"
        case oplang_order_id = "oplang_order_id"
        case op_product_name = "op_product_name"
        case op_selprod_title = "op_selprod_title"
        case op_selprod_options = "op_selprod_options"
        case op_brand_name = "op_brand_name"
        case op_shop_name = "op_shop_name"
        case op_shipping_duration_name = "op_shipping_duration_name"
        case op_shipping_durations = "op_shipping_durations"
        case op_products_dimension_unit_name = "op_products_dimension_unit_name"
        case op_product_weight_unit_name = "op_product_weight_unit_name"
        case order_id = "order_id"
        case order_type = "order_type"
        case order_user_id = "order_user_id"
        case order_is_paid = "order_is_paid"
        case order_status = "order_status"
        case order_net_amount = "order_net_amount"
        case order_is_wallet_selected = "order_is_wallet_selected"
        case order_wallet_amount_charge = "order_wallet_amount_charge"
        case order_tax_charged = "order_tax_charged"
        case order_site_commission = "order_site_commission"
        case order_discount_coupon_code = "order_discount_coupon_code"
        case order_discount_type = "order_discount_type"
        case order_discount_value = "order_discount_value"
        case order_discount_total = "order_discount_total"
        case order_discount_info = "order_discount_info"
        case order_volume_discount_total = "order_volume_discount_total"
        case order_reward_point_used = "order_reward_point_used"
        case order_reward_point_value = "order_reward_point_value"
        case order_user_comments = "order_user_comments"
        case order_admin_comments = "order_admin_comments"
        case order_language_id = "order_language_id"
        case order_language_code = "order_language_code"
        case order_currency_id = "order_currency_id"
        case order_currency_code = "order_currency_code"
        case order_currency_value = "order_currency_value"
        case order_shippingapi_id = "order_shippingapi_id"
        case order_shippingapi_code = "order_shippingapi_code"
        case order_pmethod_id = "order_pmethod_id"
        case order_date_added = "order_date_added"
        case order_date_updated = "order_date_updated"
        case order_referrer_user_id = "order_referrer_user_id"
        case order_referrer_reward_points = "order_referrer_reward_points"
        case order_referral_reward_points = "order_referral_reward_points"
        case order_affiliate_user_id = "order_affiliate_user_id"
        case order_affiliate_total_commission = "order_affiliate_total_commission"
        case order_cart_data = "order_cart_data"
        case order_renew = "order_renew"
        case orderstatus_id = "orderstatus_id"
        case orderstatus_identifier = "orderstatus_identifier"
        case orderstatus_type = "orderstatus_type"
        case orderstatus_priority = "orderstatus_priority"
        case orderstatus_is_active = "orderstatus_is_active"
        case orderstatus_is_digital = "orderstatus_is_digital"
        case orderstatuslang_orderstatus_id = "orderstatuslang_orderstatus_id"
        case orderstatuslang_lang_id = "orderstatuslang_lang_id"
        case orderstatus_name = "orderstatus_name"
        case opsetting_op_id = "opsetting_op_id"
        case op_commission_include_tax = "op_commission_include_tax"
        case op_commission_include_shipping = "op_commission_include_shipping"
        case op_tax_collected_by_seller = "op_tax_collected_by_seller"
        case pmethod_id = "pmethod_id"
        case pmethod_identifier = "pmethod_identifier"
        case pmethod_code = "pmethod_code"
        case pmethod_active = "pmethod_active"
        case pmethod_display_order = "pmethod_display_order"
        case pmethodlang_pmethod_id = "pmethodlang_pmethod_id"
        case pmethodlang_lang_id = "pmethodlang_lang_id"
        case pmethod_name = "pmethod_name"
        case pmethod_description = "pmethod_description"
        case selprod_id = "selprod_id"
        case selprod_user_id = "selprod_user_id"
        case selprod_product_id = "selprod_product_id"
        case selprod_code = "selprod_code"
        case selprod_price = "selprod_price"
        case selprod_cost = "selprod_cost"
        case selprod_stock = "selprod_stock"
        case selprod_min_order_qty = "selprod_min_order_qty"
        case selprod_subtract_stock = "selprod_subtract_stock"
        case selprod_track_inventory = "selprod_track_inventory"
        case selprod_threshold_stock_level = "selprod_threshold_stock_level"
        case selprod_sku = "selprod_sku"
        case selprod_condition = "selprod_condition"
        case selprod_added_on = "selprod_added_on"
        case selprod_available_from = "selprod_available_from"
        case selprod_comments = "selprod_comments"
        case selprod_active = "selprod_active"
        case selprod_cod_enabled = "selprod_cod_enabled"
        case selprod_sold_count = "selprod_sold_count"
       // case selprod_url_keyword = "selprod_url_keyword"
        case selprod_max_download_times = "selprod_max_download_times"
        case selprod_downloadable_link = "selprod_downloadable_link"
        case selprod_download_validity_in_days = "selprod_download_validity_in_days"
        case selprod_urlrewrite_id = "selprod_urlrewrite_id"
        case selprod_deleted = "selprod_deleted"
        case selprodlang_selprod_id = "selprodlang_selprod_id"
        case selprodlang_lang_id = "selprodlang_lang_id"
        case selprod_title = "selprod_title"
        case selprod_features = "selprod_features"
        case selprod_warranty = "selprod_warranty"
        case selprod_return_policy = "selprod_return_policy"
        case user_id = "user_id"
        case user_name = "user_name"
        case user_phone = "user_phone"
        case user_dob = "user_dob"
        case user_profile_info = "user_profile_info"
        case user_address1 = "user_address1"
        case user_address2 = "user_address2"
        case user_zip = "user_zip"
        case user_country_id = "user_country_id"
        case user_state_id = "user_state_id"
        case user_city = "user_city"
        case user_is_buyer = "user_is_buyer"
        case user_is_supplier = "user_is_supplier"
        case user_is_advertiser = "user_is_advertiser"
        case user_is_affiliate = "user_is_affiliate"
        case user_is_shipping_company = "user_is_shipping_company"
        case user_autorenew_subscription = "user_autorenew_subscription"
        case user_facebook_id = "user_facebook_id"
        case user_googleplus_id = "user_googleplus_id"
        case user_fb_access_token = "user_fb_access_token"
        case user_referral_code = "user_referral_code"
        case user_referrer_user_id = "user_referrer_user_id"
        case user_affiliate_referrer_user_id = "user_affiliate_referrer_user_id"
        case user_preferred_dashboard = "user_preferred_dashboard"
        case user_regdate = "user_regdate"
        case user_company = "user_company"
        case user_products_services = "user_products_services"
        case user_affiliate_commission = "user_affiliate_commission"
        case user_registered_initially_for = "user_registered_initially_for"
        case user_order_tracking_url = "user_order_tracking_url"
        case user_deleted = "user_deleted"
        case credential_user_id = "credential_user_id"
        case credential_username = "credential_username"
        case credential_email = "credential_email"
        case credential_password = "credential_password"
        case credential_active = "credential_active"
        case credential_verified = "credential_verified"
        case opcharge_op_id = "opcharge_op_id"
        case op_other_charges = "op_other_charges"
      //  case charges = "charges"
        case priceDetail = "priceDetail"
        case product_image_url = "product_image_url"
        case totalAmount = "totalAmount"
        case orderProgress = "orderProgress"
        case reviewsAllowed = "reviewsAllowed"
        case opshipping_label = "opshipping_label"
        case plugin_name = "plugin_name"
        case plugin_code = "plugin_code"
        case op_shop_owner_phone_dcode = "op_shop_owner_phone_dcode"
        case user_phone_dcode = "user_phone_dcode"
        case addr_phone_dcode = "addr_phone_dcode"
        case opship_tracking_url = "opship_tracking_url"
        case opshipping_date = "opshipping_date"
    }
    
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        
        op_selprod_price = try values.decodeIfPresent(String.self, forKey: .op_selprod_price)
        op_comments = try values.decodeIfPresent(String.self, forKey: .op_comments)
        prod_rating = try values.decodeIfPresent(String.self, forKey: .prod_rating)
        canSubmitFeedback = try values.decodeIfPresent(String.self, forKey: .canSubmitFeedback)
        canReturnOrder = try values.decodeIfPresent(String.self, forKey: .canReturnOrder)
        canExchangeOrder = try values.decodeIfPresent(String.self, forKey: .canExchangeOrder)
        
        canCancelOrder = try values.decodeIfPresent(String.self, forKey: .canCancelOrder)
        op_id = try values.decodeIfPresent(String.self, forKey: .op_id)
        orderstatus_color_code =  try values.decodeIfPresent(String.self, forKey: .orderstatus_color_code)
        op_order_id = try values.decodeIfPresent(String.self, forKey: .op_order_id)
        op_invoice_number = try values.decodeIfPresent(String.self, forKey: .op_invoice_number)
        op_selprod_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_id)
        op_is_batch = try values.decodeIfPresent(String.self, forKey: .op_is_batch)
        op_selprod_user_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_user_id)
        op_selprod_code = try values.decodeIfPresent(String.self, forKey: .op_selprod_code)
        op_batch_selprod_id = try values.decodeIfPresent(String.self, forKey: .op_batch_selprod_id)
        op_qty = try values.decodeIfPresent(String.self, forKey: .op_qty)
        op_unit_price = try values.decodeIfPresent(String.self, forKey: .op_unit_price)
        op_unit_cost = try values.decodeIfPresent(String.self, forKey: .op_unit_cost)
        op_selprod_sku = try values.decodeIfPresent(String.self, forKey: .op_selprod_sku)
        op_commission_charged = try values.decodeIfPresent(String.self, forKey: .op_commission_charged)
        op_commission_percentage = try values.decodeIfPresent(String.self, forKey: .op_commission_percentage)
        op_affiliate_commission_charged = try values.decodeIfPresent(String.self, forKey: .op_affiliate_commission_charged)
        op_affiliate_commission_percentage = try values.decodeIfPresent(String.self, forKey: .op_affiliate_commission_percentage)
        op_selprod_condition = try values.decodeIfPresent(String.self, forKey: .op_selprod_condition)
        op_product_model = try values.decodeIfPresent(String.self, forKey: .op_product_model)
        op_product_type = try values.decodeIfPresent(String.self, forKey: .op_product_type)
        op_product_length = try values.decodeIfPresent(String.self, forKey: .op_product_length)
        op_product_width = try values.decodeIfPresent(String.self, forKey: .op_product_width)
        op_product_height = try values.decodeIfPresent(String.self, forKey: .op_product_height)
        op_product_dimension_unit = try values.decodeIfPresent(String.self, forKey: .op_product_dimension_unit)
        op_product_weight = try values.decodeIfPresent(String.self, forKey: .op_product_weight)
        op_product_weight_unit = try values.decodeIfPresent(String.self, forKey: .op_product_weight_unit)
        op_shop_id = try values.decodeIfPresent(String.self, forKey: .op_shop_id)
        op_shop_owner_name = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_name)
        op_shop_owner_username = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_username)
        op_shop_owner_email = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_email)
        op_shop_owner_phone = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_phone)
        op_sduration_id = try values.decodeIfPresent(String.self, forKey: .op_sduration_id)
        op_status_id = try values.decodeIfPresent(String.self, forKey: .op_status_id)
        op_refund_qty = try values.decodeIfPresent(String.self, forKey: .op_refund_qty)
        op_refund_amount = try values.decodeIfPresent(String.self, forKey: .op_refund_amount)
        op_refund_commission = try values.decodeIfPresent(String.self, forKey: .op_refund_commission)
        op_refund_shipping = try values.decodeIfPresent(String.self, forKey: .op_refund_shipping)
        op_refund_affiliate_commission = try values.decodeIfPresent(String.self, forKey: .op_refund_affiliate_commission)
        op_shipped_date = try values.decodeIfPresent(String.self, forKey: .op_shipped_date)
        op_completion_date = try values.decodeIfPresent(String.self, forKey: .op_completion_date)
        op_sent_review_reminder = try values.decodeIfPresent(String.self, forKey: .op_sent_review_reminder)
        op_review_reminder_count = try values.decodeIfPresent(String.self, forKey: .op_review_reminder_count)
        op_sent_last_reminder = try values.decodeIfPresent(String.self, forKey: .op_sent_last_reminder)
        op_selprod_max_download_times = try values.decodeIfPresent(String.self, forKey: .op_selprod_max_download_times)
        op_selprod_download_validity_in_days = try values.decodeIfPresent(String.self, forKey: .op_selprod_download_validity_in_days)
        op_free_ship_upto = try values.decodeIfPresent(String.self, forKey: .op_free_ship_upto)
        op_actual_shipping_charges = try values.decodeIfPresent(String.self, forKey: .op_actual_shipping_charges)
        oplang_op_id = try values.decodeIfPresent(String.self, forKey: .oplang_op_id)
        oplang_lang_id = try values.decodeIfPresent(String.self, forKey: .oplang_lang_id)
        oplang_order_id = try values.decodeIfPresent(String.self, forKey: .oplang_order_id)
        op_product_name = try values.decodeIfPresent(String.self, forKey: .op_product_name)
        op_selprod_title = try values.decodeIfPresent(String.self, forKey: .op_selprod_title)
        op_selprod_options = try values.decodeIfPresent(String.self, forKey: .op_selprod_options)
        op_brand_name = try values.decodeIfPresent(String.self, forKey: .op_brand_name)
        op_shop_name = try values.decodeIfPresent(String.self, forKey: .op_shop_name)
        op_shipping_duration_name = try values.decodeIfPresent(String.self, forKey: .op_shipping_duration_name)
        op_shipping_durations = try values.decodeIfPresent(String.self, forKey: .op_shipping_durations)
        op_products_dimension_unit_name = try values.decodeIfPresent(String.self, forKey: .op_products_dimension_unit_name)
        op_product_weight_unit_name = try values.decodeIfPresent(String.self, forKey: .op_product_weight_unit_name)
        order_id = try values.decodeIfPresent(String.self, forKey: .order_id)
        order_type = try values.decodeIfPresent(String.self, forKey: .order_type)
        order_user_id = try values.decodeIfPresent(String.self, forKey: .order_user_id)
        order_is_paid = try values.decodeIfPresent(String.self, forKey: .order_is_paid)
        order_status = try values.decodeIfPresent(String.self, forKey: .order_status)
        order_net_amount = try values.decodeIfPresent(String.self, forKey: .order_net_amount)
        order_is_wallet_selected = try values.decodeIfPresent(String.self, forKey: .order_is_wallet_selected)
        order_wallet_amount_charge = try values.decodeIfPresent(String.self, forKey: .order_wallet_amount_charge)
        order_tax_charged = try values.decodeIfPresent(String.self, forKey: .order_tax_charged)
        order_site_commission = try values.decodeIfPresent(String.self, forKey: .order_site_commission)
        order_discount_coupon_code = try values.decodeIfPresent(String.self, forKey: .order_discount_coupon_code)
        order_discount_type = try values.decodeIfPresent(String.self, forKey: .order_discount_type)
        order_discount_value = try values.decodeIfPresent(String.self, forKey: .order_discount_value)
        order_discount_total = try values.decodeIfPresent(String.self, forKey: .order_discount_total)
        order_discount_info = try values.decodeIfPresent(String.self, forKey: .order_discount_info)
        order_volume_discount_total = try values.decodeIfPresent(String.self, forKey: .order_volume_discount_total)
        order_reward_point_used = try values.decodeIfPresent(String.self, forKey: .order_reward_point_used)
        order_reward_point_value = try values.decodeIfPresent(String.self, forKey: .order_reward_point_value)
        order_user_comments = try values.decodeIfPresent(String.self, forKey: .order_user_comments)
        order_admin_comments = try values.decodeIfPresent(String.self, forKey: .order_admin_comments)
        order_language_id = try values.decodeIfPresent(String.self, forKey: .order_language_id)
        order_language_code = try values.decodeIfPresent(String.self, forKey: .order_language_code)
        order_currency_id = try values.decodeIfPresent(String.self, forKey: .order_currency_id)
        order_currency_code = try values.decodeIfPresent(String.self, forKey: .order_currency_code)
        order_currency_value = try values.decodeIfPresent(String.self, forKey: .order_currency_value)
        order_shippingapi_id = try values.decodeIfPresent(String.self, forKey: .order_shippingapi_id)
        order_shippingapi_code = try values.decodeIfPresent(String.self, forKey: .order_shippingapi_code)
        order_pmethod_id = try values.decodeIfPresent(String.self, forKey: .order_pmethod_id)
        order_date_added = try values.decodeIfPresent(String.self, forKey: .order_date_added)
        order_date_updated = try values.decodeIfPresent(String.self, forKey: .order_date_updated)
        order_referrer_user_id = try values.decodeIfPresent(String.self, forKey: .order_referrer_user_id)
        order_referrer_reward_points = try values.decodeIfPresent(String.self, forKey: .order_referrer_reward_points)
        order_referral_reward_points = try values.decodeIfPresent(String.self, forKey: .order_referral_reward_points)
        order_affiliate_user_id = try values.decodeIfPresent(String.self, forKey: .order_affiliate_user_id)
        order_affiliate_total_commission = try values.decodeIfPresent(String.self, forKey: .order_affiliate_total_commission)
        order_cart_data = try values.decodeIfPresent(String.self, forKey: .order_cart_data)
        order_renew = try values.decodeIfPresent(String.self, forKey: .order_renew)
        orderstatus_id = try values.decodeIfPresent(String.self, forKey: .orderstatus_id)
        orderstatus_identifier = try values.decodeIfPresent(String.self, forKey: .orderstatus_identifier)
        orderstatus_type = try values.decodeIfPresent(String.self, forKey: .orderstatus_type)
        orderstatus_priority = try values.decodeIfPresent(String.self, forKey: .orderstatus_priority)
        orderstatus_is_active = try values.decodeIfPresent(String.self, forKey: .orderstatus_is_active)
        orderstatus_is_digital = try values.decodeIfPresent(String.self, forKey: .orderstatus_is_digital)
        orderstatuslang_orderstatus_id = try values.decodeIfPresent(String.self, forKey: .orderstatuslang_orderstatus_id)
        orderstatuslang_lang_id = try values.decodeIfPresent(String.self, forKey: .orderstatuslang_lang_id)
        orderstatus_name = try values.decodeIfPresent(String.self, forKey: .orderstatus_name)
        opsetting_op_id = try values.decodeIfPresent(String.self, forKey: .opsetting_op_id)
        op_commission_include_tax = try values.decodeIfPresent(String.self, forKey: .op_commission_include_tax)
        op_commission_include_shipping = try values.decodeIfPresent(String.self, forKey: .op_commission_include_shipping)
        op_tax_collected_by_seller = try values.decodeIfPresent(String.self, forKey: .op_tax_collected_by_seller)
        pmethod_id = try values.decodeIfPresent(String.self, forKey: .pmethod_id)
        pmethod_identifier = try values.decodeIfPresent(String.self, forKey: .pmethod_identifier)
        pmethod_code = try values.decodeIfPresent(String.self, forKey: .pmethod_code)
        pmethod_active = try values.decodeIfPresent(String.self, forKey: .pmethod_active)
        pmethod_display_order = try values.decodeIfPresent(String.self, forKey: .pmethod_display_order)
        pmethodlang_pmethod_id = try values.decodeIfPresent(String.self, forKey: .pmethodlang_pmethod_id)
        pmethodlang_lang_id = try values.decodeIfPresent(String.self, forKey: .pmethodlang_lang_id)
        pmethod_name = try values.decodeIfPresent(String.self, forKey: .pmethod_name)
        pmethod_description = try values.decodeIfPresent(String.self, forKey: .pmethod_description)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        selprod_user_id = try values.decodeIfPresent(String.self, forKey: .selprod_user_id)
        selprod_product_id = try values.decodeIfPresent(String.self, forKey: .selprod_product_id)
        selprod_code = try values.decodeIfPresent(String.self, forKey: .selprod_code)
        selprod_price = try values.decodeIfPresent(String.self, forKey: .selprod_price)
        selprod_cost = try values.decodeIfPresent(String.self, forKey: .selprod_cost)
        selprod_stock = try values.decodeIfPresent(String.self, forKey: .selprod_stock)
        selprod_min_order_qty = try values.decodeIfPresent(String.self, forKey: .selprod_min_order_qty)
        selprod_subtract_stock = try values.decodeIfPresent(String.self, forKey: .selprod_subtract_stock)
        selprod_track_inventory = try values.decodeIfPresent(String.self, forKey: .selprod_track_inventory)
        selprod_threshold_stock_level = try values.decodeIfPresent(String.self, forKey: .selprod_threshold_stock_level)
        selprod_sku = try values.decodeIfPresent(String.self, forKey: .selprod_sku)
        selprod_condition = try values.decodeIfPresent(String.self, forKey: .selprod_condition)
        selprod_added_on = try values.decodeIfPresent(String.self, forKey: .selprod_added_on)
        selprod_available_from = try values.decodeIfPresent(String.self, forKey: .selprod_available_from)
        selprod_comments = try values.decodeIfPresent(String.self, forKey: .selprod_comments)
        selprod_active = try values.decodeIfPresent(String.self, forKey: .selprod_active)
        selprod_cod_enabled = try values.decodeIfPresent(String.self, forKey: .selprod_cod_enabled)
        selprod_sold_count = try values.decodeIfPresent(String.self, forKey: .selprod_sold_count)
      //  selprod_url_keyword = try values.decodeIfPresent(String.self, forKey: .selprod_url_keyword)
        selprod_max_download_times = try values.decodeIfPresent(String.self, forKey: .selprod_max_download_times)
        selprod_downloadable_link = try values.decodeIfPresent(String.self, forKey: .selprod_downloadable_link)
        selprod_download_validity_in_days = try values.decodeIfPresent(String.self, forKey: .selprod_download_validity_in_days)
        selprod_urlrewrite_id = try values.decodeIfPresent(String.self, forKey: .selprod_urlrewrite_id)
        selprod_deleted = try values.decodeIfPresent(String.self, forKey: .selprod_deleted)
        selprodlang_selprod_id = try values.decodeIfPresent(String.self, forKey: .selprodlang_selprod_id)
        selprodlang_lang_id = try values.decodeIfPresent(String.self, forKey: .selprodlang_lang_id)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        selprod_features = try values.decodeIfPresent(String.self, forKey: .selprod_features)
        selprod_warranty = try values.decodeIfPresent(String.self, forKey: .selprod_warranty)
        selprod_return_policy = try values.decodeIfPresent(String.self, forKey: .selprod_return_policy)
        user_id = try values.decodeIfPresent(String.self, forKey: .user_id)
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        user_phone = try values.decodeIfPresent(String.self, forKey: .user_phone)
        user_dob = try values.decodeIfPresent(String.self, forKey: .user_dob)
        user_profile_info = try values.decodeIfPresent(String.self, forKey: .user_profile_info)
        user_address1 = try values.decodeIfPresent(String.self, forKey: .user_address1)
        user_address2 = try values.decodeIfPresent(String.self, forKey: .user_address2)
        user_zip = try values.decodeIfPresent(String.self, forKey: .user_zip)
        user_country_id = try values.decodeIfPresent(String.self, forKey: .user_country_id)
        user_state_id = try values.decodeIfPresent(String.self, forKey: .user_state_id)
        user_city = try values.decodeIfPresent(String.self, forKey: .user_city)
        user_is_buyer = try values.decodeIfPresent(String.self, forKey: .user_is_buyer)
        user_is_supplier = try values.decodeIfPresent(String.self, forKey: .user_is_supplier)
        user_is_advertiser = try values.decodeIfPresent(String.self, forKey: .user_is_advertiser)
        user_is_affiliate = try values.decodeIfPresent(String.self, forKey: .user_is_affiliate)
        user_is_shipping_company = try values.decodeIfPresent(String.self, forKey: .user_is_shipping_company)
        user_autorenew_subscription = try values.decodeIfPresent(String.self, forKey: .user_autorenew_subscription)
        user_facebook_id = try values.decodeIfPresent(String.self, forKey: .user_facebook_id)
        user_googleplus_id = try values.decodeIfPresent(String.self, forKey: .user_googleplus_id)
        user_fb_access_token = try values.decodeIfPresent(String.self, forKey: .user_fb_access_token)
        user_referral_code = try values.decodeIfPresent(String.self, forKey: .user_referral_code)
        user_referrer_user_id = try values.decodeIfPresent(String.self, forKey: .user_referrer_user_id)
        user_affiliate_referrer_user_id = try values.decodeIfPresent(String.self, forKey: .user_affiliate_referrer_user_id)
        user_preferred_dashboard = try values.decodeIfPresent(String.self, forKey: .user_preferred_dashboard)
        user_regdate = try values.decodeIfPresent(String.self, forKey: .user_regdate)
        user_company = try values.decodeIfPresent(String.self, forKey: .user_company)
        user_products_services = try values.decodeIfPresent(String.self, forKey: .user_products_services)
        user_affiliate_commission = try values.decodeIfPresent(String.self, forKey: .user_affiliate_commission)
        user_registered_initially_for = try values.decodeIfPresent(String.self, forKey: .user_registered_initially_for)
        user_order_tracking_url = try values.decodeIfPresent(String.self, forKey: .user_order_tracking_url)
        user_deleted = try values.decodeIfPresent(String.self, forKey: .user_deleted)
        credential_user_id = try values.decodeIfPresent(String.self, forKey: .credential_user_id)
        credential_username = try values.decodeIfPresent(String.self, forKey: .credential_username)
        credential_email = try values.decodeIfPresent(String.self, forKey: .credential_email)
        credential_password = try values.decodeIfPresent(String.self, forKey: .credential_password)
        credential_active = try values.decodeIfPresent(String.self, forKey: .credential_active)
        credential_verified = try values.decodeIfPresent(String.self, forKey: .credential_verified)
        opcharge_op_id = try values.decodeIfPresent(String.self, forKey: .opcharge_op_id)
        op_other_charges = try values.decodeIfPresent(String.self, forKey: .op_other_charges)
        // charges = try values.decodeIfPresent([Charges].self, forKey: .charges)
        priceDetail = try values.decodeIfPresent([PriceDetail].self, forKey: .priceDetail)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        totalAmount = try values.decodeIfPresent(NetPayable.self, forKey: .totalAmount)
        orderProgress = try values.decodeIfPresent([OrderProgress].self, forKey: .orderProgress)
        reviewsAllowed = try values.decodeIfPresent(String.self, forKey: .reviewsAllowed)
        opshipping_label = try values.decodeIfPresent(String.self, forKey: .opshipping_label)
        plugin_name = try values.decodeIfPresent(String.self, forKey: .plugin_name)
        plugin_code = try values.decodeIfPresent(String.self, forKey: .plugin_code)
        op_shop_owner_phone_dcode = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_phone_dcode)
        user_phone_dcode = try values.decodeIfPresent(String.self, forKey: .user_phone_dcode)
        addr_phone_dcode = try values.decodeIfPresent(String.self, forKey: .addr_phone_dcode)
        opship_tracking_url = try values.decodeIfPresent(String.self, forKey: .opship_tracking_url)
        opshipping_date = try values.decodeIfPresent(String.self, forKey: .opshipping_date)
    }
}

struct Comments : Codable {
    let op_refund_amount : String?
    let op_unit_price : String?
    let order_is_paid : String?
    let op_product_dimension_unit : String?
    let op_shop_owner_name : String?
    let op_product_length : String?
    let opshipping_company_id : String?
    let oshistory_orderstatus_id : String?
    let oshistory_order_payment_status : String?
    let op_product_height : String?
    let op_review_reminder_count : String?
    let opshipping_by_seller_user_id : String?
    let op_shop_owner_email : String?
    let op_refund_affiliate_commission : String?
    let orderstatus_name : String?
    let op_product_type : String?
    let op_selprod_condition : String?
    let op_product_weight_unit : String?
    let op_completion_date : String?
    let scompany_name : String?
    let op_sent_review_reminder : String?
    let op_sent_last_reminder : String?
    let oshistory_customer_notified : String?
    let op_sduration_id : String?
    let op_affiliate_commission_charged : String?
    let op_refund_commission : String?
    let op_shop_owner_username : String?
    let op_selprod_user_id : String?
    let oshistory_id : String?
    let oshistory_comments : String?
    let op_refund_shipping : String?
    let op_selprod_options : String?
    let op_selprod_download_validity_in_days : String?
    let op_product_name : String?
    let op_product_weight : String?
    let op_other_charges : String?
    let op_selprod_sku : String?
    let oshistory_date_added : String?
    let op_product_model : String?
    let oshistory_order_id : String?
    let op_batch_selprod_id : String?
    let op_selprod_code : String?
    let op_is_batch : String?
    let op_shop_owner_phone : String?
    let op_selprod_max_download_times : String?
    let op_status_id : String?
    let op_invoice_number : String?
    let op_commission_charged : String?
    let op_affiliate_commission_percentage : String?
    let op_id : String?
    let op_free_ship_upto : String?
    let op_shipping_duration_name : String?
    let op_shop_id : String?
    let op_qty : String?
    let op_unit_cost : String?
    let op_commission_percentage : String?
    let op_product_width : String?
    let oshistory_op_id : String?
    let op_refund_qty : String?
    let order_shippingapi_name : String?
    let op_selprod_id : String?
    let op_order_id : String?
    let op_actual_shipping_charges : String?
    let op_shipped_date : String?
    let order_language_id : String?
    let op_shop_name : String?
    let oshistory_tracking_number : String?
    let op_brand_name : String?
    let oshistory_courier: String?
    let op_shop_owner_phone_dcode: String?
    
    enum CodingKeys: String, CodingKey {
        
        case op_refund_amount = "op_refund_amount"
        case op_unit_price = "op_unit_price"
        case order_is_paid = "order_is_paid"
        case op_product_dimension_unit = "op_product_dimension_unit"
        case op_shop_owner_name = "op_shop_owner_name"
        case op_product_length = "op_product_length"
        case opshipping_company_id = "opshipping_company_id"
        case oshistory_orderstatus_id = "oshistory_orderstatus_id"
        case oshistory_order_payment_status = "oshistory_order_payment_status"
        case op_product_height = "op_product_height"
        case op_review_reminder_count = "op_review_reminder_count"
        case opshipping_by_seller_user_id = "opshipping_by_seller_user_id"
        case op_shop_owner_email = "op_shop_owner_email"
        case op_refund_affiliate_commission = "op_refund_affiliate_commission"
        case orderstatus_name = "orderstatus_name"
        case op_product_type = "op_product_type"
        case op_selprod_condition = "op_selprod_condition"
        case op_product_weight_unit = "op_product_weight_unit"
        case op_completion_date = "op_completion_date"
        case scompany_name = "scompany_name"
        case op_sent_review_reminder = "op_sent_review_reminder"
        case op_sent_last_reminder = "op_sent_last_reminder"
        case oshistory_customer_notified = "oshistory_customer_notified"
        case op_sduration_id = "op_sduration_id"
        case op_affiliate_commission_charged = "op_affiliate_commission_charged"
        case op_refund_commission = "op_refund_commission"
        case op_shop_owner_username = "op_shop_owner_username"
        case op_selprod_user_id = "op_selprod_user_id"
        case oshistory_id = "oshistory_id"
        case oshistory_comments = "oshistory_comments"
        case op_refund_shipping = "op_refund_shipping"
        case op_selprod_options = "op_selprod_options"
        case op_selprod_download_validity_in_days = "op_selprod_download_validity_in_days"
        case op_product_name = "op_product_name"
        case op_product_weight = "op_product_weight"
        case op_other_charges = "op_other_charges"
        case op_selprod_sku = "op_selprod_sku"
        case oshistory_date_added = "oshistory_date_added"
        case op_product_model = "op_product_model"
        case oshistory_order_id = "oshistory_order_id"
        case op_batch_selprod_id = "op_batch_selprod_id"
        case op_selprod_code = "op_selprod_code"
        case op_is_batch = "op_is_batch"
        case op_shop_owner_phone = "op_shop_owner_phone"
        case op_selprod_max_download_times = "op_selprod_max_download_times"
        case op_status_id = "op_status_id"
        case op_invoice_number = "op_invoice_number"
        case op_commission_charged = "op_commission_charged"
        case op_affiliate_commission_percentage = "op_affiliate_commission_percentage"
        case op_id = "op_id"
        case op_free_ship_upto = "op_free_ship_upto"
        case op_shipping_duration_name = "op_shipping_duration_name"
        case op_shop_id = "op_shop_id"
        case op_qty = "op_qty"
        case op_unit_cost = "op_unit_cost"
        case op_commission_percentage = "op_commission_percentage"
        case op_product_width = "op_product_width"
        case oshistory_op_id = "oshistory_op_id"
        case op_refund_qty = "op_refund_qty"
        case order_shippingapi_name = "order_shippingapi_name"
        case op_selprod_id = "op_selprod_id"
        case op_order_id = "op_order_id"
        case op_actual_shipping_charges = "op_actual_shipping_charges"
        case op_shipped_date = "op_shipped_date"
        case order_language_id = "order_language_id"
        case op_shop_name = "op_shop_name"
        case oshistory_tracking_number = "oshistory_tracking_number"
        case op_brand_name = "op_brand_name"
        case oshistory_courier = "oshistory_courier"
        case op_shop_owner_phone_dcode = "op_shop_owner_phone_dcode"

    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        op_refund_amount = try values.decodeIfPresent(String.self, forKey: .op_refund_amount)
        op_unit_price = try values.decodeIfPresent(String.self, forKey: .op_unit_price)
        order_is_paid = try values.decodeIfPresent(String.self, forKey: .order_is_paid)
        op_product_dimension_unit = try values.decodeIfPresent(String.self, forKey: .op_product_dimension_unit)
        op_shop_owner_name = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_name)
        op_product_length = try values.decodeIfPresent(String.self, forKey: .op_product_length)
        opshipping_company_id = try values.decodeIfPresent(String.self, forKey: .opshipping_company_id)
        oshistory_orderstatus_id = try values.decodeIfPresent(String.self, forKey: .oshistory_orderstatus_id)
        oshistory_order_payment_status = try values.decodeIfPresent(String.self, forKey: .oshistory_order_payment_status)
        op_product_height = try values.decodeIfPresent(String.self, forKey: .op_product_height)
        op_review_reminder_count = try values.decodeIfPresent(String.self, forKey: .op_review_reminder_count)
        opshipping_by_seller_user_id = try values.decodeIfPresent(String.self, forKey: .opshipping_by_seller_user_id)
        op_shop_owner_email = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_email)
        op_refund_affiliate_commission = try values.decodeIfPresent(String.self, forKey: .op_refund_affiliate_commission)
        orderstatus_name = try values.decodeIfPresent(String.self, forKey: .orderstatus_name)
        op_product_type = try values.decodeIfPresent(String.self, forKey: .op_product_type)
        op_selprod_condition = try values.decodeIfPresent(String.self, forKey: .op_selprod_condition)
        op_product_weight_unit = try values.decodeIfPresent(String.self, forKey: .op_product_weight_unit)
        op_completion_date = try values.decodeIfPresent(String.self, forKey: .op_completion_date)
        scompany_name = try values.decodeIfPresent(String.self, forKey: .scompany_name)
        op_sent_review_reminder = try values.decodeIfPresent(String.self, forKey: .op_sent_review_reminder)
        op_sent_last_reminder = try values.decodeIfPresent(String.self, forKey: .op_sent_last_reminder)
        oshistory_customer_notified = try values.decodeIfPresent(String.self, forKey: .oshistory_customer_notified)
        op_sduration_id = try values.decodeIfPresent(String.self, forKey: .op_sduration_id)
        op_affiliate_commission_charged = try values.decodeIfPresent(String.self, forKey: .op_affiliate_commission_charged)
        op_refund_commission = try values.decodeIfPresent(String.self, forKey: .op_refund_commission)
        op_shop_owner_username = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_username)
        op_selprod_user_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_user_id)
        oshistory_id = try values.decodeIfPresent(String.self, forKey: .oshistory_id)
        oshistory_comments = try values.decodeIfPresent(String.self, forKey: .oshistory_comments)
        op_refund_shipping = try values.decodeIfPresent(String.self, forKey: .op_refund_shipping)
        op_selprod_options = try values.decodeIfPresent(String.self, forKey: .op_selprod_options)
        op_selprod_download_validity_in_days = try values.decodeIfPresent(String.self, forKey: .op_selprod_download_validity_in_days)
        op_product_name = try values.decodeIfPresent(String.self, forKey: .op_product_name)
        op_product_weight = try values.decodeIfPresent(String.self, forKey: .op_product_weight)
        op_other_charges = try values.decodeIfPresent(String.self, forKey: .op_other_charges)
        op_selprod_sku = try values.decodeIfPresent(String.self, forKey: .op_selprod_sku)
        oshistory_date_added = try values.decodeIfPresent(String.self, forKey: .oshistory_date_added)
        op_product_model = try values.decodeIfPresent(String.self, forKey: .op_product_model)
        oshistory_order_id = try values.decodeIfPresent(String.self, forKey: .oshistory_order_id)
        op_batch_selprod_id = try values.decodeIfPresent(String.self, forKey: .op_batch_selprod_id)
        op_selprod_code = try values.decodeIfPresent(String.self, forKey: .op_selprod_code)
        op_is_batch = try values.decodeIfPresent(String.self, forKey: .op_is_batch)
        op_shop_owner_phone = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_phone)
        op_selprod_max_download_times = try values.decodeIfPresent(String.self, forKey: .op_selprod_max_download_times)
        op_status_id = try values.decodeIfPresent(String.self, forKey: .op_status_id)
        op_invoice_number = try values.decodeIfPresent(String.self, forKey: .op_invoice_number)
        op_commission_charged = try values.decodeIfPresent(String.self, forKey: .op_commission_charged)
        op_affiliate_commission_percentage = try values.decodeIfPresent(String.self, forKey: .op_affiliate_commission_percentage)
        op_id = try values.decodeIfPresent(String.self, forKey: .op_id)
        op_free_ship_upto = try values.decodeIfPresent(String.self, forKey: .op_free_ship_upto)
        op_shipping_duration_name = try values.decodeIfPresent(String.self, forKey: .op_shipping_duration_name)
        op_shop_id = try values.decodeIfPresent(String.self, forKey: .op_shop_id)
        op_qty = try values.decodeIfPresent(String.self, forKey: .op_qty)
        op_unit_cost = try values.decodeIfPresent(String.self, forKey: .op_unit_cost)
        op_commission_percentage = try values.decodeIfPresent(String.self, forKey: .op_commission_percentage)
        op_product_width = try values.decodeIfPresent(String.self, forKey: .op_product_width)
        oshistory_op_id = try values.decodeIfPresent(String.self, forKey: .oshistory_op_id)
        op_refund_qty = try values.decodeIfPresent(String.self, forKey: .op_refund_qty)
        order_shippingapi_name = try values.decodeIfPresent(String.self, forKey: .order_shippingapi_name)
        op_selprod_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_id)
        op_order_id = try values.decodeIfPresent(String.self, forKey: .op_order_id)
        op_actual_shipping_charges = try values.decodeIfPresent(String.self, forKey: .op_actual_shipping_charges)
        op_shipped_date = try values.decodeIfPresent(String.self, forKey: .op_shipped_date)
        order_language_id = try values.decodeIfPresent(String.self, forKey: .order_language_id)
        op_shop_name = try values.decodeIfPresent(String.self, forKey: .op_shop_name)
        oshistory_tracking_number = try values.decodeIfPresent(String.self, forKey: .oshistory_tracking_number)
        op_brand_name = try values.decodeIfPresent(String.self, forKey: .op_brand_name)
        oshistory_courier = try values.decodeIfPresent(String.self, forKey: .oshistory_courier)
        op_shop_owner_phone_dcode = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_phone_dcode)
    }
    
}
