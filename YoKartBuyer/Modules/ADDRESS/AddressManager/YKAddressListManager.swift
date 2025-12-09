//
//  YKAddressListManager.swift
//  YoKartBuyer
//
//  Created by Mac on 9/14/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


import Foundation

protocol AddressListingManagerDelgate: AnyObject {
    func addressListing(_manager: YKAddressListManager, didGetError error: YKApiError)
    func addressListing(_manager: YKAddressListManager, didGetSuccessAddressListing product: [AddressListingDataModel])
    func addressListing(_manager: YKAddressListManager, didSetDeafultAddress message: String, indexPath: IndexPath)
    func addressListing(_manager: YKAddressListManager, didGetErrorForSetDeafultAddress error: YKApiError)
    func addressListing(_manager: YKAddressListManager, didSetShippingAddress message: String, indexPath: IndexPath)
    func deleteAddress(_manager: YKAddressListManager, removeAddressSuccessfully message: String, indexPath: IndexPath)
}





class YKAddressListManager {
    
    //MARK:- Variables
    
    var page = 1
    
    var address: [AddressListingDataModel] = []
    
    var addressListingBaseVM: AddressBaseModel?
    
    private weak var delegate: AddressListingManagerDelgate?
    
    
    //MARK:- INIT.
    
    init(withDelegate: AddressListingManagerDelgate) {
        self.delegate = withDelegate
    }
    
    
    //MARK:- Fetch Address Listing
    
    func fetchAddressListing() {
        YKNetworkHelper().makeAPIRequest(forAPI: .getAddressList, responseType: AddressBaseModel.self) { [weak self] (result) in
            guard let `self` = self else { return }
            
            switch result {
            case .error(let error):
                self.delegate?.addressListing(_manager: self, didGetError: error)
            case .success(let responseData, _):
                if let addressModel = responseData {
                    self.addressListingBaseVM = addressModel
                    if let address = addressModel.addresses {
                        if self.page == 1 {
                            self.address = []
                        }
                        if address.count > 0 {
                            self.page += 1
                        }
                        self.address.append(contentsOf: address)
                        self.delegate?.addressListing(_manager: self, didGetSuccessAddressListing: address)
                    }
                }
                self.delegate?.addressListing(_manager: self, didGetSuccessAddressListing: [])
            }
        }
    }
    
    
    //MARK:- Remove Address
    
    func removeAddressAPi(id: Int,indexPath: IndexPath) {
        YKNetworkHelper().makeAPIRequest(forAPI: .deletedAddress(id: id), successCompletion: { [weak self] (message) in
            guard let self = self else { return }
            self.delegate?.deleteAddress(_manager: self, removeAddressSuccessfully: message?.description ?? "", indexPath: indexPath)
        }, errorCompletion: { [weak self] (error) in
            guard let self = self else { return }
            self.delegate?.addressListing(_manager: self, didGetError: error)
        })
    }
    
    //MARK:- SetDefault Address
    
    func setUserDefaultAddress(id: Int,indexPath: IndexPath) {
        APIHelper.makeAPIRequest(forAPI: .setDefaultAddress(id: id), successCompletion: {[weak self] (response) in
            guard let `self` = self else { return }
            self.delegate?.addressListing(_manager: self, didSetDeafultAddress: response?.localizedDescription ?? "", indexPath: indexPath)
        }) { [weak self] (error) in
             guard let `self` = self else { return }
            self.delegate?.addressListing(_manager: self, didGetErrorForSetDeafultAddress: error)
        }
    }
    
    func setShippingAddress(shippingAddressId: Int, billingAddressId: Int, indexPath: IndexPath) {
        APIHelper.makeAPIRequest(forAPI: .setShippingAddress(billing_address_id: billingAddressId, shipping_address_id: shippingAddressId), successCompletion: { [weak self] (response) in
            guard let `self` = self else { return }
            self.delegate?.addressListing(_manager: self, didSetShippingAddress: response?.localizedDescription ?? "", indexPath: indexPath)
        }) { [weak self] (error) in
            guard let `self` = self else { return }
            self.delegate?.addressListing(_manager: self, didGetErrorForSetDeafultAddress: error)
        }
        
    }
    
    func setBillingAddress(billingAddressId: Int, indexPath: IndexPath) {
        APIHelper.makeAPIRequest(forAPI: .setBillingAddress(billing_address_id: billingAddressId), successCompletion: { [weak self] (response) in
            guard let `self` = self else { return }
            self.delegate?.addressListing(_manager: self, didSetShippingAddress: response?.localizedDescription ?? "", indexPath: indexPath)
        }) { [weak self] (error) in
            guard let `self` = self else { return }
            self.delegate?.addressListing(_manager: self, didGetError: error)
        }
        
    }
    
    
    
}

