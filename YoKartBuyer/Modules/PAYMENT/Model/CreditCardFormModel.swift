//
//  CreditCardFormModel.swift
//  YoKartBuyer
//
//  Created by Mac on 12/9/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


class CreditCardFormModel {
    
    var customerName: String?
    var accountNumber: String?
    var expireMonth: UInt?
    var expireYear: UInt?
    var cvvNumber: String?
    var isSaveCard: Bool = false
    
    init() {
    }
    
}
