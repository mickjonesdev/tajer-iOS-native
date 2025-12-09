//
//  PlaceOrderReviewManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/20/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol PlaceOrderReviewManagerDelegate: AnyObject {
    func fetchOrderDetails(_manager: PlaceOrderReviewManager, didfetchOrderDetailSucessfully message: String)
    func fetchOrderDetails(_manager: PlaceOrderReviewManager, didGetError error: YKApiError)
}


class PlaceOrderReviewManager {
    
    //MARK:- Variables
    
    weak var delegate: PlaceOrderReviewManagerDelegate?
     var orderDetail : ViewOrderData?
    
    //MARK:- INIT
    
    init(withDelegate delegate: PlaceOrderReviewManagerDelegate?) {
        self.delegate = delegate
    }
    
    
    func fetchOrderDetails(orderId: String) {
        APIHelper.makeAPIRequest(forAPI: .orderDetail(orderID: orderId, productId: "0"), responseType: ViewOrderData.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchOrderDetails(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.orderDetail = response
                }
                self.delegate?.fetchOrderDetails(_manager: self, didfetchOrderDetailSucessfully: responseMessage?.localizedDescription ?? "")
            
            }
        }
    }
    
    
}
