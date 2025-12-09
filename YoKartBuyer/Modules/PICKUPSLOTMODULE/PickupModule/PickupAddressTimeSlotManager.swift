//
//  PickupAddressTimeSlotManager.swift
//  YoKartBuyer
//
//  Created by Mac on 10/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol PickupAddressTimeSlotManagerDelegate: AnyObject {
    func fetchTimeSlots(_manager: PickupAddressTimeSlotManager, didFetchtimeSlotSuccesfully message: String)
    func fetchTimeSlots(_manager: PickupAddressTimeSlotManager, didGetError error: YKApiError)
    
    func fetchInitialTimeSlots(_manager: PickupAddressTimeSlotManager, didFetchtimeSlotSuccesfully message: String)
    func fetchInitialTimeSlots(_manager: PickupAddressTimeSlotManager, didGetError error: YKApiError)
    
}


class PickupAddressTimeSlotManager {
    
    //MARK:- Variables
    
    weak var delegate: PickupAddressTimeSlotManagerDelegate?
    
    var timeSlotDetails: TimeSlotsModel?
    
    //MARK:- INIT
    
    init(withDelegate delegate: PickupAddressTimeSlotManagerDelegate?) {
        self.delegate = delegate
    }
    
    
    func fetchPickupTimeSlots(addressId: String, pickupBy: String, getSlotAPI: GetTimeSlotListApiType?, selectedDate: String,selectedSlot: String) {
        
        var apiProvider: YKApiProvider?
        
        if getSlotAPI == .alreadyDateSeleted {
            apiProvider = .fetchPickupTimeSlots(addressId: addressId, pickupBy: pickupBy)
        } else if (getSlotAPI == .userSeleteDateManually) {
            apiProvider = .fetchTimeSlotLits(addressId: addressId, selectedDate: selectedDate, pickUpBy: pickupBy, selectedSlot: "")
        }
        
        APIHelper.makeAPIRequest(forAPI: apiProvider!, responseType: TimeSlotsModel.self) { [weak self] (response) in
            switch response {
                
            case .error(let error):
                guard let `self` = self else { return }
                
                if getSlotAPI == .alreadyDateSeleted {
                    self.delegate?.fetchInitialTimeSlots(_manager: self, didGetError: error)
                } else if (getSlotAPI == .userSeleteDateManually) {
                    self.delegate?.fetchTimeSlots(_manager: self, didGetError: error)
                }
            case .success(let responseData, let responseMessage):
                guard let `self` = self else { return }
                
                if let response = responseData {
                    self.timeSlotDetails = response
                }
                if getSlotAPI == .alreadyDateSeleted {
                    self.delegate?.fetchInitialTimeSlots(_manager: self, didFetchtimeSlotSuccesfully: responseMessage?.localizedDescription ?? "")
                } else if (getSlotAPI == .userSeleteDateManually) {
                    self.delegate?.fetchTimeSlots(_manager: self, didFetchtimeSlotSuccesfully: responseMessage?.localizedDescription ?? "")
                }
                
            }
        }
    }
    
    
}
