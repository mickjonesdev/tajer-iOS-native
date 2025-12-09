//
//  ShippingManager.swift
//  YoKartBuyer
//
//  Created by Mac on 10/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol ShippingListManagerDelegate: AnyObject {
    func shippingList(_manager: ShippingListManager, didgetShippingSummarySucessfully message: String)
    func shippingList(_manager: ShippingListManager, didGetError error: YKApiError)
    func shippingList(_manager:ShippingListManager, didShippingChargesApplySuccessfully message: String)
    func promoCode(_manager: ShippingListManager, applyPromoCodeSucessfully message: String, promoCode: String)
    func promoCode(_manager: ShippingListManager, didGetError error: YKApiError)
    func promoCode(_manager: ShippingListManager, removePromoCodeSucessfully message: String)
}

class ShippingListManager {
    
    weak var delegate: ShippingListManagerDelegate?
    
    var shippingSummeryDetails: ShippingDataBaseModel?
    var cartupdateModel: CartUpdateItemModel?

    //MARK:- INIT
    
    init(withDelegate delegate: ShippingListManagerDelegate) {
        self.delegate = delegate
    }
    
    
    func shippingShummeryAPI(fulfilmentType: Int,conditionType:String,condition:[String:String]) {
        YKNetworkHelper().makeAPIRequest(forAPI: .shippingSummery(fulfilmentType: fulfilmentType, conditionType: conditionType, condition: condition), responseType: ShippingDataBaseModel.self) { [weak self](response) in
            switch response {
                
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.shippingList(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                guard let `self` = self else { return }
                if let shippingData = responseData {
                    self.shippingSummeryDetails = shippingData
                }
                self.delegate?.shippingList(_manager: self, didgetShippingSummarySucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func shippingChargeSummary(shippingCharges: JSONDictionary) {
        YKNetworkHelper().makeAPIRequest(forAPI: .shippingChargeAPI(shippingCharges: shippingCharges), successCompletion: { [weak self] (message) in
            guard let `self` = self else { return }
            self.delegate?.shippingList(_manager: self, didShippingChargesApplySuccessfully: message?.localizedDescription ?? "")
        }) { [weak self] (error) in
             guard let `self` = self else { return }
            self.delegate?.shippingList(_manager: self, didGetError: error)
        }
        
    }
    
    func applyPromoCode(fulfilmentType: Int, couponCode: String) {
        APIHelper.makeAPIRequest(forAPI: .applyPromoCode(fullfilmentType: fulfilmentType, couponCode: couponCode), responseType: CartUpdateItemModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.promoCode(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.cartupdateModel = response
                }
                self.delegate?.promoCode(_manager: self, applyPromoCodeSucessfully: responseMessage?.localizedDescription ?? "", promoCode: couponCode)
            }
        }
    }
    
    func removePromoCode(fulfilmentType: Int) {
        APIHelper.makeAPIRequest(forAPI: .removePromoCode(fullfilmentType: fulfilmentType), responseType: CartUpdateItemModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.promoCode(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.cartupdateModel = response
                }
                self.delegate?.promoCode(_manager: self, removePromoCodeSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
}
