import Foundation
//import RecaptchaEnterprise

protocol LoginViewModelDelegate: AnyObject {
    func login(_ viewModel: LoginViewModel, didLoginSuccessfully message: String)
    func login(_ viewModel: LoginViewModel, didGetErrorWithMessage error: YKApiError, isUsingPhone: Int)
    
    func resendOtp(_viewModel: LoginViewModel, otpSentSuccessfully message: String)
    func resendOtp(_viewModel: LoginViewModel, DidGetErrorWithMessage error: YKApiError)
    //
    func resendLink(_viewModel: LoginViewModel, linkSentSuccessfully message: String)
    func resendLink(_viewModel: LoginViewModel, DidGetErrorWithMessage error: YKApiError)
    
    func getLoginOtp(_manager: LoginViewModel, sentSuccessfully message: String)
    func getLoginOtp(_manager: LoginViewModel, didGetErrorWithMessage error: YKApiError)
    
    func emailVerification(_viewModel: LoginViewModel, verifiedSuccessfully status: Int)
    func emailVerification(_viewModel: LoginViewModel, DidGetErrorWithMessage error: YKApiError)
}

enum LoginFields : Int {
    case username
    case password
    case phone
    
    var title : String {
        switch self {
        case .username:
            return "app_email".localized
        case .password:
            return  "app_password".localized
        case .phone:
            return "app_phone_number".localized
        }
    }
}

class LoginTextFieldViewModel {
    
    var error : LoginValidationError?
    var textFieldType : LoginFields
    
    init(type : LoginFields) {
        self.textFieldType = type
    }
}

class LoginViewModel {
    
    
    //MARK:- VARIABLE'S
    weak var delegate: LoginViewModelDelegate?
    
    lazy var controller: YKLoginManager = {
        let manager = YKLoginManager(withDelegate: self)
        return manager
    }()
    
    var verifiedEmailResponseModel: VerifyEmailResponse?
    var viewTextFieldUserName = LoginTextFieldViewModel(type: .username)
    var viewTextFieldPassword = LoginTextFieldViewModel(type: .password)
    var viewTextFieldPhone = LoginTextFieldViewModel(type: .phone)
    var isRegisterByPhone: Int = 0
    private weak var delegateVC : LoginVC?
//    var recaptchaClient: RecaptchaClient?

    //MARK:- INIT
    
//    init(withDelegate: LoginViewModelDelegate, delegate : LoginViewController) {
//        self.delegate = withDelegate
//        self.delegateVC = delegate
//    }
    
    init(withDelegate: LoginViewModelDelegate, delegate : LoginVC) {
        self.delegate = withDelegate
        self.delegateVC = delegate
    }
    
    //MARK:- Set ContactView ModelData
    
    func setupModelData(value: String, txtFieldType type: LoginFields) {
        switch type {
        
        case .username:
            controller.loginModel.username = value
        case .password:
            controller.loginModel.password = value
        case .phone:
            controller.loginModel.phone_number = value
        }
    }
    
    func userName() -> String {
        if controller.loginModel.isPhoneSelected {
            return controller.loginModel.phone_number ?? ""
        } else {
            return controller.loginModel.username ?? ""
        }
    }
    
    func resendOtp() {
        if let userId = unVerifiedUserID {
            Utils.showLoading()
            controller.resendOtp(userId: userId)
        }
    }
//
    func resendLink() {
        Utils.showLoading()
        controller.resendLink(emailId: controller.loginModel.username ?? "")
    }
    
    func validateForm() throws {
        var multipleError = [LoginValidationError]()
        
        if controller.loginModel.isPhoneSelected {
            if controller.loginModel.phone_number?.emptyIsNIL == nil {
                multipleError.append(.phoneRequired)
            }
        } else {
            if controller.loginModel.username?.emptyIsNIL == nil {
                multipleError.append(.userNameRequired)
            }
            if ((controller.loginModel.username?.isValidEmail) == false) {
                
                multipleError.append(.enterValidEmail)
            }
        }
        
        if multipleError.count > 0 {
            throw LoginValidationError.multiple(multipleError)
        }
    }
    
    func verifyEmail(){
        if Reachability.isConnectedToNetwork() {
//            Utils.showLoading(forTargetVC: delegateVC)
            controller.checkEmailExist()
        } else {
            self.delegateVC?.showAlert(message: "app_internet_connection".localized)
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

    
    func tryValidateLoginForm() {
        do {
            try validateForm()
            
            Utils.showLoading(forTargetVC: delegateVC)
//            getRecaptchaToken { [self] token in
//                guard let recaptchaToken = token else { return }
//                controller.loginModel.recaptchaToken = recaptchaToken

                if controller.loginModel.isPhoneSelected {
                    if Reachability.isConnectedToNetwork() {
                        Utils.showLoading(forTargetVC: delegateVC)
                        controller.getLoginOtp(registerByPhone: isRegisterByPhone)
                    } else {
                        self.delegateVC?.showAlert(message: "app_internet_connection".localized)
                    }
                } else {
                    if Reachability.isConnectedToNetwork() {
                        Utils.showLoading(forTargetVC: delegateVC)
                        controller.checkEmailExist()
                    } else {
                        self.delegateVC?.showAlert(message: "app_internet_connection".localized)
                    }
                }
                print("SUCCESS!!!!")
//            }
            
        } catch let error {
            guard let formError = error as? LoginValidationError else {
                self.delegateVC?.showAlert(message: error.localizedDescription)
                return
            }
            switch formError {
            case .multiple(let errors):
                errors.forEach { (error) in
                    switch error {
                    case .userNameRequired, .enterValidEmail:
                        self.viewTextFieldUserName.error = error
                    case .passwordRequired, .passwordCharacterLimit:
                        self.viewTextFieldPassword.error = error
                    case .phoneRequired:
                        self.viewTextFieldPhone.error = error
                    case .multiple(_):
                        break
                    }
                }
                self.delegateVC?.formDidGetError()
                
            default:
                self.delegateVC?.showAlert(message: formError.localizedDescription)
            }
        }
    }
}

//MARK:- ContactUs Manager Delegate Methods
extension LoginViewModel: LoginManagerDelegate {
    
    func getLoginOtp(_manager: YKLoginManager, sentSuccessfully message: String) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegateVC?.getLoginOtp(_manager: self, sentSuccessfully: message)
    }
    
    func getLoginOtp(_manager: YKLoginManager, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegateVC?.getLoginOtp(_manager: self, didGetErrorWithMessage: error)
    }
    
    func checkEmailExist(_manager: YKLoginManager, gotEmailSuccessfully status: Int) {
//        Utils.hideLoading(forTargetVC: delegateVC)
        self.verifiedEmailResponseModel = controller.verifiedEmailResponseModel
        self.delegateVC?.emailVerification(_viewModel: self, verifiedSuccessfully: status)
    }
    
    func checkEmailExist(_manager: YKLoginManager, DidGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegate?.emailVerification(_viewModel: self, DidGetErrorWithMessage: error)
    }
    
    func resendLink(_manager: YKLoginManager, linkSentSuccessfully message: String) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegate?.resendLink(_viewModel: self, linkSentSuccessfully: message)
    }
    
    func resendLink(_manager: YKLoginManager, DidGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegate?.resendLink(_viewModel: self, DidGetErrorWithMessage: error)
    }
    
    func resendOtp(_manager: YKLoginManager, otpSentSuccessfully message: String) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegate?.resendOtp(_viewModel: self, otpSentSuccessfully: message)
    }
    
    func resendOtp(_manager: YKLoginManager, DidGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegate?.resendOtp(_viewModel: self, DidGetErrorWithMessage: error)
    }
}
