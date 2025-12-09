//
//  AppFavoriteToggleManager.swift
//  YoKartBuyer
//
//  Created by Mac on 6/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

class AppFavoriteToggleManager {
    
    func markProductToWishList(productID: String, isFaorite: Bool, complition: @escaping (_ status: Bool)-> ()) {
        APIManager.addRemoveWishList(productId: productID, rowAction: isFaorite ? "1" : "0", successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            // TODO: show message is Snackbar
            
            if success == "1"{
               complition(true)
               NotificationCenter.default.post(name: .YKUserAllProductToFavorite, object: productID, userInfo: ["isFavorite": isFaorite])
            } else {
                complition(false)
            }
        }) { (errorReason, error) in
            // TODO: show Error Snackbar for APIManager.errorForNetworkErrorReason(errorReason: errorReason!)
            complition(false)
        }
    }
    
}
