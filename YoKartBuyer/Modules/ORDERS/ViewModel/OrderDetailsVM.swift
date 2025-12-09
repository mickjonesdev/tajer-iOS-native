//
//  OrderDetailsVM.swift
//  YoKartBuyer
//
//  Created by Mac on 9/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol OrderDetailsViewModelDelegate: AnyObject {
    func orderDetails(_ viewModel: OrderDetailsVM, didReorderSuccessfully message: String)
    func orderDetails(_ viewModel: OrderDetailsVM, didFetchOrderDetailsSuccessfully message: String)
    func orderDetails(_ viewModel: OrderDetailsVM, didGetErrorWithMessage error: YKApiError)
}


class OrderDetailsVM {
    
    //MARK:- Variables
    
    lazy var controller: YKOrderDetailManger = {
        let manager = YKOrderDetailManger(delegate: self)
        return manager
        
    }()
    
    var orderDetails: ViewOrderData?
    var sectionsVM: [OrderSectionItemVM] = []
    var productType:String?
    private weak var delegate: OrderDetailsViewModelDelegate?
    
    //MARK:- INIT
    
    init(delegate: OrderDetailsViewModelDelegate) {
        self.delegate = delegate
    }
    
    //MARK:- Order Details API
    
    func fetchOrderdetail(orderId: String, productId: String) {
        controller.fetchOrderDetails(orderId: orderId, productId: productId)
    }
    
    func reOrderProduct(productID: String) {
        controller.reOrderAPI(productId: productID)
        
    }
    
    
    func setupOrderDetailsSectionItems(message: String) {
        guard let childOrderDetails = orderDetails?.childOrderDetail?.first else { return }
        let viewOrderDetails = orderDetails?.orderDetail
        self.sectionsVM.removeAll()
        if childOrderDetails.selprod_id != "" {
            self.sectionsVM.append(.init(sectionType: .orderItem, cellData: childOrderDetails))
        }
        
        if childOrderDetails.order_status != "" {
            self.sectionsVM.append(.init(sectionType: .orderCurrentStatus, cellData: childOrderDetails))
        }
        if let plugin_name = childOrderDetails.plugin_name {
            //if let opshipping_date = childOrderDetails.opshipping_date {
                if let op_product_type = childOrderDetails.op_product_type{
                   // if opshipping_date != ""{
                        if op_product_type != ""{
                            if plugin_name != ""{
                                self.sectionsVM.append(.init(sectionType: .paymentMethod, cellData: childOrderDetails ))
                            }
                        }
                  //  }
                }
          //  }
        }
        self.sectionsVM.append(.init(sectionType: .emailOrder, cellData: childOrderDetails ))
        if childOrderDetails.reviewsAllowed != "" || childOrderDetails.reviewsAllowed != nil {
            if childOrderDetails.canSubmitFeedback != "0" {
                self.sectionsVM.append(.init(sectionType: .orderReview, cellData: [:]))
            }
        }
            
        if viewOrderDetails?.comments?.count != 0 {
            self.sectionsVM.append(.init(sectionType: .orderStatusList, cellData: viewOrderDetails?.comments ?? []))
        }
        
       
        
        if viewOrderDetails?.billingAddress?.oua_address1 != nil {
             self.sectionsVM.append(.init(sectionType: .billingDetails, cellData: orderDetails ?? [:]))
        }
        
        self.productType = childOrderDetails.op_product_type
        if childOrderDetails.op_product_type == "1" {
            if viewOrderDetails?.shippingAddress?.oua_address1 != nil {
                self.sectionsVM.append(.init(sectionType: .shippingDetails, cellData: orderDetails ?? [:]))
            }
        }
        
        if childOrderDetails.op_comments != nil {
            self.sectionsVM.append(.init(sectionType: .comments, cellData: childOrderDetails.op_comments ?? ""))
        }
        
        if viewOrderDetails?.pickupAddress?.oua_op_id != nil {
            self.sectionsVM.append(.init(sectionType: .pickupOrderAddress, cellData: viewOrderDetails ?? [:]))
        }
        
        if childOrderDetails.priceDetail?.count != 0 {
            self.sectionsVM.append(.init(sectionType: .priceDetails, cellData: childOrderDetails.priceDetail ?? []))
        }
        self.delegate?.orderDetails(self, didFetchOrderDetailsSuccessfully: message)
        
    }
    
}


//MARK:- OrderDetails Mangager Delegate Method

extension OrderDetailsVM: OrderDetailManagerDelegate {
    func orderDetails(_ manager: YKOrderDetailManger, didGetError error: YKApiError) {
        self.delegate?.orderDetails(self, didGetErrorWithMessage: error)
    }
    
    func orderDetails(_ manager: YKOrderDetailManger, didSuccessOrderDetails message: String) {
        self.orderDetails = controller.orderDetail
       setupOrderDetailsSectionItems(message: message)
        
    }
    
    func orderDetails(_ manager: YKOrderDetailManger, didSuccessReorder message: String) {
        self.delegate?.orderDetails(self, didReorderSuccessfully: message)
    }
    
    
}


