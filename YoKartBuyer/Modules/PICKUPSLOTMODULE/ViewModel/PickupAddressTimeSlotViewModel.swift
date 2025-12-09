//
//  PickupAddressTimeSlotViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol PickupAddressTimeSlotViewModelDelegate: AnyObject {
    func fetchTimeSlots(_viewModel: PickupAddressTimeSlotViewModel, didFetchtimeSlotSuccesfully message: String)
    func fetchTimeSlots(_viewModel: PickupAddressTimeSlotViewModel, didGetError error: YKApiError)
    
    func fetchInitialTimeSlots(_viewModel: PickupAddressTimeSlotViewModel, didFetchtimeSlotSuccesfully message: String)
    func fetchIntitalTimeSlots(_viewModel: PickupAddressTimeSlotViewModel, didGetError error: YKApiError)
}



class PickupAddressTimeSlotViewModel {
    
    //MARK:- Variables
    
    weak var delegate: PickupAddressTimeSlotViewModelDelegate?
    
    var timeSlotDetails: TimeSlotsModel?
    
    lazy var controller: PickupAddressTimeSlotManager = {
        let manager = PickupAddressTimeSlotManager(withDelegate: self)
        return manager
    }()
    
    //MARK:- INIT
    
    init(withDelegate delegate: PickupAddressTimeSlotViewModelDelegate?) {
        self.delegate = delegate
    }
    
    //MARK:- Call Manager Class
    
    
    func fetchPickupTimeSlots(addressId: String, pickupBy: String, apiType:GetTimeSlotListApiType, selectedDate: String, selectedSlot: String) {
        Utils.showLoading()
        controller.fetchPickupTimeSlots(addressId: addressId, pickupBy: pickupBy, getSlotAPI: apiType, selectedDate: selectedDate, selectedSlot: selectedSlot)
       
    }
    
    
}


//MARK:- Manager Delegate Methods

extension PickupAddressTimeSlotViewModel: PickupAddressTimeSlotManagerDelegate {
    func fetchInitialTimeSlots(_manager: PickupAddressTimeSlotManager, didFetchtimeSlotSuccesfully message: String) {
        self.timeSlotDetails = controller.timeSlotDetails
        self.delegate?.fetchInitialTimeSlots(_viewModel: self, didFetchtimeSlotSuccesfully: message)
    }
    
    func fetchInitialTimeSlots(_manager: PickupAddressTimeSlotManager, didGetError error: YKApiError) {
        self.delegate?.fetchIntitalTimeSlots(_viewModel: self, didGetError: error)
    }
    
    func fetchTimeSlots(_manager: PickupAddressTimeSlotManager, didFetchtimeSlotSuccesfully message: String) {
        self.timeSlotDetails = controller.timeSlotDetails
        self.delegate?.fetchTimeSlots(_viewModel: self, didFetchtimeSlotSuccesfully: message)
    }
    
    func fetchTimeSlots(_manager: PickupAddressTimeSlotManager, didGetError error: YKApiError) {
        self.delegate?.fetchTimeSlots(_viewModel: self, didGetError: error)
    }
    
    
}


