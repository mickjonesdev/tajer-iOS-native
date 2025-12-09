//
//  ReturnRequestDetailModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension PostVM {
    //MARK:- Product Autocomplete List Parsing
    func returnOrderDetail(responseDict : ResponseJSON){
        var requestData : OrderReturnDetailModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(OrderReturnDetailModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        orderReturnDetails = requestData
    }
}

struct OrderReturnDetailModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let canEscalateRequest : String?
    let canWithdrawRequest : String?
    let request : RequestDetails?
    let vendorReturnAddress : VendorReturnAddress?
    //let returnRequestTypeArr : ReturnRequestTypeArr?
    let requestRequestStatusArr : [String]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case canEscalateRequest = "canEscalateRequest"
        case canWithdrawRequest = "canWithdrawRequest"
        case request = "request"
        case vendorReturnAddress = "vendorReturnAddress"
       // case returnRequestTypeArr = "returnRequestTypeArr"
        case requestRequestStatusArr = "requestRequestStatusArr"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        canEscalateRequest = try values.decodeIfPresent(String.self, forKey: .canEscalateRequest)
        canWithdrawRequest = try values.decodeIfPresent(String.self, forKey: .canWithdrawRequest)
        request = try values.decodeIfPresent(RequestDetails.self, forKey: .request)
        vendorReturnAddress = try values.decodeIfPresent(VendorReturnAddress.self, forKey: .vendorReturnAddress)
       // returnRequestTypeArr = try values.decodeIfPresent(ReturnRequestTypeArr.self, forKey: .returnRequestTypeArr)
        requestRequestStatusArr = try values.decodeIfPresent([String].self, forKey: .requestRequestStatusArr)
    }
    
}

struct VendorReturnAddress : Codable {
    let uralang_user_id : String?
    let uralang_lang_id : String?
    let ura_name : String?
    let ura_city : String?
    let ura_address_line_1 : String?
    let ura_address_line_2 : String?
    let country_name : String?
    let state_name : String?
    let ura_user_id : String?
    let ura_state_id : String?
    let ura_country_id : String?
    let ura_zip : String?
    let ura_phone : String?
    let ura_phone_dcode: String?
    
    enum CodingKeys: String, CodingKey {
        
        case uralang_user_id = "uralang_user_id"
        case uralang_lang_id = "uralang_lang_id"
        case ura_name = "ura_name"
        case ura_city = "ura_city"
        case ura_address_line_1 = "ura_address_line_1"
        case ura_address_line_2 = "ura_address_line_2"
        case country_name = "country_name"
        case state_name = "state_name"
        case ura_user_id = "ura_user_id"
        case ura_state_id = "ura_state_id"
        case ura_country_id = "ura_country_id"
        case ura_zip = "ura_zip"
        case ura_phone = "ura_phone"
        case ura_phone_dcode = "ura_phone_dcode"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        uralang_user_id = try values.decodeIfPresent(String.self, forKey: .uralang_user_id)
        uralang_lang_id = try values.decodeIfPresent(String.self, forKey: .uralang_lang_id)
        ura_name = try values.decodeIfPresent(String.self, forKey: .ura_name)
        ura_city = try values.decodeIfPresent(String.self, forKey: .ura_city)
        ura_address_line_1 = try values.decodeIfPresent(String.self, forKey: .ura_address_line_1)
        ura_address_line_2 = try values.decodeIfPresent(String.self, forKey: .ura_address_line_2)
        country_name = try values.decodeIfPresent(String.self, forKey: .country_name)
        state_name = try values.decodeIfPresent(String.self, forKey: .state_name)
        ura_user_id = try values.decodeIfPresent(String.self, forKey: .ura_user_id)
        ura_state_id = try values.decodeIfPresent(String.self, forKey: .ura_state_id)
        ura_country_id = try values.decodeIfPresent(String.self, forKey: .ura_country_id)
        ura_zip = try values.decodeIfPresent(String.self, forKey: .ura_zip)
        ura_phone = try values.decodeIfPresent(String.self, forKey: .ura_phone)
        ura_phone_dcode = try values.decodeIfPresent(String.self, forKey: .ura_phone_dcode)
    }
}

struct RequestDetails : Codable {
    let orrequest_id : String?
    let orrequest_op_id : String?
    let orrequest_user_id : String?
    let orrequest_qty : String?
    let orrequest_type : String?
    let orrequest_date : String?
    let orrequest_status : String?
    let orrequest_reference : String?
    let op_invoice_number : String?
    let op_selprod_title : String?
    let op_product_name : String?
    let op_brand_name : String?
    let op_selprod_options : String?
    let op_selprod_sku : String?
    let op_product_model : String?
    let op_qty : String?
    let op_unit_price : String?
    let op_selprod_user_id : String?
    let orreason_title : String?
    let op_shop_id : String?
    let op_shop_name : String?
    let op_shop_owner_name : String?
    let order_tax_charged : String?
    let op_other_charges : String?
    let op_refund_amount : String?
    let op_commission_percentage : String?
    let op_affiliate_commission_percentage : String?
    let op_commission_include_tax : String?
    let op_commission_include_shipping : String?
    let op_free_ship_upto : String?
    let op_actual_shipping_charges : String?
    let charges : [Charges]?
    let orRequestTypeTitle : String?
    let orRequestStatusTitle : String?
    let attachmentFile : String?
    
    
    
    enum CodingKeys: String, CodingKey {
        case attachmentFile = "attachmentFile"
        case orrequest_id = "orrequest_id"
        case orrequest_op_id = "orrequest_op_id"
        case orrequest_user_id = "orrequest_user_id"
        case orrequest_qty = "orrequest_qty"
        case orrequest_type = "orrequest_type"
        case orrequest_date = "orrequest_date"
        case orrequest_status = "orrequest_status"
        case orrequest_reference = "orrequest_reference"
        case op_invoice_number = "op_invoice_number"
        case op_selprod_title = "op_selprod_title"
        case op_product_name = "op_product_name"
        case op_brand_name = "op_brand_name"
        case op_selprod_options = "op_selprod_options"
        case op_selprod_sku = "op_selprod_sku"
        case op_product_model = "op_product_model"
        case op_qty = "op_qty"
        case op_unit_price = "op_unit_price"
        case op_selprod_user_id = "op_selprod_user_id"
        case orreason_title = "orreason_title"
        case op_shop_id = "op_shop_id"
        case op_shop_name = "op_shop_name"
        case op_shop_owner_name = "op_shop_owner_name"
        case order_tax_charged = "order_tax_charged"
        case op_other_charges = "op_other_charges"
        case op_refund_amount = "op_refund_amount"
        case op_commission_percentage = "op_commission_percentage"
        case op_affiliate_commission_percentage = "op_affiliate_commission_percentage"
        case op_commission_include_tax = "op_commission_include_tax"
        case op_commission_include_shipping = "op_commission_include_shipping"
        case op_free_ship_upto = "op_free_ship_upto"
        case op_actual_shipping_charges = "op_actual_shipping_charges"
        case charges = "charges"
        case orRequestTypeTitle = "orRequestTypeTitle"
        case orRequestStatusTitle = "orRequestStatusTitle"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        orrequest_id = try values.decodeIfPresent(String.self, forKey: .orrequest_id)
        orrequest_op_id = try values.decodeIfPresent(String.self, forKey: .orrequest_op_id)
        orrequest_user_id = try values.decodeIfPresent(String.self, forKey: .orrequest_user_id)
        orrequest_qty = try values.decodeIfPresent(String.self, forKey: .orrequest_qty)
        orrequest_type = try values.decodeIfPresent(String.self, forKey: .orrequest_type)
        orrequest_date = try values.decodeIfPresent(String.self, forKey: .orrequest_date)
        orrequest_status = try values.decodeIfPresent(String.self, forKey: .orrequest_status)
        orrequest_reference = try values.decodeIfPresent(String.self, forKey: .orrequest_reference)
        op_invoice_number = try values.decodeIfPresent(String.self, forKey: .op_invoice_number)
        op_selprod_title = try values.decodeIfPresent(String.self, forKey: .op_selprod_title)
        op_product_name = try values.decodeIfPresent(String.self, forKey: .op_product_name)
        op_brand_name = try values.decodeIfPresent(String.self, forKey: .op_brand_name)
        op_selprod_options = try values.decodeIfPresent(String.self, forKey: .op_selprod_options)
        op_selprod_sku = try values.decodeIfPresent(String.self, forKey: .op_selprod_sku)
        op_product_model = try values.decodeIfPresent(String.self, forKey: .op_product_model)
        op_qty = try values.decodeIfPresent(String.self, forKey: .op_qty)
        op_unit_price = try values.decodeIfPresent(String.self, forKey: .op_unit_price)
        op_selprod_user_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_user_id)
        orreason_title = try values.decodeIfPresent(String.self, forKey: .orreason_title)
        op_shop_id = try values.decodeIfPresent(String.self, forKey: .op_shop_id)
        op_shop_name = try values.decodeIfPresent(String.self, forKey: .op_shop_name)
        op_shop_owner_name = try values.decodeIfPresent(String.self, forKey: .op_shop_owner_name)
        order_tax_charged = try values.decodeIfPresent(String.self, forKey: .order_tax_charged)
        op_other_charges = try values.decodeIfPresent(String.self, forKey: .op_other_charges)
        op_refund_amount = try values.decodeIfPresent(String.self, forKey: .op_refund_amount)
        op_commission_percentage = try values.decodeIfPresent(String.self, forKey: .op_commission_percentage)
        op_affiliate_commission_percentage = try values.decodeIfPresent(String.self, forKey: .op_affiliate_commission_percentage)
        op_commission_include_tax = try values.decodeIfPresent(String.self, forKey: .op_commission_include_tax)
        op_commission_include_shipping = try values.decodeIfPresent(String.self, forKey: .op_commission_include_shipping)
        op_free_ship_upto = try values.decodeIfPresent(String.self, forKey: .op_free_ship_upto)
        op_actual_shipping_charges = try values.decodeIfPresent(String.self, forKey: .op_actual_shipping_charges)
        charges = try values.decodeIfPresent([Charges].self, forKey: .charges)
        orRequestTypeTitle = try values.decodeIfPresent(String.self, forKey: .orRequestTypeTitle)
        orRequestStatusTitle = try values.decodeIfPresent(String.self, forKey: .orRequestStatusTitle)
        attachmentFile = try values.decodeIfPresent(String.self, forKey: .attachmentFile)
    }
    
}
