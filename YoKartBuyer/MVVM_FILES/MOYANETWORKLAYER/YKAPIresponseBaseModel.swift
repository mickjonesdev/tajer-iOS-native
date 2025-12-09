//
//  YKAPIresponseBaseModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

var CARTITEMCOUNT = "0" {
    didSet {
        NotificationCenter.default.post(name: Notification.Name("RefershcartCount") , object: nil)
    }
}


var READALLCOUNT = "0" {
    didSet {
        NotificationCenter.default.post(name: Notification.Name("RefershReadAllCount") , object: nil)
    }
}


var AppCurrency = ""
var unVerifiedUserID: String?
var displayLoginForm = 0

var apiResponseCode: ApiResponseCode?

 enum ApiResponseCode: Int {
    case RC_OK = 200
    case RC_CREATED = 201
    case RC_BAD_REQUEST = 400
    case RC_UNAUTHORIZED = 401
    case RC_FORBIDDEN = 403
    case RC_NOT_FOUND = 404
    case RC_METHOD_NOT_ALLOWED = 405
    case RC_CONFLICT = 409
    case RC_INTERNAL_SERVER_ERROR = 500
    case RC_SERVICE_UNAVAILABLE = 503
}

private enum YKApiResponseStatus: String {
    case success = "1"
    case failure = "0"
    case unauthorised = "-1"
}

struct YKAPIResponseBaseModel {
    
    var bodyData: Data? //
    var responseMessage: String?
    
    init(json: JSON) throws {
        var statusCode: String?
        statusCode = json["status"].string
        if let statusInt = json["status"].int {
            statusCode = "\(statusInt)"
        }
        
        if let cartCount = json["data"]["cartItemsCount"].string {
            CARTITEMCOUNT = cartCount
        }
        
        if let currency = json["data"]["currencySymbol"].string {
            AppCurrency = currency
        }
        
        if let currency = json["data"]["currencySymbol"].string {
            AppCurrency = currency
        }
        
        if let userid = json["data"]["user_id"].string {
            unVerifiedUserID = userid.toString
        } else {
            if let userid = json["data"]["user_id"].int {
                unVerifiedUserID = userid.toString
            }
        }
        
        if let responseCode = json["responseCode"].int {
            apiResponseCode = ApiResponseCode(rawValue: responseCode)
        }else {
            apiResponseCode = nil
        }
        
        if let displayLogin = json["displayLoginForm"].int {
            displayLoginForm = displayLogin
            statusCode = displayLoginForm == 1 ? "-1" : statusCode
        }
                
        if let statusCode = statusCode, let status = YKApiResponseStatus(rawValue: statusCode) {
            responseMessage = json["msg"].string?.emptyIsNIL
            switch status {
            case .success:
                print("hrlo")
            case .failure:
                throw YKApiError.apiFailed(withMessage: responseMessage ?? "app_failed".localized)
            case .unauthorised:
                throw YKApiError.unauthorized
            }
            if let data = try? json["image"].rawData() {
                self.bodyData = data
            } else if let data = try? json["countries"].rawData() {
                self.bodyData = data
            } else if let data = try? json["states"].rawData() {
                self.bodyData = data
            } else if let data = try? json["body"].rawData() {
                self.bodyData = data
            }
            else {
                self.bodyData = try? json["data"].rawData()
            }
            
        } else {
            print("Warning: Response Body data not valid")
            throw YKApiError.inValidResponse
        }
    }
    
    init(data: Data) throws {
        do {
            try self.init(json: try JSON(data: data))
        } catch let error {
            #if DEBUG
            print("Parsing GMVAPIResponseBaseModel error: ", error)
            print("Server Data: ", String(data: data, encoding: .utf8) ?? "")
            #endif
            throw error
        }
    }
}

