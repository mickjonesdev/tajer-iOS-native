//
//  CartReviewManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/7/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


protocol CartReviewManagerDelegate: AnyObject {
    func fetchPickupCartReviewList(_manager: CartReviewManager, didfetchpickupReviewListSucessfully message: String)
    func fetchShippingCartReviewList(_manager: CartReviewManager,didfetchShippingReviewListSucessfully message: String)
    func fetchCartReview(_manager: CartReviewManager, didGetError error: YKApiError)
    func paymentCharge(_manager: CartReviewManager, paymentChargeSucessfully  message: String)
    func orderPaymentSucess(_manager: CartReviewManager, orderPlaceSucessfully message: String)
    func confirmOrder(_manager: CartReviewManager, checkoutConfirmOrderSucessfully message: String)
    func payAmountByWallet(_manager: CartReviewManager, amountChargefromWalletSucessfully message: String)
    func noCostOrderReviewCheckout(_manager: CartReviewManager, orderPlaceSucessfully message: String)
}


class CartReviewManager {
    
    //MARK:- Variabls
    
    weak var delegate: CartReviewManagerDelegate?
    var pickupCartOrderDetails:PickUpCartSummaryBaseModel?
    var shippingCartOrderReview: ShippingDataBaseModel?
    
    var stripeCardInfo: StripeCardListModel?
    var checkoutInfoDetails: AppBaseModel?
    
    //MARK:- INIT
    
    init(withDelegate delegate: CartReviewManagerDelegate) {
        self.delegate = delegate
    }
    
    //MARK:- Call Network Class
    
    func fetchPickupCartOrderDetails() {
        APIHelper.makeAPIRequest(forAPI: .fetchCartReview, responseType: PickUpCartSummaryBaseModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.fetchCartReview(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.pickupCartOrderDetails = response
                }
                self.delegate?.fetchPickupCartReviewList(_manager: self, didfetchpickupReviewListSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    
    func fetchShippingCartOrderDetails() {
        APIHelper.makeAPIRequest(forAPI: .fetchCartReview, responseType: ShippingDataBaseModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.fetchCartReview(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.shippingCartOrderReview = response
                }
                self.delegate?.fetchShippingCartReviewList(_manager: self, didfetchShippingReviewListSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
  
    ///Stripe Charge API
    
    func stripeConnectChargePayment(orderId: String, cardId: String) {
        APIHelper.makeAPIRequest(forAPI: .stripeConnectChargePayment(orderId: orderId, cardId: cardId), responseType: StripeCardListModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchCartReview(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.stripeCardInfo = response
                }
                if self.stripeCardInfo?.confirmationRequired != "1" {
                    self.orderPaymentSucess(orderId: orderId)
                } else {
                    self.delegate?.paymentCharge(_manager: self, paymentChargeSucessfully: responseMessage?.localizedDescription ?? "")
                }
            }
        }
    }
    
    
    func orderPaymentSucess(orderId: String) {
        APIHelper.makeAPIRequest(forAPI: .orderPaymentSucess(orderId: orderId), successCompletion: { [weak self] (responseMsg) in
            guard let `self` = self else { return }
            self.delegate?.orderPaymentSucess(_manager: self, orderPlaceSucessfully: responseMsg?.localizedDescription ?? "")
        }, errorCompletion: { [weak self](error) in
            guard let `self` = self else { return }
            self.delegate?.fetchCartReview(_manager: self, didGetError: error)
        })
    }
    
    func confirmOrderCheckout(netAmount: Double, walletBalance: String?, orderType: String, orderId: String, paymentMethodId: String, isUseWallet: String) {
        APIHelper.makeAPIRequest(forAPI: .confirmOrderCheckout(orderId: orderId, orderType: orderType, paymentIntentId: paymentMethodId), responseType: AppBaseModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            
            switch response {
                
            case .error(let error):
                self.delegate?.fetchCartReview(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.checkoutInfoDetails = response
                }
                let walletBalnce = walletBalance?.toDouble ?? 0.0
                
                if isUseWallet == "1" && walletBalnce > netAmount {
                    self.chargeOrderAmountFromWallet(orderId: orderId)
                } else {
                    self.delegate?.confirmOrder(_manager: self, checkoutConfirmOrderSucessfully: responseMessage?.localizedDescription ?? "")
                }
            }
        }
    }
    
    
    func chargeOrderAmountFromWallet(orderId: String) {
        APIHelper.makeAPIRequest(forAPI: .chargeAmountfromWallet(orderId: orderId), successCompletion: { [weak self] (responseMessage) in
            guard let `self` = self else { return }
            self.delegate?.payAmountByWallet(_manager: self, amountChargefromWalletSucessfully: responseMessage?.localizedDescription ?? "")
        }) { [weak self](error) in
             guard let `self` = self else { return }
            self.delegate?.fetchCartReview(_manager: self, didGetError: error)
        }
        
    }
    
    func noCostChargeCheckout(orderId: String) {
           APIHelper.makeAPIRequest(forAPI: .noCostOrderReviewConfirmCheckout(orderId: orderId)) { [weak self] (responseMsg) in
               guard let `self` = self else { return }
               self.delegate?.noCostOrderReviewCheckout(_manager: self, orderPlaceSucessfully: responseMsg?.localizedDescription ?? "")
           } errorCompletion: { [weak self] (error) in
               guard let `self` = self else { return }
               self.delegate?.fetchCartReview(_manager: self, didGetError: error)
           }

       }
    


}
