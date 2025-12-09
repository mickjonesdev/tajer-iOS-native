//
//  BankInfoModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


class UserBankInfoModel {
    
    var ub_user_id: String?
    var ub_bank_name: String?
    var ub_account_holder_name: String?
    var ub_account_number: String?
    var ub_ifsc_swift_code: String?
    var ub_bank_address: String?
    
    
    init() {}
    
    func getParam() -> [String: Any] {
        var dict = [String: Any]()
        dict["ub_bank_name"] = ub_bank_name
        dict["ub_user_id"] = ub_user_id
        dict["ub_account_holder_name"] = ub_account_holder_name
        dict["ub_account_number"] = ub_account_number
        dict["ub_ifsc_swift_code"] = ub_ifsc_swift_code
        dict["ub_bank_address"] = ub_bank_address
        
        return dict
   
    }
    
    
    
}
