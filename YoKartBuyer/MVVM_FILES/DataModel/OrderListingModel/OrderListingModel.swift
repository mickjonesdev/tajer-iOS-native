//
//  OrderListingModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/16/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation



//MARK:- Order List Parsing
extension PostVM {
    func parseOdersListData(responseDict : ResponseJSON){
        var orderResponse : OrderListDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                orderResponse = try JSONDecoder().decode(OrderListDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
         orderListResponse = orderResponse
    }
}


struct OrderListDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let orders : [OrdersListModel]?
    let orderStatuses : [OrderStatuses]?
    let page : String?
    let pageCount : String?
    let recordCount : String?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case orders = "orders"
        case page = "page"
        case pageCount = "pageCount"
        case recordCount = "recordCount" //
        case orderStatuses = "orderStatuses"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        orders = try values.decodeIfPresent([OrdersListModel].self, forKey: .orders)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        orderStatuses = try values.decodeIfPresent([OrderStatuses].self, forKey: .orderStatuses)
    }
    
}

struct OrdersListModel : Codable {
    let selprod_product_id : String?
    let order_id : String?
    let order_user_id : String?
    let order_date_added : String?
    let order_net_amount : String?
    let op_invoice_number : String?
    let totOrders : String?
    let op_selprod_id : String?
    let op_selprod_title : String?
    let op_product_name : String?
    let op_id : String?
    let op_other_charges : String?
    let op_unit_price : String?
    let op_qty : String?
    let op_selprod_options : String?
    let op_brand_name : String?
    let op_shop_name : String?
    let op_status_id : String?
    let op_product_type : String?
    let orderstatus_name : String?
    let order_pmethod_id : String?
    let order_status : String?
    let pmethod_name : String?
    let return_request : String?
    let cancel_request : String?
    let charges : [OrderCharges]?
    let product_image_url : String?
    let orderstatus_color_code : String?
    
    enum CodingKeys: String, CodingKey {
        
        case selprod_product_id = "selprod_product_id"
        case order_id = "order_id"
        case order_user_id = "order_user_id"
        case order_date_added = "order_date_added"
        case order_net_amount = "order_net_amount"
        case op_invoice_number = "op_invoice_number"
        case totOrders = "totOrders"
        case op_selprod_id = "op_selprod_id"
        case op_selprod_title = "op_selprod_title"
        case op_product_name = "op_product_name"
        case op_id = "op_id"
        case op_other_charges = "op_other_charges"
        case op_unit_price = "op_unit_price"
        case op_qty = "op_qty"
        case op_selprod_options = "op_selprod_options"
        case op_brand_name = "op_brand_name"
        case op_shop_name = "op_shop_name"
        case op_status_id = "op_status_id"
        case op_product_type = "op_product_type"
        case orderstatus_name = "orderstatus_name"
        case order_pmethod_id = "order_pmethod_id"
        case order_status = "order_status"
        case pmethod_name = "pmethod_name"
        case return_request = "return_request"
        case cancel_request = "cancel_request"
        case charges = "charges"
        case product_image_url = "product_image_url"
        case orderstatus_color_code = "orderstatus_color_code"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        selprod_product_id = try values.decodeIfPresent(String.self, forKey: .selprod_product_id)
        order_id = try values.decodeIfPresent(String.self, forKey: .order_id)
        order_user_id = try values.decodeIfPresent(String.self, forKey: .order_user_id)
        order_date_added = try values.decodeIfPresent(String.self, forKey: .order_date_added)
        order_net_amount = try values.decodeIfPresent(String.self, forKey: .order_net_amount)
        op_invoice_number = try values.decodeIfPresent(String.self, forKey: .op_invoice_number)
        totOrders = try values.decodeIfPresent(String.self, forKey: .totOrders)
        op_selprod_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_id)
        op_selprod_title = try values.decodeIfPresent(String.self, forKey: .op_selprod_title)
        op_product_name = try values.decodeIfPresent(String.self, forKey: .op_product_name)
        op_id = try values.decodeIfPresent(String.self, forKey: .op_id)
        op_other_charges = try values.decodeIfPresent(String.self, forKey: .op_other_charges)
        op_unit_price = try values.decodeIfPresent(String.self, forKey: .op_unit_price)
        op_qty = try values.decodeIfPresent(String.self, forKey: .op_qty)
        op_selprod_options = try values.decodeIfPresent(String.self, forKey: .op_selprod_options)
        op_brand_name = try values.decodeIfPresent(String.self, forKey: .op_brand_name)
        op_shop_name = try values.decodeIfPresent(String.self, forKey: .op_shop_name)
        op_status_id = try values.decodeIfPresent(String.self, forKey: .op_status_id)
        op_product_type = try values.decodeIfPresent(String.self, forKey: .op_product_type)
        orderstatus_name = try values.decodeIfPresent(String.self, forKey: .orderstatus_name)
        order_pmethod_id = try values.decodeIfPresent(String.self, forKey: .order_pmethod_id)
        order_status = try values.decodeIfPresent(String.self, forKey: .order_status)
        pmethod_name = try values.decodeIfPresent(String.self, forKey: .pmethod_name)
        return_request = try values.decodeIfPresent(String.self, forKey: .return_request)
        cancel_request = try values.decodeIfPresent(String.self, forKey: .cancel_request)
        charges = try values.decodeIfPresent([OrderCharges].self, forKey: .charges)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        orderstatus_color_code = try values.decodeIfPresent(String.self, forKey: .orderstatus_color_code)
    }
    
}

struct OrderCharges : Codable {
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


struct OrderStatuses : Codable {
    var orderstatus_name : String?
    var orderstatus_id : String?
    
    init() {
        
    }

    enum CodingKeys: String, CodingKey {

        case orderstatus_name = "orderstatus_name"
        case orderstatus_id = "orderstatus_id"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        orderstatus_name = try values.decodeIfPresent(String.self, forKey: .orderstatus_name)
        orderstatus_id = try values.decodeIfPresent(String.self, forKey: .orderstatus_id)
    }

}
