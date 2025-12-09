//
//  CardListManger.swift
//  YoKartBuyer
//
//  Created by Mac on 7/15/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

class YKCardListManager {
    
    //MARK:- Variables
    var stripeCardListModel: StripeCardListModel?
    
    var customerInfo: CustomerInfo? {
        return self.stripeCardListModel?.customerInfo
    }
    var cardListData: [StripeCardModel]? {
        return stripeCardListModel?.customerInfo?.sources?.data
    }
    var deafultCardID: String? {
        return customerInfo?.default_source
    }
    
    var customerCardList: [StripeCardModel]? {
        return stripeCardListModel?.savedCards
    }
    
    
    //MARK:- Customer Card List Manger
    func getStripeCardList(response: @escaping ResponseCallBack) {
        APIManager.getStripeCardList(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.fetchStripeCardList(responseDict: responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    //MARK:- Delete Card
    
    func removeStripeCard(cardId: String,response: @escaping ResponseCallBack) {
        APIManager.removeStripeCard(cardId: cardId, successCallback: { (responseDict) in
            guard let responseData = responseDict else { return }
            let success = responseData[APIKeys.kStatus].int
            let message = responseData[APIKeys.kMsg].string
            if success == 1 {
                response(true,message,nil)
            } else {
                response(false,message,nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    //MARK:- Set Deafult Card
    
    func setDefaultCard(source: String,response: @escaping ResponseCallBack) {
        APIManager.setDefaultCard(source: source, successCallback: { (responseDict) in
            guard let responseData = responseDict else { return }
            let success = responseData[APIKeys.kStatus].int
            let message = responseData[APIKeys.kMsg].string
            if success == 1 {
                response(true,message,nil)
            } else {
                response(false,message,nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    
    //MARK:- Card List Parsing
    func fetchStripeCardList(responseDict : ResponseJSON){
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


