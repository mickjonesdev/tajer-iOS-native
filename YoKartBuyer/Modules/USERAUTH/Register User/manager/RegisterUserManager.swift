import Foundation

protocol RegisterUserManagerDelegate: AnyObject {
    
    func signupManger(_manager: YKRegisterUserManager, didSignupSuccessfully message: String)
    func signupManger(_manager: YKRegisterUserManager, didGetErrorWithMessage error: YKApiError)
}

class YKRegisterUserManager {
    
    //MARK:- Variables
    private weak var delegate: RegisterUserManagerDelegate?
    var registerDataModel : RegisterDataModel = RegisterDataModel()
    var regiterResponseModel: RegisterResponseData?
    init(withDelegate: RegisterUserManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- APIs Integrations
    func submitegisterUserForm() {
        
        APIHelper.makeAPIRequest(forAPI: .registerUser(withParams: registerDataModel), responseType: RegisterResponseData.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.signupManger(_manager: self, didGetErrorWithMessage: error)
            case .success(let responseData, let responseMessage):
                if let data = responseData {
                    self.regiterResponseModel = data
                    UserDeafultData.UserID = data.userId
                }
                self.delegate?.signupManger(_manager: self, didSignupSuccessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
}
