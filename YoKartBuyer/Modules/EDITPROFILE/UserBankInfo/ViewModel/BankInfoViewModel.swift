//
//  BankInfoViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol BankInfoViewModelDelegate: AnyObject {
    func bankInfo(_viewModel: BankInfoViewModel, didAddBankInfoSuccessfully message: String)
    func bankInfo(_viewModel : BankInfoViewModel,didGetErrorType error : YKApiError)
    
}


enum BankInfoFormTypeTF {
    case bankName
    case holderName
    case accountNumber
    case ifscCode
    case bankAdress
}

enum BankInfoValidationErrors: Error, LocalizedError {
    case bankNameRequired
    case holderNameRequired
    case accountNumberRequired
    case ifscCodeRequired
    case multipleError(error: [BankInfoValidationErrors])
    
    var errorDescription: String? {
        switch self {
            
        case .bankNameRequired:
            return "app_please_enter_bank_name".localized
        case .holderNameRequired:
            return "app_please_enter_account_holder_name".localized
        case .accountNumberRequired:
            return "app_please_enter_account_number".localized
        case .ifscCodeRequired:
            return "app_please_enter_IFSC_code".localized
        case .multipleError:
            return nil
            
        }
    }
    
}

class BankInfoTextFieldVM {
    var error: BankInfoValidationErrors?
    var textFieldType: BankInfoFormTypeTF
    
    init(type: BankInfoFormTypeTF) {
        self.textFieldType = type
    }
}



class BankInfoViewModel {
    
    //MARK:- Variables
    
    var bankNameTF = BankInfoTextFieldVM(type: .bankName)
    var accountHolderNameTF = BankInfoTextFieldVM(type: .holderName)
    var accountNumberTF = BankInfoTextFieldVM(type: .accountNumber)
    var ifscCodeTF = BankInfoTextFieldVM(type: .ifscCode)
    
    var multipleError: [BankInfoValidationErrors] = []
    
    var delegate: BankInfoViewModelDelegate?
    
    
    //MARK:- INIT
    
    init(withDelegate: BankInfoViewModelDelegate) {
        self.delegate = withDelegate
    }
    
    
    lazy var controller: YKBankInfoManager = {
        let manager = YKBankInfoManager(withDelegate: self)
        return manager
    }()
    

    func setupBankInfoData(value: String?, textfieldtype tftype: BankInfoFormTypeTF) {
        switch tftype {
            
        case .bankName:
            controller.bankInfoModel.ub_bank_name = value
        case .holderName:
            controller.bankInfoModel.ub_account_holder_name = value
        case .accountNumber:
            controller.bankInfoModel.ub_account_number = value
        case .ifscCode:
            controller.bankInfoModel.ub_ifsc_swift_code = value
        case .bankAdress:
            controller.bankInfoModel.ub_bank_address = value
        }
    }
    
    
    
    func updateBankInformation() throws {
        try submitBankInfoValidations()
        Utils.showLoading()
        controller.updateBankInfo()
    }
    
    
    
    func submitBankInfoValidations() throws {
        
        multipleError = []
        
        if ((controller.bankInfoModel.ub_bank_name?.emptyIsNIL) == nil) {
            bankNameTF.error = .bankNameRequired
            multipleError.append(.bankNameRequired)
        }
        
        
        if ((controller.bankInfoModel.ub_account_holder_name?.emptyIsNIL) == nil) {
            accountHolderNameTF.error =  .holderNameRequired
            multipleError.append(.holderNameRequired)
        }
        
        if ((controller.bankInfoModel.ub_account_number?.emptyIsNIL) == nil) {
            accountNumberTF.error =  .accountNumberRequired
            multipleError.append(.accountNumberRequired)
        }
        
        if ((controller.bankInfoModel.ub_ifsc_swift_code?.emptyIsNIL) == nil) {
            ifscCodeTF.error =  .ifscCodeRequired
            multipleError.append(.ifscCodeRequired)
        }
        
        if multipleError.count != 0 {
            throw BankInfoValidationErrors.multipleError(error: multipleError)
            
        }
    }
}

//MARK:- Delegate Methods

extension BankInfoViewModel: YKBankInfoManagerDelegate {
    func bankInfo(_manager: YKBankInfoManager, didAddBankInfoSuccessfully message: String) {
        self.delegate?.bankInfo(_viewModel: self, didAddBankInfoSuccessfully: message)
    }
    
    func bankInfo(_manger: YKBankInfoManager, didGetErrorType error: YKApiError) {
        self.delegate?.bankInfo(_viewModel: self, didGetErrorType: error)
    }
    
    
}
