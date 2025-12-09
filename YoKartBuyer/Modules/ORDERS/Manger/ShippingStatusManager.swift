//
//  ShippingStatusManager.swift
//  YoKartBuyer
//
//  Created by Mac on 12/15/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol ShippingStatusManagerDelegate: AnyObject {
    func fetchShippingStatusDetails(_manager: ShippingStatusManager, didfecthShippingStatusSucessfully message: String)
    func fetchShippingStatusDetails(_manager: ShippingStatusManager, didGetError error: YKApiError)
}




class ShippingStatusManager {
    
    //MARK:- Variables
    
    weak var delegate: ShippingStatusManagerDelegate?
    
    var shippingStatusDetails: ShippingStatusModel?
    
    init(withDelegate delegate: ShippingStatusManagerDelegate?) {
        self.delegate = delegate
    }
    
    
    //CALL API
    
    func fetchShippingStatusDetails(trackingNumber: String,historyCourier: String, invoiceNumber: String) {
        APIHelper.makeAPIRequest(forAPI: .fetchShippingStatus(trackingNumber: trackingNumber, historyCourier: historyCourier, invoiceNumber: invoiceNumber), responseType: ShippingStatusModel.self) { [weak self] (response) in
            guard let self = `self` else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchShippingStatusDetails(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.shippingStatusDetails = response
                }
                self.delegate?.fetchShippingStatusDetails(_manager: self, didfecthShippingStatusSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    
    
}
