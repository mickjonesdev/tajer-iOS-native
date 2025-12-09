//
//  AddressViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/14/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol AddressListingViewModelDelegate: AnyObject {
    func addressListing(_viewModel: AddressViewModel, didFetchAddressSuccessfully message: String?, indexPaths: [IndexPath])
    func addressListing(_viewModel: AddressViewModel, didGetErrorWithMessage error: YKApiError)
    func addressListing(_viewModel: AddressViewModel, didGetErrorWhileSetDefault error: YKApiError)
    func addressListing(_viewModel: AddressViewModel, didSetDeafultAddressSuccessfully message: String?, indexPaths: IndexPath)
    func addressListing(_viewModel: AddressViewModel, didSetShippingAddressSuccessfully message: String?,indexPaths: IndexPath)
    func deleteAddress(_viewModel: AddressViewModel, removeAddressSuccessfully message: String, indexPaths: IndexPath)
    func productListingDidRefreshed()
}



class AddressViewModel {
    
    //MARK:- Variables
    lazy var controller: YKAddressListManager = {
        return YKAddressListManager(withDelegate: self)
    }()
    
    private weak var delegate: AddressListingViewModelDelegate?
    
    init(withDelegate: AddressListingViewModelDelegate) {
        self.delegate = withDelegate
    }
    
    var addressListingCellVMs: [AddressCellVM] = []
    
    
    func fetchAddressList() {
        controller.page = 1
        controller.fetchAddressListing()
    }
    
    func removeAddressApi(id: Int,indexPath: IndexPath) {
        Utils.showLoading()
        controller.removeAddressAPi(id: id, indexPath: indexPath)
    }
    
    func setDefaultAddress(id: Int, indexPath: IndexPath) {
        Utils.showLoading()
        controller.setUserDefaultAddress(id: id, indexPath: indexPath)
    }
   
    func setShippingAddress(shippingAddressId: Int, billingAddressId: Int, indexPath: IndexPath) {
        Utils.showLoading()
        controller.setShippingAddress(shippingAddressId: shippingAddressId, billingAddressId: billingAddressId, indexPath: indexPath)
    }
    
    func setBillingAddress(billingAddressId: Int, indexPath: IndexPath) {
        Utils.showLoading()
        controller.setBillingAddress( billingAddressId: billingAddressId, indexPath: indexPath)
    }
    
    
   
    private func createIndexPaths() {
        if self.addressListingCellVMs.count < controller.address.count {
            addressListingCellVMs = controller.address.map({AddressCellVM(address: $0)})
            self.delegate?.productListingDidRefreshed()
        } else {
            let newAddress = controller.address[addressListingCellVMs.count...]
            let newAddressCellVMs = newAddress.map({AddressCellVM(address: $0)})
            let newIndexPaths = newAddressCellVMs.enumerated().map {
                IndexPath(item: self.addressListingCellVMs.count + $0.offset, section: 0)
            }
            self.addressListingCellVMs.append(contentsOf: newAddressCellVMs)
            self.delegate?.addressListing(_viewModel: self, didFetchAddressSuccessfully: nil, indexPaths: newIndexPaths)
        }
        
    }
    
}



//MARK:- AddressManager Delegate Methods



extension AddressViewModel: AddressListingManagerDelgate {
    func addressListing(_manager: YKAddressListManager, didGetErrorForSetDeafultAddress error: YKApiError){
        self.delegate?.addressListing(_viewModel: self, didGetErrorWhileSetDefault: error)
    }
    func deleteAddress(_manager: YKAddressListManager, removeAddressSuccessfully message: String, indexPath: IndexPath) {
        self.delegate?.deleteAddress(_viewModel: self, removeAddressSuccessfully: message, indexPaths: indexPath)
    }
    
    func addressListing(_manager: YKAddressListManager, didGetError error: YKApiError) {
        self.delegate?.addressListing(_viewModel: self, didGetErrorWithMessage: error)
    }
    
    func addressListing(_manager: YKAddressListManager, didGetSuccessAddressListing product: [AddressListingDataModel]) {
        createIndexPaths()
    }
    
    func addressListing(_manager: YKAddressListManager, didSetDeafultAddress message: String, indexPath: IndexPath) {
        self.delegate?.addressListing(_viewModel: self, didSetDeafultAddressSuccessfully: message, indexPaths: indexPath)
    }
    
    func addressListing(_manager: YKAddressListManager, didSetShippingAddress message: String, indexPath: IndexPath) {
        self.delegate?.addressListing(_viewModel: self, didSetShippingAddressSuccessfully: message, indexPaths: indexPath)
    }
    
    
    
    
}
