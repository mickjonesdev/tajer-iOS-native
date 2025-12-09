import Foundation

protocol UpdateMobileNumberManagerDelegate: class {
    func getOtp(_manager: UpdateMobileNumberManager, didVerifiedUserSucessfully message: String)
    func getOtp(_manager: UpdateMobileNumberManager, didGetError error: YKApiError)
    
    func updateFirebaseToken(_manager: UpdateMobileNumberManager, updatedSuccessfully message: String)
    func updateEmail(_manager: UpdateMobileNumberManager, updatedSuccessfully message: String)
}


class UpdateMobileNumberManager {
    
    //MARK:- Variables
    
   private weak var delegate: UpdateMobileNumberManagerDelegate?
   var getOtpReqModel = ResendOtpReqModel()
   var loginApiResponseModel: LoginApiResponse?
   var updateTokenModel : UpdateTokenModel = UpdateTokenModel()
   var updateEmailReqModel : UpdateEmailReqModel = UpdateEmailReqModel()
    
    init(withDelegate: UpdateMobileNumberManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- APIs Integration
    func getOtp() {
            APIHelper.makeAPIRequest(forAPI: .getOtp(param: getOtpReqModel), responseType: LoginApiResponse.self) { [weak self](response) in
            switch response {
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.getOtp(_manager: self, didGetError: error)
            case .success(let responseData, let responseMsg):
                guard let `self` = self else { return }
                if let responseData = responseData {
                    self.loginApiResponseModel = responseData
                    self.delegate?.getOtp(_manager: self, didVerifiedUserSucessfully: responseMsg?.localizedDescription ?? "")
                }
            }
        }
    }
    
    func UpdateFireBaseToken() {
        YKNetworkHelper().makeAPIRequest(forAPI: .updateFirebaseToken(params: updateTokenModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.updateFirebaseToken(_manager: self, updatedSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.getOtp(_manager: self, didGetError: error)
        }
    }
    
    
    func VerifyEmail() {
        YKNetworkHelper().makeAPIRequest(forAPI: .updateEmail(param: updateEmailReqModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.updateEmail(_manager: self, updatedSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.getOtp(_manager: self, didGetError: error)
        }
    }
    
}

