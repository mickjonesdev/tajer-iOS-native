//
//  ShippingStatusViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 12/15/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


protocol ShippingStatusViewModelDelegate: AnyObject {
    func fetchShippingStatusDetails(_viewModel: ShippingStatusViewModel, didfecthShippingStatusSucessfully message: String)
    func fetchShippingStatusDetails(_viewModel: ShippingStatusViewModel, didGetError error: YKApiError)
}




class ShippingStatusViewModel {
    
    //MARK:- Variables
    
    weak var delegate: ShippingStatusViewModelDelegate?
    var shippingStatusDetails: ShippingStatusModel?
    var shippingCheckPointsCellVms: [ShippingCheckpointsCellViewModel] = []
    
    lazy var controller: ShippingStatusManager = {
        let manager = ShippingStatusManager(withDelegate: self)
        return manager
    }()
    
    
    //MARK:- INIT
    
    init(withDelegate delegate: ShippingStatusViewModelDelegate?) {
        self.delegate = delegate
    }
    
    func fetchOrderTrackingDetails(comment: Comments?) {
        controller.fetchShippingStatusDetails(trackingNumber: comment?.oshistory_tracking_number ?? "", historyCourier: comment?.oshistory_courier ?? "", invoiceNumber: comment?.op_invoice_number ?? "")
    }
    
    
    //MARK:- Create CellVms
    
    func createCellViewModels() {
        shippingStatusDetails = controller.shippingStatusDetails
        shippingCheckPointsCellVms = shippingStatusDetails?.data?.tracking?.checkpoints?.map( { ShippingCheckpointsCellViewModel(model: $0) }) ?? []
        self.delegate?.fetchShippingStatusDetails(_viewModel: self, didfecthShippingStatusSucessfully: "")
    }
    
    
}

//MARK:- Manger Class Delegate Method

extension ShippingStatusViewModel: ShippingStatusManagerDelegate {
    func fetchShippingStatusDetails(_manager: ShippingStatusManager, didfecthShippingStatusSucessfully message: String) {
        createCellViewModels()
    }
    
    func fetchShippingStatusDetails(_manager: ShippingStatusManager, didGetError error: YKApiError) {
        self.delegate?.fetchShippingStatusDetails(_viewModel: self, didGetError: error)
    }
}

class ShippingCheckpointsCellViewModel {
    let titleTag: String?
    let message: String?
    let location: String?
    let checkpointTime: String?
    var checkoutModel: Checkpoints?
    
    init(model: Checkpoints?) {
        self.checkoutModel = model
        self.titleTag = model?.tag
        self.message = model?.message
        self.checkpointTime = model?.checkpoint_time
        self.location = model?.location
    }
}
