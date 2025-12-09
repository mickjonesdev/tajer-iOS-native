//
//  StripePaymentManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/7/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


import Foundation

protocol StripePaymentManagerDelegate: AnyObject {
    func stripePayment(_viewModel: StripePaymentManager, didBindCustomerSucessfully message: String)
    func stripePayment(_viewModel: StripePaymentManager, didGetError error: YKApiError)
    
}


class StripePaymentManager {
    
    //MARK:- variables
    
    var delegate: StripePaymentManagerDelegate?
    var customerID: String?
    
    
    //MARK:- INIT
    
    init(withDelegate delegate: StripePaymentManagerDelegate) {
        self.delegate = delegate
    }
    
    
    //MARK:- APIs Call
    
    func bindCustomer() {
        APIHelper.makeAPIRequest(forAPI: .createStripeCustomer, responseType: JSONModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.stripePayment(_viewModel: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.customerID = response["customerId"].string
                }
                self.delegate?.stripePayment(_viewModel: self, didBindCustomerSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    
}
