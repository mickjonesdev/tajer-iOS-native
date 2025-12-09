import Foundation
//import RecaptchaEnterprise

protocol LoginWithEmailViewModelDelegate: AnyObject {
    
    func login(_ viewModel: LoginWithEmailViewModel, didLoginSuccessfully message: String)
    func login(_ viewModel: LoginWithEmailViewModel, didGetErrorWithMessage error: YKApiError, isUsingPhone: Int)
}

class LoginWithEmailViewModel {
    
    //MARK:- Variables
    var viewTextFieldPassword = LoginTextFieldViewModel(type: .password)
    var viewTextFieldUserName = LoginTextFieldViewModel(type: .username)
    
    weak var delegate: LoginWithEmailViewModelDelegate?
    private weak var delegateVC : LoginVC?
    
    lazy var manager: LoginWithEmailManager = {
        let manager = LoginWithEmailManager(withDelegate: self)
        return manager
    }()
    
//    var recaptchaClient: RecaptchaClient?

    //MARK:- INIT
    init(withDelegate delegate: LoginWithEmailViewModelDelegate?, delegateVC: LoginVC) {
        self.delegateVC = delegateVC
        self.delegate = delegate
    }
    
    //MARK:- Set ContactView ModelData
    func setupModelData(value: String, txtFieldType type: LoginFields) {
        switch type {
        
        case .username:
            manager.loginModel.username = value
        case .password:
            manager.loginModel.password = value
        default:
            return
        }
    }
    
    func validateForm() throws {
        self.viewTextFieldPassword.error = nil
        self.viewTextFieldUserName.error = nil

        var multipleError = [LoginValidationError]()
        
        if manager.loginModel.username?.emptyIsNIL == nil {
            multipleError.append(.userNameRequired)
        }
        else if ((manager.loginModel.username?.isValidEmail) == false) {
            multipleError.append(.enterValidEmail)
        }
        if manager.loginModel.password?.emptyIsNIL == nil {
            multipleError.append(.passwordRequired)
        }
//        else if manager.loginModel.password?.isValidPassword() == false {
//            multipleError.append(.passwordCharacterLimit)
//        }
        
        if multipleError.count > 0 {
            throw LoginValidationError.multiple(multipleError)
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
//                manager.loginModel.recaptchaToken = recaptchaToken
                if Reachability.isConnectedToNetwork() {
                    Utils.showLoading()
                    manager.submitLoginForm()
                } else {
                    self.delegateVC?.showAlert(message: "app_internet_connection".localized)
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
                    case .multiple(_):
                        break
                    default:
                        print(error)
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

//MARK:- Login with Phone Manager Delegate Methods
extension LoginWithEmailViewModel: LoginWithEmailManagerDelegate {
    
    func userLogin(_manager: LoginWithEmailManager, didLoginSuccessfully message: String) {
        manager.updateTokenModel.deviceToken = UserDeafultData.firebaseToken ?? ""
        manager.UpdateFireBaseToken()
    }
    
    func userLogin(_manager: LoginWithEmailManager, didGetErrorWithMessage error: YKApiError, isUsingPhone: Int) {
        Utils.hideLoading(forTargetVC: delegateVC)
        if isUsingPhone == 1 {
            self.delegate?.login(self, didGetErrorWithMessage: error, isUsingPhone: 1)
            
        } else if isUsingPhone == 0 {
            self.delegate?.login(self, didGetErrorWithMessage: error, isUsingPhone: 0)
            
        } else {
            self.delegate?.login(self, didGetErrorWithMessage: error, isUsingPhone: 2)
        }
    }
    
    func updateFirebaseToken(_manager: LoginWithEmailManager, updatedSuccessfully message: String) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegate?.login(self, didLoginSuccessfully: message)
    }
    
    func updateFirebaseToken(_manager: LoginWithEmailManager, firebaseDidGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading(forTargetVC: delegateVC)
        self.delegate?.login(self, didGetErrorWithMessage: error, isUsingPhone: 2)
    }
}
