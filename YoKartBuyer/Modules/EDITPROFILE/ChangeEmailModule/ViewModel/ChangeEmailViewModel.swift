//
//  ChangeEmailViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

protocol ChangeEmailVMDelegate: AnyObject {
    func changeEmail(_viewModel: ChangeEmailViewModel, didChangeEmailSuccessfully message: String)
    func changeEmail(_viewModel : ChangeEmailViewModel,didGetErrorType error : YKApiError)
}


enum ChangeEmailFormTypeTF {
    case newEmail
    case confirmEmail
    case password
}


 enum ChangeOrUpdateEmailValidationErrors: Error, LocalizedError {
    case newEmailRequried
    case validEmailRequried
    case confirmEmailRequried
    case emailDoesNotMatch
    case passwordRequired
    case multipleError(error: [ChangeOrUpdateEmailValidationErrors])
    
    
    var errorDescription: String? {
        switch self {
            
        case .newEmailRequried:
            return "app_please_enter_your_new_email".localized
        case .validEmailRequried:
            return "app_please_enter_valid_email".localized
        case .confirmEmailRequried:
           return "app_please_enter_confirm_email".localized
        case .emailDoesNotMatch:
            return "app_confirm_email_does_not_match".localized
        case .passwordRequired:
             return "app_please_enter_your_password".localized
        case .multipleError:
            return nil
        
        }
    }
}

class ChangeEmailTextFieldVM {
    var error: ChangeOrUpdateEmailValidationErrors?
    var textFieldType: ChangeEmailFormTypeTF
    
    init(type: ChangeEmailFormTypeTF) {
        self.textFieldType = type
    }
    
}


class ChangeEmailViewModel {
    
    //MARK:- Variables
    
    var newEmailTF = ChangeEmailTextFieldVM(type: .newEmail)
    var confirmEmailTF     = ChangeEmailTextFieldVM(type: .confirmEmail)
    var PswrdTF = ChangeEmailTextFieldVM(type: .password)
    
    var multipleError: [ChangeOrUpdateEmailValidationErrors] = []
    
    weak var delegate: ChangeEmailVMDelegate?
    
    lazy var controller: YKChangeEmailManager = {
        let manager = YKChangeEmailManager(withDelegate: self)
        return manager
    }()
    
    init(withDelegate: ChangeEmailVMDelegate) {
        self.delegate = withDelegate
    }
    
    
    func changeUserEmail(email:String) throws {
        try changeEmailValidations()
        Utils.showLoading()
        controller.changeUserEmail(email:email)
    }
    
    
    //MARK:- Setup Model Data
    
    func setModelData(value: String?, textFieldType tfType: ChangeEmailFormTypeTF) {
        switch tfType {
        
        case .newEmail:
            controller.emailFormModel.newEmail = value
        case .confirmEmail:
            controller.emailFormModel.confirmEmail = value
        case .password:
            controller.emailFormModel.password = value
        }
    }
    
    func changeEmailValidations() throws {
        
        multipleError.removeAll()
        if ((controller.emailFormModel.newEmail?.emptyIsNIL) == nil) {
            newEmailTF.error = .newEmailRequried
            multipleError.append(.newEmailRequried)
        }
        
        if let newEmail = controller.emailFormModel.newEmail?.emptyIsNIL {
            if !newEmail.isValidEmail {
                newEmailTF.error = .validEmailRequried
                multipleError.append(.validEmailRequried)
            }
        }
        
        if ((controller.emailFormModel.confirmEmail?.emptyIsNIL) == nil) {
            confirmEmailTF.error =  .confirmEmailRequried
            multipleError.append(.confirmEmailRequried)
        }
        
        if let newEmail = controller.emailFormModel.newEmail , let confirmEmail = controller.emailFormModel.confirmEmail {
            if newEmail != confirmEmail {
                confirmEmailTF.error = .emailDoesNotMatch
                multipleError.append(.emailDoesNotMatch)
            }
        }
        
        if ((controller.emailFormModel.password?.emptyIsNIL) == nil) {
            PswrdTF.error =  .passwordRequired
            multipleError.append(.passwordRequired)
        }
        
        if multipleError.count != 0 {
            throw ChangeOrUpdateEmailValidationErrors.multipleError(error: multipleError)
                
        }
    }
    
    
}

//MARK:- ChangeEmail Manager Delegate Methods

extension ChangeEmailViewModel: ChangeEmailManagerDelegate {
    func changeEmail(_manager: YKChangeEmailManager, didChangeEmailSuccessfully message: String) {
        self.delegate?.changeEmail(_viewModel: self, didChangeEmailSuccessfully: message)
    }
    
    func changeEmail(_manger: YKChangeEmailManager, didGetErrorType error: YKApiError) {
        self.delegate?.changeEmail(_viewModel: self, didGetErrorType: error)
    }
    
    
}

