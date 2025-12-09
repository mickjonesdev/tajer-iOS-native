//
//  ChangeEmailModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

class ChangeEmailModel {
    
    var newEmail: String?
    var confirmEmail: String?
    var password: String?
    var otp: Int?
    init() {}
    
    func getParams(email:String) -> [String: Any] {
        var changeEmailDic = [String: Any]()
        changeEmailDic["new_email"] = newEmail
        if email != "" {
            changeEmailDic["current_password"] = password
            
        } else {
            changeEmailDic["new_password"] = password
        }
        changeEmailDic["conf_new_email"] = confirmEmail
        
        changeEmailDic["otp"] = otp
        return changeEmailDic
    }
    
}
