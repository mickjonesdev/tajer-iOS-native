import Foundation

protocol LoginManagerDelegate: class {
    func getLoginOtp(_manager: YKLoginManager, sentSuccessfully message: String)
    func getLoginOtp(_manager: YKLoginManager, didGetErrorWithMessage error: YKApiError)
   
    func resendOtp(_manager: YKLoginManager, otpSentSuccessfully message: String)
    func resendOtp(_manager: YKLoginManager, DidGetErrorWithMessage error: YKApiError)

    func resendLink(_manager: YKLoginManager, linkSentSuccessfully message: String)
    func resendLink(_manager: YKLoginManager, DidGetErrorWithMessage error: YKApiError)
    
    func checkEmailExist(_manager: YKLoginManager, gotEmailSuccessfully status: Int)
    func checkEmailExist(_manager: YKLoginManager, DidGetErrorWithMessage error: YKApiError)
}

class YKLoginManager {
    
    //MARK:- Variables
    
    private weak var delegate: LoginManagerDelegate?
    var loginWithOtpReqModel : LoginWithOtpReqModel = LoginWithOtpReqModel()
    var loginModel : LoginModel = LoginModel()
    var isEmailExist: Int = 0
    var verifiedEmailResponseModel: VerifyEmailResponse?
    lazy var viewModel = { return UserVM() }()
    init(withDelegate: LoginManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- APIs Integrations    
    func checkEmailExist() {
        YKNetworkHelper().makeAPIRequest(forAPI: .checkEmailExist(email: loginModel.username ?? ""), responseType: VerifyEmailResponse.self) { [weak self](response) in
            switch response {
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.checkEmailExist(_manager: self, DidGetErrorWithMessage: error)
            case .success(let responseData, _):
                guard let `self` = self else { return }
                if let responseData = responseData {
                    self.verifiedEmailResponseModel = responseData
                    self.isEmailExist = responseData.found ?? 0
                    self.delegate?.checkEmailExist(_manager: self, gotEmailSuccessfully: self.isEmailExist)
                }
            }
        }
    }
    func getLoginOtp(registerByPhone: Int) {
        loginWithOtpReqModel.phone = loginModel.phone_number?.toInt
        loginWithOtpReqModel.dialCode = loginModel.dialCode
        loginWithOtpReqModel.recaptchaToken = loginModel.recaptchaToken
        loginWithOtpReqModel.registerByPhone = registerByPhone
        YKNetworkHelper().makeAPIRequest(forAPI: .getLoginOtp(param: loginWithOtpReqModel), responseType: LoginApiResponse.self) { [weak self](response) in
            switch response {
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.getLoginOtp(_manager: self, didGetErrorWithMessage: error)
            case .success(let responseData,let mesage):
                guard let `self` = self else { return }
                if let responseData = responseData {
                    UserDeafultData.UserID = responseData.user_id
                    self.delegate?.getLoginOtp(_manager: self, sentSuccessfully: mesage ?? "")
                }
            }
        }
    }
    
    
//    func UpdateFireBaseToken() {
//        YKNetworkHelper().makeAPIRequest(forAPI: .updateFirebaseToken(params: updateTokenModel), successCompletion: { [weak self](message) in
//            guard let self = self else { return }
//            self.delegate?.updateFirebaseToken(_manager: self, updatedSuccessfully: message ?? "")
//        }) {[weak self] (error) in
//            guard let self = self else { return }
//            self.delegate?.updateFirebaseToken(_manager: self, firebaseDidGetErrorWithMessage: error)
//        }
//    }
    
//    func appleSignin(token: String) {
//        YKNetworkHelper().makeAPIRequest(forAPI: .appleSignin(token: token, type: 1), successCompletion: { [weak self](message) in
//            guard let self = self else { return }
//            self.delegate?.appleSignin(_manager: self, didLoginSuccessfully: message ?? "")
//        }) {[weak self] (error) in
//            guard let self = self else { return }
//            self.delegate?.appleSignin(_manager: self, DidGetErrorWithMessage: error)
//        }
//    }
    
    func resendOtp(userId : String) {
        YKNetworkHelper().makeAPIRequest(forAPI: .resendOtp(userId: userId), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.resendOtp(_manager: self, otpSentSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.resendOtp(_manager: self, DidGetErrorWithMessage: error)
        }
    }
    
    func
    resendLink(emailId: String) {
        YKNetworkHelper().makeAPIRequest(forAPI: .resendLink(email: emailId), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.resendLink(_manager: self, linkSentSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.resendLink(_manager: self, DidGetErrorWithMessage: error)
        }
    }
}
