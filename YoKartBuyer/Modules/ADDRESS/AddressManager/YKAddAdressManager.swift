//
//  YKAddAdressManager.swift
//  YoKartBuyer
//
//  Created by Mac on 9/14/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol AddAddressManagerDelegate {
     func addAddress(_manager: YKAddAdressManager, didGetError error: YKApiError)
     func addAddress(_manager: YKAddAdressManager, didAddAddressSuccessfully message: String)
    
}

class YKAddAdressManager {
    
    
    //MARK:- Variables
    
    private  var delegate: AddAddressManagerDelegate?
    
    var addAddressDataModel  = AddAddressModel()
    
    init(withDelegate: AddAddressManagerDelegate) {
        self.delegate = withDelegate
    }
    
    lazy var addressParams: AddAddressModel = { [unowned self] in
        let addressModel = AddAddressModel()
        return addressModel
        }()
    
    
    //MARK:- ADD ADDRESs
    
    func addUserAddress() {
        YKNetworkHelper().makeAPIRequest(forAPI: .addUserAddress(addressModel: addAddressDataModel), successCompletion: { [weak self] (message) in
            guard let self = self else { return }
            self.delegate?.addAddress(_manager: self, didAddAddressSuccessfully: message ?? "")
        }) { [weak self] (error) in
            guard let self = self else { return }
            self.delegate?.addAddress(_manager: self, didGetError: error)
        }
    }
    
    
}
