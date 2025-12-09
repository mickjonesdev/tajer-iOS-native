//
//  ChangePasswordVM.swift
//  YoKartBuyer
//
//  Created by Mac on 9/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

protocol ChangePasswordVMDelegate: AnyObject {
    func changePassword(_viewModel: ChangePasswordViewModel, didChangePswrdSudccessfully message: String)
    func changePassword(_viewModel : ChangePasswordViewModel,didGetErrorType error : YKApiError)
}


enum ChangePasswordFormTypeTF {
    case currentPswrd
    case newPaswrd
    case confirmPswrd
}


enum ChangePasswordValidationsErrors: Error, LocalizedError {
    case currentPswrdRequired
    case newPasswordRequired
    case strongPswrd
    case confirmPasswordRequired
    case passwordDoesNotMatch
   
    case multipleError(error: [ChangePasswordValidationsErrors])
    
    
    var errorDescription: String? {
        switch self {
            
        case .currentPswrdRequired:
            return "app_please_enter_your_current_password".localized
        case .confirmPasswordRequired:
            return "app_please_enter_your_confirm_password".localized
        case .passwordDoesNotMatch:
           return "app_confirm_password_does_not_match".localized
        case .newPasswordRequired:
            return "app_please_enter_your_new_password".localized
        case .strongPswrd:
             return "app_password_must_be_atleast_eight_characters_long_and_alphanumberic".localized
        case .multipleError:
            return nil
        
        }
    }
    
    
}

class ChangePswrdTextFieldVM {
    var error: ChangePasswordValidationsErrors?
    var textFieldType: ChangePasswordFormTypeTF
    
    init(type: ChangePasswordFormTypeTF) {
        self.textFieldType = type
    }
    
}


class ChangePasswordViewModel {
    
    //MARK:- Variables
    
    var currentPswrdTF = ChangePswrdTextFieldVM(type: .currentPswrd)
    var newPswrdTF     = ChangePswrdTextFieldVM(type: .newPaswrd)
    var confirmPswrdTF = ChangePswrdTextFieldVM(type: .confirmPswrd)
    
    var multipleError: [ChangePasswordValidationsErrors] = []
    
    weak var delegate: ChangePasswordVMDelegate?
    
    lazy var controller: YKChangePswrdManager = {
        let manager = YKChangePswrdManager(withDelegate: self)
        return manager
    }()
    
    //MARK:- INIT
    
    init(withDelegate: ChangePasswordVMDelegate) {
        self.delegate = withDelegate
    }
    
    func userchangePassword() throws {
        try changePswrdValidations()
        Utils.showLoading()
        controller.changeUserPassword()
    }
    
    // MARK:- CheckValidation
    
    func changePswrdValidations() throws {
        multipleError.removeAll()
      
            if ((controller.changePswrdModel.currentPswrd?.emptyIsNIL) == nil) {
                currentPswrdTF.error = .currentPswrdRequired
                 multipleError.append(.currentPswrdRequired)
            }
       
       
        if ((controller.changePswrdModel.newPswrd?.emptyIsNIL) == nil) {
            newPswrdTF.error = .newPasswordRequired
            multipleError.append(.newPasswordRequired)
        }
        
        if let newPswrd = controller.changePswrdModel.newPswrd?.emptyIsNIL {
            if newPswrd.count < 8 {
                newPswrdTF.error = .strongPswrd
                multipleError.append(.strongPswrd)
            }
        }
        
        
        if ((controller.changePswrdModel.confirmPswrd?.emptyIsNIL) == nil) {
            confirmPswrdTF.error =  .confirmPasswordRequired
            multipleError.append(.confirmPasswordRequired)
        }
        
        if controller.changePswrdModel.confirmPswrd != controller.changePswrdModel.newPswrd {
            confirmPswrdTF.error = .passwordDoesNotMatch
             multipleError.append(.passwordDoesNotMatch)
        }
        
        if multipleError.count != 0 {
            throw ChangePasswordValidationsErrors.multipleError(error: multipleError)
        }
    }
    
    func setModelData(value: String?, textFieldType tfType: ChangePasswordFormTypeTF) {
        switch tfType {
            
        case .currentPswrd:
            controller.changePswrdModel.currentPswrd = value
        case .newPaswrd:
            controller.changePswrdModel.newPswrd = value
        case .confirmPswrd:
            controller.changePswrdModel.confirmPswrd = value
        
        }
    }
}


//MARK:- Change Password Manager Delegate

extension ChangePasswordViewModel: ChangePasswordManagerDelegate {
    func changePassword(_manager: YKChangePswrdManager, didChangePswrdSudccessfully message: String) {
        self.delegate?.changePassword(_viewModel: self, didChangePswrdSudccessfully: message)
    }
    
    func changePassword(_manger: YKChangePswrdManager, didGetErrorType error: YKApiError) {
        self.delegate?.changePassword(_viewModel: self, didGetErrorType: error)
        
    }
}


