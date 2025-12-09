//
//  RequestModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation


extension PostVM {
    //MARK:- Cancel Request List Parsing
    func cancelRequestData(responseDict : ResponseJSON){
        var requestData : RequestModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(RequestModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        cancelRequestList = requestData
    }
    
    //MARK:- Retuen Request List Parsing
    func returnRequestData(responseDict : ResponseJSON){
        var requestData : ReturnOrderModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(ReturnOrderModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        returnRequestList = requestData
    }
    
    //MARK:- Retuen Exchange List Parsing
    //func exchangeRequestData(responseDict : ResponseJSON){
    //    var requestData : ExchangeOrderModel?
    //    if let responseData = try? responseDict["data"].rawData() {
    //        do {
    //            requestData = try JSONDecoder().decode(ExchangeOrderModel.self, from: responseData)
    //        } catch let error {
    //            print(error)
    //        }
    //    }
    //    exchangeRequestList = requestData
    //    }
    //
    //}
    
    func exchangeRequestData(responseDict: ResponseJSON) {
        var requestData: ExchangeOrderModel?
        
        // Safe handling of raw data extraction
        guard let responseData = try? responseDict["data"].rawData() else {
            print("Error: Could not extract 'data' from response")
            return
        }
        
        // Decode the data
        do {
            requestData = try JSONDecoder().decode(ExchangeOrderModel.self, from: responseData)
            print("Decoded data successfully: \(String(describing: requestData))") // Log decoded data
        } catch let error {
            print("Decoding error: \(error.localizedDescription)")
            return
        }
        
        // Update the exchangeRequestList if decoding is successful
        exchangeRequestList = requestData
    }
}
struct ExchangeOrderModel: Codable {

    let requests: [ExchangeRequestsModel]?


    enum CodingKeys: String, CodingKey {

        case requests

    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)

        requests = try values.decodeIfPresent([ExchangeRequestsModel].self, forKey: .requests)

    }
}

struct ExchangeRequestsModel: Codable {
    let requestReason: String?
    let orrequestId: String?
    let statusName: String?
    let productImageURL: String?
    let oerequestDate: String?
    let opSelprodTitle: String?
    let opInvoiceNumber: String?

    enum CodingKeys: String, CodingKey {
        case orrequestId = "oerequest_id"
        case statusName = "statusName"
        case productImageURL = "product_image_url"
        case oerequestDate = "oerequest_date"
        case opSelprodTitle = "op_selprod_title"
        case opInvoiceNumber = "op_invoice_number"
        case requestReason = "requestReason"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        requestReason = try values.decodeIfPresent(String.self, forKey: .requestReason)
        orrequestId = try values.decodeIfPresent(String.self, forKey: .orrequestId)
        statusName = try values.decodeIfPresent(String.self, forKey: .statusName)
        productImageURL = try values.decodeIfPresent(String.self, forKey: .productImageURL)
        oerequestDate = try values.decodeIfPresent(String.self, forKey: .oerequestDate)
        opSelprodTitle = try values.decodeIfPresent(String.self, forKey: .opSelprodTitle)
        opInvoiceNumber = try values.decodeIfPresent(String.self, forKey: .opInvoiceNumber)
    }
}



struct ReturnOrderModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let requests : [RetuenrequestsModel]?
    let page : String?
    let pageCount : String?
    let recordCount : String?
   // let returnRequestTypeArr : ReturnRequestTypeArr?
//    let orderReturnRequestStatusArr : [String]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case requests = "requests"
        case page = "page"
        case pageCount = "pageCount"
        case recordCount = "recordCount"
       // case returnRequestTypeArr = "returnRequestTypeArr"
        //case orderReturnRequestStatusArr = "OrderReturnRequestStatusArr"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        requests = try values.decodeIfPresent([RetuenrequestsModel].self, forKey: .requests)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        //returnRequestTypeArr = try values.decodeIfPresent(ReturnRequestTypeArr.self, forKey: .returnRequestTypeArr)
        //orderReturnRequestStatusArr = try values.decodeIfPresent([String].self, forKey: .orderReturnRequestStatusArr)
    }
    
}

struct RetuenrequestsModel : Codable {
    let orrequest_id : String?
    let orrequest_user_id : String?
    let orrequest_qty : String?
    let orrequest_type : String?
    let orrequest_reference : String?
    let orrequest_date : String?
    let orrequest_status : String?
    let op_invoice_number : String?
    let op_selprod_title : String?
    let op_product_name : String?
    let op_brand_name : String?
    let op_selprod_options : String?
    let op_selprod_sku : String?
    let op_product_model : String?
    let op_id : String?
    let op_is_batch : String?
    let op_selprod_id : String?
    let order_id : String?
    let selprod_product_id : String?
    let selprod_title : String?
    let statusName : String?
    let product_image_url : String?
    let requestReason : String?
    
    enum CodingKeys: String, CodingKey {
        
        case orrequest_id = "orrequest_id"
        case orrequest_user_id = "orrequest_user_id"
        case orrequest_qty = "orrequest_qty"
        case orrequest_type = "orrequest_type"
        case orrequest_reference = "orrequest_reference"
        case orrequest_date = "orrequest_date"
        case orrequest_status = "orrequest_status"
        case op_invoice_number = "op_invoice_number"
        case op_selprod_title = "op_selprod_title"
        case op_product_name = "op_product_name"
        case op_brand_name = "op_brand_name"
        case op_selprod_options = "op_selprod_options"
        case op_selprod_sku = "op_selprod_sku"
        case op_product_model = "op_product_model"
        case op_id = "op_id"
        case op_is_batch = "op_is_batch"
        case op_selprod_id = "op_selprod_id"
        case order_id = "order_id"
        case selprod_product_id = "selprod_product_id"
        case selprod_title = "selprod_title"
        case statusName = "statusName"
        case product_image_url = "product_image_url"
        case requestReason = "requestReason"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        orrequest_id = try values.decodeIfPresent(String.self, forKey: .orrequest_id)
        orrequest_user_id = try values.decodeIfPresent(String.self, forKey: .orrequest_user_id)
        orrequest_qty = try values.decodeIfPresent(String.self, forKey: .orrequest_qty)
        orrequest_type = try values.decodeIfPresent(String.self, forKey: .orrequest_type)
        orrequest_reference = try values.decodeIfPresent(String.self, forKey: .orrequest_reference)
        orrequest_date = try values.decodeIfPresent(String.self, forKey: .orrequest_date)
        orrequest_status = try values.decodeIfPresent(String.self, forKey: .orrequest_status)
        op_invoice_number = try values.decodeIfPresent(String.self, forKey: .op_invoice_number)
        op_selprod_title = try values.decodeIfPresent(String.self, forKey: .op_selprod_title)
        op_product_name = try values.decodeIfPresent(String.self, forKey: .op_product_name)
        op_brand_name = try values.decodeIfPresent(String.self, forKey: .op_brand_name)
        op_selprod_options = try values.decodeIfPresent(String.self, forKey: .op_selprod_options)
        op_selprod_sku = try values.decodeIfPresent(String.self, forKey: .op_selprod_sku)
        op_product_model = try values.decodeIfPresent(String.self, forKey: .op_product_model)
        op_id = try values.decodeIfPresent(String.self, forKey: .op_id)
        op_is_batch = try values.decodeIfPresent(String.self, forKey: .op_is_batch)
        op_selprod_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_id)
        order_id = try values.decodeIfPresent(String.self, forKey: .order_id)
        selprod_product_id = try values.decodeIfPresent(String.self, forKey: .selprod_product_id)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        statusName = try values.decodeIfPresent(String.self, forKey: .statusName)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        requestReason = try values.decodeIfPresent(String.self, forKey: .requestReason)
    }
    
}



struct RequestModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let requests : [Requests]?
    let page : String?
    let pageCount : String?
    let recordCount : String?
  //  let orderCancelRequestStatusArr : [String]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case requests = "requests"
        case page = "page"
        case pageCount = "pageCount"
        case recordCount = "recordCount"
        //case orderCancelRequestStatusArr = "OrderCancelRequestStatusArr"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        requests = try values.decodeIfPresent([Requests].self, forKey: .requests)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
       // orderCancelRequestStatusArr = try values.decodeIfPresent([String].self, forKey: .orderCancelRequestStatusArr)
    }
    
}

struct Requests : Codable {
    let ocrequest_id : String?
    let ocrequest_date : String?
    let ocrequest_status : String?
    let order_id : String?
    let op_invoice_number : String?
    let ocreason_title : String?
    let ocrequest_message : String?
    let op_id : String?
    let op_is_batch : String?
    let op_selprod_id : String?
    let op_selprod_title : String?
    let selprod_product_id : String?
    let selprod_title : String?
    let statusName : String?
    let product_image_url : String?
    
    enum CodingKeys: String, CodingKey {
        
        case ocrequest_id = "ocrequest_id"
        case ocrequest_date = "ocrequest_date"
        case ocrequest_status = "ocrequest_status"
        case order_id = "order_id"
        case op_invoice_number = "op_invoice_number"
        case ocreason_title = "ocreason_title"
        case ocrequest_message = "ocrequest_message"
        case op_id = "op_id"
        case op_is_batch = "op_is_batch"
        case op_selprod_id = "op_selprod_id"
        case op_selprod_title = "op_selprod_title"
        case selprod_product_id = "selprod_product_id"
        case selprod_title = "selprod_title"
        case statusName = "statusName"
        case product_image_url = "product_image_url"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        ocrequest_id = try values.decodeIfPresent(String.self, forKey: .ocrequest_id)
        ocrequest_date = try values.decodeIfPresent(String.self, forKey: .ocrequest_date)
        ocrequest_status = try values.decodeIfPresent(String.self, forKey: .ocrequest_status)
        order_id = try values.decodeIfPresent(String.self, forKey: .order_id)
        op_invoice_number = try values.decodeIfPresent(String.self, forKey: .op_invoice_number)
        ocreason_title = try values.decodeIfPresent(String.self, forKey: .ocreason_title)
        ocrequest_message = try values.decodeIfPresent(String.self, forKey: .ocrequest_message)
        op_id = try values.decodeIfPresent(String.self, forKey: .op_id)
        op_is_batch = try values.decodeIfPresent(String.self, forKey: .op_is_batch)
        op_selprod_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_id)
        op_selprod_title = try values.decodeIfPresent(String.self, forKey: .op_selprod_title)
        selprod_product_id = try values.decodeIfPresent(String.self, forKey: .selprod_product_id)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        statusName = try values.decodeIfPresent(String.self, forKey: .statusName)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
    }
    
}



