import Foundation
import UIKit
//import RecaptchaEnterprise

enum RegisterFields : Int {
    case name
    case username
    case email
    case phone
    case password
    case confirm_password
    case terms_and_conditions
    
    var title : String {
        
        switch self {
        case .name:
            return "app_labelname".localized
        case .username:
            return "app_username".localized
        case .email:
            return "app_email".localized
        case .phone:
            return "app_phone_number".localized
        case .password:
            return "app_password".localized
        case .confirm_password:
            return "app_confirm_password".localized
        case .terms_and_conditions:
            return " "
        }
    }
    
    var placeHolder : String {
        
        switch self {
        case .name:
            return "app_please_enter_your_name".localized
        case .username:
            return "app_please_enter_your_username".localized
        case .email:
            return "app_please_enter_your_email_address".localized
        case .phone:
            return "app_please_enter_phone_number".localized
        case .password:
            return "app_please_enter_your_password".localized
        case .confirm_password:
            return "app_please_enter_your_confirm_password".localized
        case .terms_and_conditions:
            return " "
        }
    }
    
    var isSecureTextEntry: Bool {
        switch self {
        case .name, .username, .email, .terms_and_conditions, .phone:
            return false
        case .password, .confirm_password:
            return true
        }
    }
    
    var keyboardType: UIKeyboardType {
        switch self {
        case .name, .password, .username, .confirm_password, .terms_and_conditions:
            return .default
        case .email:
            return .emailAddress
        case .phone:
            return .numberPad
        }
    }
    
}

enum placeHolder : Int{
    case name
    case userName
    case email
    case password
    case confirmPassword
    var title: String{
        switch self {
        case .name:
            return "app_please_enter_your_name".localized
        case .userName:
            return "app_please_enter_your_username".localized
        case .email:
            return "app_please_enter_your_email_address".localized
        case .password:
            return "app_please_enter_your_password".localized
        case .confirmPassword:
            return "app_please_enter_confirm_password".localized
        }
    }
}
// MARK:- CELL_VIEW_MODEL

class RegisterFieldsTVCellViewModel {
    
    var textValue: String? {
        get {
            return valueGetBlock?(fieldType)
        } set {
            valueSetBlock?(fieldType, newValue)
        }
    }
    
    typealias TextFieldGetValueBlock = ((_ fieldType: RegisterFields)-> String?)
    typealias TextFieldSetValueBlock = ((_ fieldType: RegisterFields,_ value: String?)-> ())
    typealias TextFieldErrorBlock = ((_ error: Error?)-> ())
    
    var valueGetBlock: TextFieldGetValueBlock? = nil
    var valueSetBlock: TextFieldSetValueBlock? = nil
    var errorSetBlock: TextFieldErrorBlock? = nil
    var isSecureText: Bool
    
    var fieldType : RegisterFields
//    var placeholder : placeHolder
    var error : Error? {
        didSet {
            errorSetBlock?(error)
        }
    }
    
    init(_ type : RegisterFields, valueGetBlock: @escaping TextFieldGetValueBlock, valueSetBlock: @escaping TextFieldSetValueBlock) {
        self.fieldType = type
        self.valueGetBlock = valueGetBlock
        self.valueSetBlock = valueSetBlock
        self.isSecureText = type.isSecureTextEntry
    }
}

protocol RegisterViewModelDelegate: AnyObject {
    
    func signupManger(_manager: RegisterViewModel, didSignupSuccessfully message: String)
    func signupManger(_manager: RegisterViewModel, didGetErrorWithMessage error: YKApiError)
}


// MARK:- CONTROLLER_VIEW_MODEL
class RegisterViewModel : NSObject {
    
    //MARK:- VARIABLE'S
    var registerFieldType : [RegisterFieldsTVCellViewModel] = []
    var isComingFromLogin: Bool = false
    
    private weak var delegate: RegisterViewModelDelegate?
    private weak var delegateVC : RegisterViewController?
    
    lazy var controller: YKRegisterUserManager = {
        let manager = YKRegisterUserManager(withDelegate: self)
        return manager
    }()
//    var recaptchaClient: RecaptchaClient?
    
    //MARK:- INIT
    init(delegateVC : RegisterViewController, delegate :RegisterViewModelDelegate ) {
        self.delegateVC = delegateVC
        self.delegate = delegate
    }
    
    //MARK:- GENERAL_FUNCTIONS
    func addFieldsForSignupForm() {
        if !isComingFromLogin {
            if controller.registerDataModel.signUpWithPhone == 1 {
                let fieldsTypes: [RegisterFields] = [.name, .username, .phone,.terms_and_conditions]
                registerFieldType = fieldsTypes.map( { RegisterFieldsTVCellViewModel($0, valueGetBlock: getValue, valueSetBlock: setValue) })
            } else {
                let fieldsTypes: [RegisterFields] = [.name, .username, .email, .password, .confirm_password, .terms_and_conditions]
                registerFieldType = fieldsTypes.map( { RegisterFieldsTVCellViewModel($0, valueGetBlock: getValue, valueSetBlock: setValue) })
            }
        } else {
            let fieldsTypes: [RegisterFields] = [.name, .username, .terms_and_conditions]
            registerFieldType = fieldsTypes.map( { RegisterFieldsTVCellViewModel($0, valueGetBlock: getValue, valueSetBlock: setValue) })
        }
    }
    
    func numberOfRows() -> Int {
        return registerFieldType.count
    }
    
    func updateAgreeToTerms(_ value : Int) {
        controller.registerDataModel.agree = value
    }
    
    func updateDialCode(_ value : String, countryISO: String) {
        controller.registerDataModel.user_country_iso = countryISO
        controller.registerDataModel.user_dial_code = value
    }
    
    func updateSignMeUp(_ value : Int) {
        controller.registerDataModel.user_newsletter_signup = value
    }
    
    func getValue(forFieldType fieldType: RegisterFields)-> String? {
        switch fieldType {
        case .name:
            return controller.registerDataModel.name
        case .username:
            return controller.registerDataModel.user_name
        case .email:
            return controller.registerDataModel.email
        case .phone:
            return controller.registerDataModel.phone
        case .password:
            return controller.registerDataModel.password
        case .confirm_password:
            return controller.registerDataModel.confirm_password
        case .terms_and_conditions:
            return ""
        }
    }
    
    func setValue(forFieldType fieldType: RegisterFields, value: String?) {
        switch fieldType {
        case .name:
            controller.registerDataModel.name = value
        case .username:
            controller.registerDataModel.user_name = value
        case .email:
            controller.registerDataModel.email = value
        case .phone:
            controller.registerDataModel.phone = value
        case .password:
            controller.registerDataModel.password = value
        case .confirm_password:
            controller.registerDataModel.confirm_password = value
        case .terms_and_conditions:
            break
        }
    }
    
//    func getRecaptchaToken(completion: @escaping (String?) -> ()) {
//        Task {
//            do {
//                self.recaptchaClient = try await Recaptcha.fetchClient(withSiteKey: "6LdTt0srAAAAAItpIKX54itniWEHx8zuabkSJCdk")
//                guard let recaptchaClient = recaptchaClient else {
//                    print("RecaptchaClient creation failed.")
//                    return
//                }
//                Task {
//                    do {
//                        let token = try await recaptchaClient.execute(withAction: RecaptchaAction.login)
//                        print(token)
//                        completion(token)
//                    } catch let error as RecaptchaError {
//                        print(error.errorMessage)
//                        completion(nil)
//                    }
//                }
//            } catch let error as RecaptchaError {
//                print("RecaptchaClient creation error: \(String(describing: error.errorMessage)).")
//            }
//        }
//    }
    
    func tryValidateSignupForm() {
        do {
            try controller.registerDataModel.validateForm()
            
            print("SUCCESS!!!!")
            Utils.showLoading(forTargetVC: delegateVC)
//            getRecaptchaToken { [self] token in
//                guard let recaptchaToken = token else { return }
//                controller.registerDataModel.recaptchaToken = recaptchaToken
                controller.submitegisterUserForm()
//            }
            
        } catch let error {
            guard let formError = error as? RegisterValidationError else {
                self.delegateVC?.showAlert(message: error.localizedDescription)
                return
            }
            switch formError {
            case .multiple(let errors):
                errors.forEach { (error) in
                    if let textfieldType = self.getTextFieldTypeForError(error) {
                        if textfieldType == .terms_and_conditions {
                            self.delegateVC?.showToast(withMessage: error.localizedDescription)
                        }
                        registerFieldType.first(where: { $0.fieldType == textfieldType })?.error = error
                    }
                }
                
            default:
                self.delegateVC?.showAlert(message: formError.localizedDescription)
            }
        }
    }
    
    func getTextFieldTypeForError(_ error: RegisterValidationError)-> RegisterFields? {
        
        switch error {
        case .nameRequired:
            return .name
        case .userNameRequired:
            return .username
        case .emailRequired:
            return .email
        case .phoneRequired:
            return .phone
        case .enterValidEmail:
            return .email
        case .passwordRequired, .requiredValidPassword:
            return .password
        case .confirmPasswordRequired:
            return .confirm_password
        case .confirmPasswordNotMatched:
            return .confirm_password
        case .termsAndConditionsRequired:
            return .terms_and_conditions
        case .multiple(_):
            return nil
        }
    }
}

// MARK:- RegisterUserManagerDelegate'S
extension RegisterViewModel : RegisterUserManagerDelegate {
    
    func signupManger(_manager: YKRegisterUserManager, didSignupSuccessfully message: String) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegate?.signupManger(_manager: self, didSignupSuccessfully: message)
    }
    
    func signupManger(_manager: YKRegisterUserManager, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegate?.signupManger(_manager: self, didGetErrorWithMessage: error)
    }
}
