//
//  BankTransferViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/25/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

enum OpenBankTransferPage {
    case fromCheckout
    case fromOrderDetails
}


enum BankTransferTFTypes {
    case paymentMethod
    case transcationId
    case amount
    case comment
    
    
    var title: String {
        switch self {
            
        case .paymentMethod:
            return "app_payment_method".localized
        case .transcationId:
            return "app_transaction_id".localized
        case .amount:
            return "app_label_amount".localized
        case .comment:
            return "app_comment".localized
            
        }
    }
    
}

enum BankTransferValidationErrors: Error, LocalizedError {
    case paymentMethodRequired
    case transcationIdRequired
    case amountRequired
    case multipleError(error: [BankTransferValidationErrors])
    
    var errorDescription: String? {
        switch self {
            
        case .paymentMethodRequired:
            return "app_please_enter_payment_method_name".localized
        case .transcationIdRequired:
            return "app_please_enter_transcation_id".localized
        case .amountRequired:
            return "app_error_enter_amount".localized
        case .multipleError:
            return nil
            
        }
    }
    
}


protocol BankTransferViewModelDelegate: AnyObject {
    func bankTransfer(_ manager: BankTransferViewModel, didSentBankTrnasferRequestSuccessfully message: String)
    func bankTransfer(_ mananger: BankTransferViewModel, didGetErrorWithMessage error: YKApiError)
    func bankTransfer(_manager: BankTransferViewModel, didfetchBankTrnasferDetails message: String)
}


class BankTransferViewModel {
    
    //MARK:- Variables
    
    weak var delegate: BankTransferViewModelDelegate?
    
    var paymentMethodTF = BankTransferTextFieldVM(type: .paymentMethod)
    var transIdTF = BankTransferTextFieldVM(type: .transcationId)
    var amountTF = BankTransferTextFieldVM(type: .amount)
    var multipleError: [BankTransferValidationErrors] = []
    
    var pluginDetails: PluginDeatilsModel?
    
    lazy var controller: BankTransferManager = {
        let manager = BankTransferManager(withDelegate: self)
        return manager
    }()
    
    
    init(withDelegate delegate: BankTransferViewModelDelegate?) {
        self.delegate = delegate
    }
    
    //MARK:- Set Data
    func setupBankTransferData(value: String, textFieldType:  BankTransferTFTypes) {
        switch textFieldType {
            
        case .paymentMethod:
            controller.banktransferModel.paymentMethod = value
        case .transcationId:
            controller.banktransferModel.transcationId = value
        case .amount:
            controller.banktransferModel.amount = value
        case .comment:
            controller.banktransferModel.comment = value
        }
        
    }
    
    //MARK:- API Call
    
    func tranferMoneyWithOutValidation() {
        Utils.showLoading()
        controller.bankTransferAPI()
        
    }
    
    func fetchPluginDetails(pluginCode: String) {
        Utils.showLoading()
        controller.fetchSellerAccountDetails(pluginCode: pluginCode)
    }
    
    
    func paymnetTransferByBank() throws {
        try submitBankTrnasferForm()
        Utils.showLoading()
        controller.bankTransferAPI()
    }
    
    
    //MARK:- Check Validations
    
    func submitBankTrnasferForm() throws {
        multipleError = []
        
        if ((controller.banktransferModel.paymentMethod?.emptyIsNIL) == nil) {
            paymentMethodTF.error = .paymentMethodRequired
            multipleError.append(.paymentMethodRequired)
        }
        
        
        if ((controller.banktransferModel.transcationId?.emptyIsNIL) == nil) {
            transIdTF.error =  .transcationIdRequired
            multipleError.append(.transcationIdRequired)
        }
        
        if ((controller.banktransferModel.amount?.emptyIsNIL) == nil) {
            amountTF.error =  .amountRequired
            multipleError.append(.amountRequired)
        }
        
        if multipleError.count != 0 {
            throw BankTransferValidationErrors.multipleError(error: multipleError)
            
        }
        
    }
    
    
    
}


class BankTransferTextFieldVM {
    var error: BankTransferValidationErrors?
    var textFieldType: BankTransferTFTypes
    
    init(type: BankTransferTFTypes) {
        self.textFieldType = type
    }
}


//MARK:- Manager Delegate Method

extension BankTransferViewModel: BankTransferManagerDelegate {
    func bankTransfer(_ manager: BankTransferManager, didSentBankTrnasferRequestSuccessfully message: String) {
        self.delegate?.bankTransfer(self, didSentBankTrnasferRequestSuccessfully: message)
    }
    
    func bankTransfer(_ mananger: BankTransferManager, didGetErrorWithMessage error: YKApiError) {
        self.delegate?.bankTransfer(self, didGetErrorWithMessage: error)
    }
    
    func bankTransfer(_manager: BankTransferManager, didfetchBankTrnasferDetails message: String) {
        pluginDetails = controller.pluginDetails
        self.delegate?.bankTransfer(_manager: self, didfetchBankTrnasferDetails: message)
    }
    
    
}
