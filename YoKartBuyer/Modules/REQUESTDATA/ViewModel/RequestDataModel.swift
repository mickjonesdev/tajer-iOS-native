//
//  RequestDataModel.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 15/07/22.
//  Copyright © 2022 FatBit.com. All rights reserved.
//

import Foundation


class RequestDataModel {
    
    var full_name : String?
    var email : String?
    var message : String?
  
    
    
    init() {}
    
    func requestDataRequestParameters() -> [String: Any] {
        var requestDataDict = [String:Any]()
        requestDataDict["user_name"] = full_name
        requestDataDict["credential_email"] = email
        requestDataDict["ureq_purpose"] = message
      
        return requestDataDict
    }
}
