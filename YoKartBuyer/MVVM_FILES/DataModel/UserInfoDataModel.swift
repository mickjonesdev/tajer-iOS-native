//
//  UserInfoDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/2/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

 class  UserInfoClass {
    var mainData : MainModel?
    var usreInfo : UserPersonalDataModel?
    var bankInfo : BankInfoModel?
    init(
        mainData : MainModel?,
        usreInfo : UserPersonalDataModel?,
        bankInfo : BankInfoModel?) {
        self.mainData = mainData
        self.usreInfo = usreInfo
        self.bankInfo = bankInfo
        
        
    }
}
