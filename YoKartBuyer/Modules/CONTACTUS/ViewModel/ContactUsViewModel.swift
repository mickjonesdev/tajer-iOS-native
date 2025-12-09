import Foundation

protocol ContactUsViewModelDelegate: AnyObject {
    func contactUs(_ viewModel: ContactUsViewModel, didSentContactRequestSuccessfully message: String)
    func contactUs(_ viewModel: ContactUsViewModel, didGetErrorWithMessage error: YKApiError)
}

enum ContactUsFields : Int {
    case fullname
    case email
    case phone
    case message
    
    var title : String {
        switch self {
        case .fullname:
            return "app_labelname".localized
        case .email:
            return "app_email".localized
        case .phone:
            return "app_phone_number".localized
        case .message:
            return "Message"
        }
    }
}

class ContactUsTextFieldViewModel {
    
    var error : ContactUsValidationError?
    var textFieldType : ContactUsFields
    
    init(type : ContactUsFields) {
        self.textFieldType = type
    }
}

class ContactUsViewModel {
    
    
    //MARK:- VARIABLE'S
    weak var delegate: ContactUsViewModelDelegate?
    
    lazy var controller: YKContactUsManager = {
        let manager = YKContactUsManager(withDelegate: self)
        return manager
    }()
    
    var viewTextFieldFullName = ContactUsTextFieldViewModel(type: .fullname)
    var viewTextFieldEmail = ContactUsTextFieldViewModel(type: .email)
    var viewTextFieldPhone = ContactUsTextFieldViewModel(type: .phone)
    var viewMessageTxtView = ContactUsTextFieldViewModel(type: .message)
    private weak var delegateVC : ContactUsViewController?
    
    init(withDelegate: ContactUsViewModelDelegate, delegate : ContactUsViewController) {
        self.delegate = withDelegate
        self.delegateVC = delegate
    }
    
    
    //MARK:- Set ContactView ModelData
    func updateDialCode(_ code: String) {
        controller.contactformModel.dialCode = code
    }
    
    func updateAgreeToTerms(_ value: Int) {
        controller.contactformModel.agree = value
    }
    
    func setupModelData(value: String, txtFieldType type: ContactUsFields) {
        switch type {
             
        case .fullname:
            controller.contactformModel.full_name = value
        case .email:
            controller.contactformModel.email = value
        case .phone:
            controller.contactformModel.phone_number = value
        case .message:
            controller.contactformModel.message = value
        }
    }
    
    func submitContactUsForm() {
        Utils.showLoading()
        controller.submitContactUsForm()
    }
    
    func validateForm() throws {
        
        var multipleError = [ContactUsValidationError]()
        
        if controller.contactformModel.full_name?.emptyIsNIL == nil {
            multipleError.append(.fullNameRequired)
        }
        
        if controller.contactformModel.email?.emptyIsNIL == nil {
            multipleError.append(.emailRequired)
        }
        
        if let email = controller.contactformModel.email?.emptyIsNIL {
            if !email.isValidEmail {
                multipleError.append(.validEmail)
            }
        }
        
        if controller.contactformModel.phone_number?.emptyIsNIL == nil {
            multipleError.append(.phoneRequired)
        }
        
        if controller.contactformModel.message?.emptyIsNIL == nil {
            multipleError.append(.messageRequired)
        }
        
        if controller.contactformModel.agree?.toString.emptyIsNIL == nil {
            multipleError.append(.agreeTermsRequired)
        }
        
        if multipleError.count > 0 {
            throw ContactUsValidationError.multiple(multipleError)
        }
    }
    
    func tryValidateContactUsForm()-> Bool {
        do {
            try validateForm()
            print("SUCCESS!!!!")
            return true
            
        } catch let error {
            guard let formError = error as? ContactUsValidationError else {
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
                    case .phoneRequired:
                        self.viewTextFieldPhone.error = error
                    case .messageRequired:
                        self.viewMessageTxtView.error = error
                    case .agreeTermsRequired:
                        self.delegateVC?.showToast(withMessage: error.localizedDescription)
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
extension ContactUsViewModel: ConatctUsManagerDelegate {
    func contactUsManger(_manager: YKContactUsManager, didSentContactRequestSuccessfully message: String) {
        self.delegate?.contactUs(self, didSentContactRequestSuccessfully: message)
    }
    
    func conatctUsManager(_manager: YKContactUsManager, didGetErrorWithMessage error: YKApiError) {
        self.delegate?.contactUs(self, didGetErrorWithMessage: error)
    }
}
