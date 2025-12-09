//
//  StripePaymentViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/7/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol StripePaymentViewModelDelegate: AnyObject {
    func stripePayment(_viewModel: StripePaymentViewModel, didBindCustomerSucessfully message: String)
    func stripePayment(_viewModel: StripePaymentViewModel, didGetError error: YKApiError)
    
}


class StripePaymentViewModel {
    
    //MARK:- variables
    
    weak var delegate: StripePaymentViewModelDelegate?
    
    lazy var controller: StripePaymentManager = {
        return StripePaymentManager(withDelegate: self)
    }()
    
    //MARK:- INIT
    
    init(withDelegate delegate: StripePaymentViewModelDelegate) {
        self.delegate = delegate
    }
    
    //MARK:- Call Manager Class
    
    func bindCustomer() {
        Utils.showLoading()
        controller.bindCustomer()
    }
    
    
}


//MARK:- Manager Class Delegate Methods

extension StripePaymentViewModel: StripePaymentManagerDelegate {
    func stripePayment(_viewModel: StripePaymentManager, didBindCustomerSucessfully message: String) {
        self.delegate?.stripePayment(_viewModel: self, didBindCustomerSucessfully: message)
    }
    
    func stripePayment(_viewModel: StripePaymentManager, didGetError error: YKApiError) {
        self.delegate?.stripePayment(_viewModel: self, didGetError: error)
    }
    
    
}
