//
//  ChangePasswordModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

class ChangePasswordModel {
    
    var currentPswrd: String?
    var newPswrd: String?
    var confirmPswrd: String?
    
    init() {}
    
    func getParams() -> [String: Any] {
        var changePswrdDic = [String: Any]()
        changePswrdDic["current_password"] = currentPswrd
        changePswrdDic["new_password"] = newPswrd
        changePswrdDic["conf_new_password"] = confirmPswrd
        
        return changePswrdDic
    }
    
    
}
