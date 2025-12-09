//
//  YKOrderDetailManger.swift
//  YoKartBuyer
//
//  Created by Mac on 9/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol OrderDetailManagerDelegate: AnyObject {
    func orderDetails(_ manager: YKOrderDetailManger, didGetError error: YKApiError)
    func orderDetails(_ manager: YKOrderDetailManger, didSuccessOrderDetails message: String)
    func orderDetails(_ manager: YKOrderDetailManger, didSuccessReorder message: String)
}


class YKOrderDetailManger {
    
    //MARK:- Variable
    
    var orderDetail : ViewOrderData?
    
    private weak var delegate: OrderDetailManagerDelegate?
    
    init(delegate: OrderDetailManagerDelegate ) {
        self.delegate = delegate
    }
    
    //MARK:- fetch Order Details
    
    func fetchOrderDetails(orderId: String, productId: String) {
        YKNetworkHelper().makeAPIRequest(forAPI: .orderDetail(orderID: orderId, productId: productId), responseType: ViewOrderData.self) {[weak self] (result) in
            guard let `self` = self else { return }
            
            switch result {
                
            case .error(let error):
                self.delegate?.orderDetails(self, didGetError: error)
            case .success(let responseData, let responseMessage):
                print("success")
                if let orderDetail = responseData {
                    self.orderDetail = orderDetail
                }
                self.delegate?.orderDetails(self, didSuccessOrderDetails: responseMessage?.description ?? "")
            
            }
        }
    }
    
    
    //MARK:- Re-Order Product
    
    func reOrderAPI(productId: String) {
        YKNetworkHelper().makeAPIRequest(forAPI: .reOrderProduct(productId: productId), successCompletion: { [weak self](succcess) in
            guard let self = self else { return }
            self.delegate?.orderDetails(self, didSuccessReorder: succcess?.description ?? "")
        }) { [weak self] (error) in
            guard let self = self else { return }
            self.delegate?.orderDetails(self, didGetError: error)
        }
    }
    
    
    
    
    
}
