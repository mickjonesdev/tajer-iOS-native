//
//  RequestDataViewModel.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 15/07/22.
//  Copyright © 2022 FatBit.com. All rights reserved.
//

import Foundation

protocol RequestDataViewModelDelegate: class {
    func requestData(_ viewModel: RequestDataViewModel, didSentContactRequestSuccessfully message: String)
    func requestData(_ viewModel: RequestDataViewModel, didGetErrorWithMessage error: YKApiError)
}

enum RequestDataFields : Int {
    case fullname
    case email
    case message
    
    var title : String {
        switch self {
        case .fullname:
            return "app_labelname".localized
        case .email:
            return "app_email".localized
        case .message:
            return "Message"
        }
    }
}

class RequestDataTextFieldViewModel {
    
    var error : RequestDataValidationError?
    var textFieldType : RequestDataFields
    
    init(type : RequestDataFields) {
        self.textFieldType = type
    }
}

class RequestDataViewModel {
    
    
    //MARK:- VARIABLE'S
    weak var delegate: RequestDataViewModelDelegate?
    
    lazy var controller: YKRequestDataManager = {
        let manager = YKRequestDataManager(withDelegate: self)
        return manager
    }()
    
    var viewTextFieldFullName = RequestDataTextFieldViewModel(type: .fullname)
    var viewTextFieldEmail = RequestDataTextFieldViewModel(type: .email)
    var viewMessageTxtView = RequestDataTextFieldViewModel(type: .message)
    
    private weak var delegateVC : ReauestDataVC?
    
    init(withDelegate: RequestDataViewModelDelegate, delegate : ReauestDataVC) {
        self.delegate = withDelegate
        self.delegateVC = delegate
    }
    
    
    //MARK:- Set ContactView ModelData
    
    func setupModelData(value: String, txtFieldType type: RequestDataFields) {
        switch type {
        case .fullname:
            controller.requestDataModel.full_name = value
        case .email:
            controller.requestDataModel.email = value
        case .message:
            controller.requestDataModel.message = value
        }
    }
    
    
    func submitRequestDataForm() {
        Utils.showLoading()
        controller.submitRequestDataForm()
    }
    
    
    func validateForm() throws {
        
        var multipleError = [RequestDataValidationError]()
        
        if controller.requestDataModel.full_name?.emptyIsNIL == nil {
            multipleError.append(.fullNameRequired)
        }
        
        if controller.requestDataModel.email?.emptyIsNIL == nil {
            multipleError.append(.emailRequired)
        }
        
        if let email = controller.requestDataModel.email?.emptyIsNIL {
            if !email.isValidEmail {
                multipleError.append(.validEmail)
            }
        }
        
        if controller.requestDataModel.message?.emptyIsNIL == nil {
            multipleError.append(.messageRequired)
        }
        
        if multipleError.count > 0 {
            throw RequestDataValidationError.multiple(multipleError)
        }
    }
    
    
    func tryValidateRequestDataForm()-> Bool {
        do {
            try validateForm()
            print("SUCCESS!!!!")
            return true
            
        } catch let error {
            guard let formError = error as? RequestDataValidationError else {
                self.delegateVC?.showAlert(message: error.localizedDescription)
                return false
            }
            switch formError {
            case .multiple(let errors):
                errors.forEach { (error) in
                    switch error {
                    case .fullNameRequired:
                        self.viewTextFieldFullName.error = error
                    case .emailRequired:
                        self.viewTextFieldEmail.error = error
                    case .messageRequired:
                        self.viewMessageTxtView.error = error
                    case .multiple(_):
                        break
                    case .validEmail:
                        self.viewTextFieldEmail.error = error
                    }
              }
                self.delegateVC?.formDidGetError()
                
            default:
                self.delegateVC?.showAlert(message: formError.localizedDescription)
            }
            return false
        }
    }
}


//MARK:- ContactUs Manager Delegate Methods

extension RequestDataViewModel: RequestDataManagerDelegate {
    func requestDataManger(_manager: YKRequestDataManager, didSentContactRequestSuccessfully message: String) {
        self.delegate?.requestData(self, didSentContactRequestSuccessfully: message)
    }
    
    func requestDataManger(_manager: YKRequestDataManager, didGetErrorWithMessage error: YKApiError) {
       self.delegate?.requestData(self, didGetErrorWithMessage: error)
    }
}
