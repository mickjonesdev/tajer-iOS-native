//
//  Dictionary+Extensions.swift
//  YoKartBuyer
//
//  Created by Mac on 7/2/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension Dictionary {
    
    var prettyPrintedJSON: String? {
        do {
            let data: Data = try JSONSerialization.data(withJSONObject: self, options: .prettyPrinted)
            return String(data: data, encoding: .utf8)
        } catch _ {
            return nil
        }
    }
    
    var toData: Data {
        do {
            return try JSONSerialization.data(withJSONObject: self, options: .prettyPrinted)
        } catch _ {
            return Data()
        }
    }
    
}
