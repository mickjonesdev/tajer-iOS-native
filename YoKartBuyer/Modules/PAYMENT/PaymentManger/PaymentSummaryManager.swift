//
//  PaymentSummaryManager.swift
//  YoKartBuyer
//
//  Created by Mac on 10/26/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol PaymentSummaryManagerDelegate: AnyObject {
    
    func fetchPaymentSummary(_manager: PaymentSummaryManager, didFetchPaymentSummarySucessFully message: String)
    func fetchPaymentSummary(_manager: PaymentSummaryManager, didGetError error: YKApiError)
    func applyRewardPoint(_manager: PaymentSummaryManager, didApplyRedemPointSucessfully message: String)
    func removeRewardPoint(_manager: PaymentSummaryManager, didRemoveRedemPointSucessfully message: String)
    func applyRemoveWalletMoneySucessfully(isWallet: Int)
    func removeCard(success: Bool,responseMsg: String)
}


class PaymentSummaryManager {
    
    //MARK:- Variables
    
    weak var delegate: PaymentSummaryManagerDelegate?
    var paymentSummaryDetails: PaymentSummeryModel?
    var customerChargeInfoDetails: StripeCardListModel?
    var updatePriceListModel: CartUpdateItemModel?
    
    
    //MARK:- INIT
    
    init(withDelegate delegate: PaymentSummaryManagerDelegate) {
        self.delegate = delegate
    }
    
    func fetchPaymentSummary(payFromWallet: Int, orderId: String,messagesDict:[String : String]) {
        APIHelper.makeAPIRequest(forAPI: .paymentSummary(payFromWallet: payFromWallet, orderId: orderId,messagesDict: messagesDict), responseType: PaymentSummeryModel.self) { [weak self ](response) in
            switch response {
            case .error(let error):
                 guard let `self` = self else { return }
                 self.delegate?.fetchPaymentSummary(_manager: self, didGetError: error)
            case .success(let responseData, _):
                if let response = responseData {
                    self?.paymentSummaryDetails = response
                     guard let `self` = self else { return }
                    
                    var stripeConnectPluginMethod: PulginMethods? = nil
                    
                    if orderId != "" {
                        self.delegate?.applyRemoveWalletMoneySucessfully(isWallet: payFromWallet)
                     } else {
                        if let stripeConnect = self.paymentSummaryDetails?.paymentMethods?.first(where: { $0.plugin_code == "StripeConnect"}) {
                            if let orderId = self.paymentSummaryDetails?.orderId {
                                stripeConnectPluginMethod = stripeConnect
                                self.stripeChargeInfoAPI(orderId: orderId)
                            }
                        }
                        if stripeConnectPluginMethod?.plugin_code != "StripeConnect" {
                            self.delegate?.fetchPaymentSummary(_manager: self, didFetchPaymentSummarySucessFully: "")
                        }
                        
                    }
                }
            }
        }
    }
    
    func removeCardId(tokenId: String) {
        APIHelper.makeAPIRequest(forAPI: .removeCard(tokenID: tokenId), responseType: RemoveCardModel.self) { result in
            Utils.hideLoading()
            switch result {
            case .error(error: let error):
            self.delegate?.removeCard(success: false, responseMsg: error.localizedDescription)
            case .success(responseData: let responseData, responseMessage: let responseMessage):
                self.delegate?.removeCard(success: true, responseMsg: responseMessage ?? "")
            }
        }
    }
    
    func applyRedemPoint(point: String, orderId: String, isPayFromWallet: Int) {
        APIHelper.makeAPIRequest(forAPI: .useRewardPoint(redeemPoint: point, orderId: orderId, payFromWallet: isPayFromWallet), responseType: CartUpdateItemModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.fetchPaymentSummary(_manager: self, didGetError: error)
                
            case .success(let responseData, _):
                if let response = responseData {
                    self.updatePriceListModel = response
                }
                self.delegate?.applyRewardPoint(_manager: self, didApplyRedemPointSucessfully: point)
            }
        }
    }
    
    func removeRedemPoint(odrId: String) {
        APIHelper.makeAPIRequest(forAPI: .removeRewardPoint(orderId: odrId), responseType: CartUpdateItemModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchPaymentSummary(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.updatePriceListModel = response
                }
                self.delegate?.removeRewardPoint(_manager: self, didRemoveRedemPointSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    
    
    func stripeChargeInfoAPI(orderId: String) {
        APIHelper.makeAPIRequest(forAPI: .stripeConnectChargeInfo(orderId: orderId), responseType: StripeCardListModel.self) { [weak self](response) in
            switch response {
            
            case .error(let error):
                guard let `self` = self else { return }
                 self.delegate?.fetchPaymentSummary(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                guard let `self` = self else { return }
                if let response = responseData {
                    self.customerChargeInfoDetails = response
                }
                self.delegate?.fetchPaymentSummary(_manager: self, didFetchPaymentSummarySucessFully: responseMessage?.localizedDescription ?? "")
           }
        }
    }
    

    
    
    
    
}
