import Foundation

protocol LoginWithPhoneViewModelDelegate: AnyObject {
    func userLogin(_viewModel: LoginWithPhoneViewModel, userLoginSucessfully message: String)
    func userLogin(_viewModel: LoginWithPhoneViewModel, didGetError error: YKApiError)
}

class LoginWithPhoneViewModel {
    
    //MARK:- Variables
    
    weak var delegate: LoginWithPhoneViewModelDelegate?
    
    lazy var mobileLoginManager: LoginWithPhoneManager = {
        let manager = LoginWithPhoneManager(withDelegate: self)
        return manager
    }()
    
    
    //MARK:- INIT
    
    init(withDelegate delegate: LoginWithPhoneViewModelDelegate?) {
        self.delegate = delegate
    }
    
    
    func loginWithPhone(daileCode: String, phone: String) {
        Utils.showLoading()
        mobileLoginManager.loginWithMobile(daileCode: daileCode, phone: phone)
    }
    
}


//MARK:- Login with Phone Manager Delegate Methods

extension LoginWithPhoneViewModel: LoginWithPhoneManagerDelegate {
    func userLogin(_manager: LoginWithPhoneManager, userLoginSucessfully message: String) {
        self.delegate?.userLogin(_viewModel: self, userLoginSucessfully: message)
    }
    
    func userLogin(_manager: LoginWithPhoneManager, didGetError error: YKApiError) {
        self.delegate?.userLogin(_viewModel: self, didGetError: error)
    }
    
    
}
