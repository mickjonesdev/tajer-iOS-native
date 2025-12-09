//
//  YKCustomerInfoManger.swift
//  YoKartBuyer
//
//  Created by Mac on 7/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

protocol YKCustomerInfoManagerDelegate{
    func confirmOrderCheckout(manager:YKCustomerInfoManager ,withSuccess message:String)
    func confirmOrderCheckout(manager:YKCustomerInfoManager ,fail errorMsg:String)
    func chargeOrderAmountFromWallet(manager:YKCustomerInfoManager ,withSuccess message:String)
    func chargeOrderAmountFromWallet(manager:YKCustomerInfoManager ,fail errorMsg:String)
}
class YKCustomerInfoManager {
    
    //MARK:- Variables
    
    var stripeCardListModel: StripeCardListModel?
    var objYKCustomerInfoManagerDelegate:YKCustomerInfoManagerDelegate?
    var checkoutInfoDetails: AppBaseModel?
    var savedcardList : [StripeCardModel]? {
        return stripeCardListModel?.savedCards
    }
    func giftSelectionWallet(payFromWallet: Int, orderId: String,complition:@escaping((_ isSuccess:Bool)->Void)) {
        APIHelper.makeAPIRequest(forAPI: .paymentWalletGiftSelection(payFromWallet: payFromWallet, orderId: orderId), responseType: PaymentSummeryModel.self) { [weak self ](response) in
            switch response {
            case .error(let error):
                complition(false)
            case .success(let responseData, _):
                if let response = responseData {
                    complition(true)
                }
            }
        }
    }
    func chargeOrderAmountFromWallet(orderId: String) {
        APIHelper.makeAPIRequest(forAPI: .chargeAmountfromWallet(orderId: orderId), successCompletion: { [weak self] (responseMessage) in
            guard let `self` = self else { return }
            self.objYKCustomerInfoManagerDelegate?.chargeOrderAmountFromWallet(manager: self, withSuccess: responseMessage ?? "")
        }) { [weak self](error) in
             guard let `self` = self else { return }
            self.objYKCustomerInfoManagerDelegate?.chargeOrderAmountFromWallet(manager: self, fail: error.localizedDescription)
        }
        
    }
    func confirmOrderCheckout(netAmount: Double, walletBalance: String?, orderType: String, orderId: String, paymentMethodId: String, isUseWallet: String) {
        APIHelper.makeAPIRequest(forAPI: .confirmOrderCheckout(orderId: orderId, orderType: orderType, paymentIntentId: paymentMethodId), responseType: AppBaseModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            
            switch response {
                
            case .error(let error):
                self.objYKCustomerInfoManagerDelegate?.confirmOrderCheckout(manager: self, fail: error.localizedDescription)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.checkoutInfoDetails = response
                }
                let walletBalnce = walletBalance?.toDouble ?? 0.0
                
                if isUseWallet == "1" && walletBalnce > netAmount {
                    self.chargeOrderAmountFromWallet(orderId: orderId)
                } else {
                    self.objYKCustomerInfoManagerDelegate?.confirmOrderCheckout(manager: self,withSuccess: responseMessage?.localizedDescription ?? "")
                }
            }
        }
    }
    
    func stripeConnectChargeInfo(orderID: String,response: @escaping ResponseCallBack) {
           APIManager.stripeConnectChargeInfo(orderID: orderID, successCallback: { (responseDict) in
               guard let responseData = responseDict else { return }
               let success = responseData[APIKeys.kStatus].string
               let message = responseData[APIKeys.kMsg].string
               if success == "1" {
                   self.fetchStripeCardList(responseDict: responseData)
                   response(true,message,nil)
               } else {
                   response(false,message,nil)
               }
           }) { (errorReason, error) in
               response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
           }
       }
    
    func distributepaymentAPI(orderID: String, paymentIntentID: String,response: @escaping ResponseCallBack) {
        APIManager.distributepaymentAPI(orderID: orderID, paymentIntentID: paymentIntentID, successCallback: { (responseDict) in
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
    
    func paymentSucessAPI(orderId: String,response: @escaping ResponseCallBack) {
       APIManager.paymentSucessAPI(orderID: orderId, successCallback: { (responseDict) in
            guard let responseData = responseDict else { return }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1" {
              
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
///
