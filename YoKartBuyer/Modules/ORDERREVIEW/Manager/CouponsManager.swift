//
//  CouponsManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol CouponsManagerDelegate: AnyObject {
    func fetchCoupons(_manager: CouponsManager, didFetchCouponsListSucessfully message: String)
    func  fetchCoupons(_manager: CouponsManager, didGetError error: YKApiError)
}



class CouponsManager {
    
    
    //MARK:- Variabes
    
    weak var delegate: CouponsManagerDelegate?
    
    var couponseDetailsModel: CouponsModel?
    
    //MARK:- INIT
    
    init(withDelegate delegate: CouponsManagerDelegate?) {
        self.delegate = delegate
    }
    
    //MARK:- API Calls
    
    func fetchCouponsList() {
        APIHelper.makeAPIRequest(forAPI: .fetchCheckOutCoupons, responseType: CouponsModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchCoupons(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let resposne = responseData {
                    self.couponseDetailsModel = resposne
                }
                self.delegate?.fetchCoupons(_manager: self, didFetchCouponsListSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
}
