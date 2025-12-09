//
//  UserAddressManager.swift
//  YoKartBuyer
//
//  Created by Mac on 12/8/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

class UserAddressManager {
    
    
    func changeShippingBillingAddress(shippingId: Int, billingId: Int,completion: @escaping (Bool)->()) {
        APIHelper.makeAPIRequest(forAPI: .setBillingAddress(billing_address_id: billingId), successCompletion: { (response) in
            completion(true)
        }) { (error) in
            completion(false)
        }
    }
    
}
