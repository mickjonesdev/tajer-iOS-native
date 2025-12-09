//
//  PickupCartListManager.swift
//  YoKartBuyer
//
//  Created by Mac on 10/22/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol PickupCartListManagerDelegate: AnyObject {
    func pickupSummery(_manager:PickupCartListManager, didGetPickupCartListSucessfully message: String)
    func pickupSummery(_manager:PickupCartListManager, didGetError error: YKApiError)
    func pickupSummary(_manager:PickupCartListManager, didPickupCheckoutSucessfully message: String)
    
}


class PickupCartListManager {
    
    //MARK:- Variables
    weak var delegate: PickupCartListManagerDelegate?
    
    var pickupSummaryDetails:PickUpCartSummaryBaseModel?
    
    init(withDelegate delegate: PickupCartListManagerDelegate) {
        self.delegate = delegate
    }
    
    
    
    //MARK:- Call Network Manager
    
    func fetchPickupSummaryCartList(fulfilmentType: Int,conditionType:String,condition:[String:String]) {
        YKNetworkHelper().makeAPIRequest(forAPI: .shippingSummery(fulfilmentType: fulfilmentType, conditionType: conditionType, condition: condition), responseType: PickUpCartSummaryBaseModel.self) { [weak self](response) in
            switch response {
                
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.pickupSummery(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                guard let `self` = self else { return }
                if let pickupSummaryData = responseData {
                    self.pickupSummaryDetails = pickupSummaryData
                }
                self.delegate?.pickupSummery(_manager: self, didGetPickupCartListSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func  pickupCheckout(pickupSlot: JSONDictionary) {
        APIHelper.makeAPIRequest(forAPI: .pickupChargeAPI(pickupSlots: pickupSlot), successCompletion: { [weak self](response) in
            guard let `self` = self else { return }
            self.delegate?.pickupSummary(_manager: self, didPickupCheckoutSucessfully: response?.localizedDescription ?? "")
        }, errorCompletion: { [weak self](error) in
            guard let `self` = self else { return }
            self.delegate?.pickupSummery(_manager: self, didGetError: error)
        })
        
    }
}
