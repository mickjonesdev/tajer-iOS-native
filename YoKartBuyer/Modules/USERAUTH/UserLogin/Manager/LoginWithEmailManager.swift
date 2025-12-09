import Foundation

protocol LoginWithEmailManagerDelegate: AnyObject {
    func userLogin(_manager: LoginWithEmailManager, didLoginSuccessfully message: String)
    func userLogin(_manager: LoginWithEmailManager, didGetErrorWithMessage error: YKApiError, isUsingPhone: Int)
    
    func updateFirebaseToken(_manager: LoginWithEmailManager, updatedSuccessfully message: String)
    func updateFirebaseToken(_manager: LoginWithEmailManager, firebaseDidGetErrorWithMessage error: YKApiError)
}

class LoginWithEmailManager {
    
    //MARK:- Variables
    weak var delegate: LoginWithEmailManagerDelegate?
    var loginModel : LoginModel = LoginModel()
    lazy var viewModel = { return UserVM() }()
    var updateTokenModel : UpdateTokenModel = UpdateTokenModel()
    
    //MARK:- INIT
    init(withDelegate delegate: LoginWithEmailManagerDelegate?) {
        self.delegate = delegate
    }
    
    //MARK:- Call Network Manager
    func submitLoginForm() {
        viewModel.login(model: loginModel) { (success, message, error) in
            if error == nil{
                if success{
                    self.delegate?.userLogin(_manager: self, didLoginSuccessfully: message ?? "")
                } else {
                    if self.viewModel.isAccountVerfied == 1 {
                        if  self.viewModel.verficationUserId != "" {
                            self.delegate?.userLogin(_manager: self, didGetErrorWithMessage: YKApiError.apiFailed(withMessage: message ?? ""), isUsingPhone: 1)
                        } else {
                            
                            self.delegate?.userLogin(_manager: self, didGetErrorWithMessage: YKApiError.apiFailed(withMessage: message ?? ""), isUsingPhone: 0)
                        }
                    }
                    self.delegate?.userLogin(_manager: self, didGetErrorWithMessage: YKApiError.apiFailed(withMessage: message ?? ""), isUsingPhone: 2)
                }
            } else {
                self.delegate?.userLogin(_manager: self, didGetErrorWithMessage: YKApiError.apiFailed(withMessage: message ?? ""), isUsingPhone: 2)
            }
        }
    }
    
    func UpdateFireBaseToken() {
        YKNetworkHelper().makeAPIRequest(forAPI: .updateFirebaseToken(params: updateTokenModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.updateFirebaseToken(_manager: self, updatedSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.updateFirebaseToken(_manager: self, firebaseDidGetErrorWithMessage: error)
        }
    }
}
