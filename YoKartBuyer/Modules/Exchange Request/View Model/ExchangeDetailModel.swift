//
//  ExchangeDetailModel.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 25/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import Foundation
extension PostVM {

func exchangeOrderDetail(responseDict : ResponseJSON){
    var exchangeDetailsData : ExchangeOrderDetailsData?
    if let responseData = try? responseDict["data"].rawData() {
        do {
            exchangeDetailsData = try JSONDecoder().decode(ExchangeOrderDetailsData.self, from: responseData)
        } catch let error {
            print(error)
        }
    }
    orderExchangeDetails = exchangeDetailsData
  }
}


struct ExchangeOrderDetailsData: Codable {
    let currencySymbol: String
    let totalFavItems: String
    let totalUnreadMsgs: String
    let totalUnreadNotifs: String
    let cartItemsCount: String
    let canRequestWithdrawal: String?
    let exchangeRequest: ExchangeOrderRequest
    let vendorReturnAddr: VendorReturnDetails
    let requestStatusList: [String]
    
    enum CodingKeys: String, CodingKey {
        case currencySymbol = "currencySymbol"
        case totalFavItems = "totalFavouriteItems"
        case totalUnreadMsgs = "totalUnreadMessageCount"
        case totalUnreadNotifs = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case canRequestWithdrawal = "canWithdrawRequest"
        case exchangeRequest = "request"
        case vendorReturnAddr = "vendorReturnAddress"
        case requestStatusList = "requestRequestStatusArr"
    }
}

// ExchangeOrderRequest Model
struct ExchangeOrderRequest: Codable {
    let requestId: String
    let requestOpId: String
    let userId: String
    let requestQty: String
    let requestDate: String
    let requestStatus: String
    let requestReference: String
    let invoiceNumber: String
    let selectedProductTitle: String
    let productName: String
    let brandName: String
    let selectedProductOptions: String
    let selectedProductSku: String
    let productModel: String
    let productQty: String
    let unitPrice: String
    let selectedProductUserId: String
    let reasonTitle: String
    let shopId: String
    let shopName: String
    let shopOwnerName: String
    let orderTax: String
    let additionalCharges: String
    let refundAmount: String
    let commissionPercentage: String
    let affiliateCommissionPercentage: String
    let commissionIncludesTax: String
    let commissionIncludesShipping: String
    let freeShippingLimit: String
    let actualShippingCharges: String
    let roundingAmount: String
    let selectedProductId: String
    let productId: String
    let shippingBySellerUserId: String
    let taxAfterDiscount: String
    let requestStatusTitle: String
    let attachmentUrl: String
    
    enum CodingKeys: String, CodingKey {
        case requestId = "oerequest_id"
        case requestOpId = "oerequest_op_id"
        case userId = "oerequest_user_id"
        case requestQty = "oerequest_qty"
        case requestDate = "oerequest_date"
        case requestStatus = "oerequest_status"
        case requestReference = "oerequest_reference"
        case invoiceNumber = "op_invoice_number"
        case selectedProductTitle = "op_selprod_title"
        case productName = "op_product_name"
        case brandName = "op_brand_name"
        case selectedProductOptions = "op_selprod_options"
        case selectedProductSku = "op_selprod_sku"
        case productModel = "op_product_model"
        case productQty = "op_qty"
        case unitPrice = "op_unit_price"
        case selectedProductUserId = "op_selprod_user_id"
        case reasonTitle = "orreason_title"
        case shopId = "op_shop_id"
        case shopName = "op_shop_name"
        case shopOwnerName = "op_shop_owner_name"
        case orderTax = "order_tax_charged"
        case additionalCharges = "op_other_charges"
        case refundAmount = "op_refund_amount"
        case commissionPercentage = "op_commission_percentage"
        case affiliateCommissionPercentage = "op_affiliate_commission_percentage"
        case commissionIncludesTax = "op_commission_include_tax"
        case commissionIncludesShipping = "op_commission_include_shipping"
        case freeShippingLimit = "op_free_ship_upto"
        case actualShippingCharges = "op_actual_shipping_charges"
        case roundingAmount = "op_rounding_off"
        case selectedProductId = "op_selprod_id"
        case productId = "selprod_product_id"
        case shippingBySellerUserId = "opshipping_by_seller_user_id"
        case taxAfterDiscount = "op_tax_after_discount"
        case requestStatusTitle = "orRequestStatusTitle"
        case attachmentUrl = "attachmentFile"
    }
}

// VendorReturnDetails Model
struct VendorReturnDetails: Codable {
    let userLangId: String?
    let langId: String?
    let returnName: String?
    let city: String?
    let addressLine1: String?
    let addressLine2: String?
    let country: String?
    let countryCode: String?
    let state: String?
    let stateCode: String?
    let userId: String?
    let stateId: String?
    let countryId: String?
    let zipCode: String?
    let phoneCode: String?
    let phoneNumber: String?

    enum CodingKeys: String, CodingKey {
        case userLangId = "uralang_user_id"
        case langId = "uralang_lang_id"
        case returnName = "ura_name"
        case city = "ura_city"
        case addressLine1 = "ura_address_line_1"
        case addressLine2 = "ura_address_line_2"
        case country = "country_name"
        case countryCode = "country_code"
        case state = "state_name"
        case stateCode = "state_code"
        case userId = "ura_user_id"
        case stateId = "ura_state_id"
        case countryId = "ura_country_id"
        case zipCode = "ura_zip"
        case phoneCode = "ura_phone_dcode"
        case phoneNumber = "ura_phone"
    }
}
