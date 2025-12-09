//
//  YKAddCardManger.swift
//  YoKartBuyer
//
//  Created by Mac on 7/22/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

class YKAddCardManger {
    
    //MARK:- Variables
    var stripeCardListModel: StripeCardListModel?
    
    func stripeConnectChargePayment(orderID: String, card_id: String,response: @escaping ResponseCallBack) {
        APIManager.stripeConnectChargePayment(orderID: orderID, card_id: card_id, successCallback: { (responseDict) in
            guard let responseData = responseDict else { return }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1" {
                self.fetchChargeInfo(responseDict: responseData)
                response(true,message,nil)
            } else {
                response(false,message,nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    

    //MARK:- DATA PARSING
    
    func fetchChargeInfo(responseDict : ResponseJSON){
        var requestData : StripeCardListModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(StripeCardListModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        stripeCardListModel = requestData
    }
    
    
    
    
}
