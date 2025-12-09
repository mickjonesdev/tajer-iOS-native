//
//  BankTransferManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/25/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation




protocol BankTransferManagerDelegate: AnyObject {
    func bankTransfer(_ manager: BankTransferManager, didSentBankTrnasferRequestSuccessfully message: String)
    func bankTransfer(_ mananger: BankTransferManager, didGetErrorWithMessage error: YKApiError)
    func bankTransfer(_manager: BankTransferManager, didfetchBankTrnasferDetails message: String)
}


class BankTransferManager {
    
    //MARK:- Variables
    
   var banktransferModel: BankTranferModel = BankTranferModel()
    
    weak var delegate: BankTransferManagerDelegate?
    
    var pluginDetails: PluginDeatilsModel?

    
    init(withDelegate delegate: BankTransferManagerDelegate?) {
        self.delegate = delegate
    }
    
    
    func bankTransferAPI() {
        APIHelper.makeAPIRequest(forAPI: .bankTransferAPi(model: banktransferModel), successCompletion: { [weak self] (sucessMsg) in
            guard let `self` = self else { return }
            self.delegate?.bankTransfer(self, didSentBankTrnasferRequestSuccessfully: sucessMsg?.localizedDescription ?? "")
        }) { [weak self](error) in
            guard let `self` = self else { return }
            self.delegate?.bankTransfer(self, didGetErrorWithMessage: error)
        }
        
    }
    
    func fetchSellerAccountDetails(pluginCode: String) {
        APIHelper.makeAPIRequest(forAPI: .fetchPluginDetails(pluginCode: pluginCode), responseType: PluginDeatilsModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.bankTransfer(self, didGetErrorWithMessage: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.pluginDetails = response
                }
                self.delegate?.bankTransfer(_manager: self, didfetchBankTrnasferDetails: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    
    
}


