import Foundation

protocol EmailPhoneVerficationManagerDelegate: AnyObject  {
    func verficationCodeSent(_manager: EmailPhoneVerificationManager, didSentVerficationCodeSucessfully message: String)
    func verficationCodeSent(_manager: EmailPhoneVerificationManager, didGetError error: YKApiError)
    func verifyEmailVerificationCode(_manager: EmailPhoneVerificationManager, didVerifyCodeSucessfully message: String)
    func verifyUpdateUserDetailsVerificationCode(_manager: EmailPhoneVerificationManager, didVerifyCodeSucessfully message: String)
    
    func resendOtpForUpdatedNumber(_manager: EmailPhoneVerificationManager, didResentCodeSucessfully message: String)
    func resendOtpForUpdatedNumber(_manager: EmailPhoneVerificationManager, didGetError error: YKApiError)
    
    func signupManger(_manager: EmailPhoneVerificationManager, didSignupSuccessfully message: String)
    func signupManger(_manager: EmailPhoneVerificationManager, didGetErrorWithMessage error: YKApiError)
    
    func verifyUser(_manager: EmailPhoneVerificationManager, didVerifiedUserSucessfully message: String)
    func verifyUser(_manager: EmailPhoneVerificationManager, didGetError error: YKApiError)
    
    func updateFirebaseToken(_manager: EmailPhoneVerificationManager, updatedSuccessfully message: String)
    func updateFirebaseToken(_manager: EmailPhoneVerificationManager, firebaseDidGetErrorWithMessage error: YKApiError)
}
class EmailPhoneVerificationManager {
    
    //MARK:- Variables
    weak var delegate: EmailPhoneVerficationManagerDelegate?
    var registerDataModel : RegisterDataModel = RegisterDataModel()
    var regiterResponseModel: RegisterResponseData?
    var resendOtpReqModel : ResendOtpReqModel = ResendOtpReqModel()
    var verifyOtpReqModel = VerifyOtpReqModel()
    var loginApiResponseModel: LoginApiResponse?
    var updateTokenModel : UpdateTokenModel = UpdateTokenModel()
    
    //MARK- INIT
    init(withDelegate delegate: EmailPhoneVerficationManagerDelegate?) {
        self.delegate = delegate
    }
    
    //MARK:- Network ManagersentVerficationCode
    func resendOtpForUpdatedNumber() {
        APIHelper.makeAPIRequest(forAPI: .resendOtpUpdateNumber(param: resendOtpReqModel)) { [weak self] (responseMsg) in
            guard let `self` = self else { return }
            self.delegate?.resendOtpForUpdatedNumber(_manager: self, didResentCodeSucessfully: responseMsg?.localizedDescription ?? "")
        } errorCompletion: { (error) in
            self.delegate?.resendOtpForUpdatedNumber(_manager: self, didGetError: error)
        }
    }
    
    func resendOtp() {
        APIHelper.makeAPIRequest(forAPI: .resendOtp(userId: unVerifiedUserID ?? "")) { [weak self] (responseMsg) in
            guard let `self` = self else { return }
            self.delegate?.resendOtpForUpdatedNumber(_manager: self, didResentCodeSucessfully: responseMsg?.localizedDescription ?? "")
        } errorCompletion: { (error) in
            self.delegate?.resendOtpForUpdatedNumber(_manager: self, didGetError: error)
        }
    }
    
    func resentPhoneVerficationCode(phone: String,daileCode: String) {
        APIHelper.makeAPIRequest(forAPI: .resendPhoneVerficationCode(phone: phone, code: daileCode)) { [weak self] (responseMsg) in
            guard let `self` = self else { return }
            self.delegate?.verficationCodeSent(_manager: self, didSentVerficationCodeSucessfully: responseMsg?.localizedDescription ?? "")
        } errorCompletion: { (error) in
            self.delegate?.verficationCodeSent(_manager: self, didGetError: error)
        }
    }
    
    func resentForgotPasswordCode(userId: String,type:  String) {
        APIHelper.makeAPIRequest(forAPI: .forgotPasswordResendCode(userId: userId, type: type)) { [weak self] (responseMsg) in
            guard let `self` = self else { return }
            self.delegate?.verficationCodeSent(_manager: self, didSentVerficationCodeSucessfully: responseMsg?.localizedDescription ?? "")
        } errorCompletion: { (error) in
            self.delegate?.verficationCodeSent(_manager: self, didGetError: error)
        }
    }
    
    func verifyEmailPhoneVerificationCode(userId: String, code: String, type: VerificationType) {
        
        var provider : YKApiProvider?
         provider = .verifyMobileVerifcationCode(userId: userId, code: code)
        
        APIHelper.makeAPIRequest(forAPI: provider!, responseType: UserProfileInfoModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            
            switch response {
            
            case .error(let error):
                self.delegate?.verficationCodeSent(_manager: self, didGetError: error)
            case .success( _,let responseMessage):
                self.delegate?.verifyEmailVerificationCode(_manager: self, didVerifyCodeSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func verifyResetUserInfoandPasswordVerificationCode(userId: String, code: String, type: VerificationType) {
        APIHelper.makeAPIRequest(forAPI: .verifyForgotPasswordCode(userId: userId, code: code)) { [weak self] (responseMsg) in
            guard let `self` = self else { return }
            self.delegate?.verifyUpdateUserDetailsVerificationCode(_manager: self, didVerifyCodeSucessfully: responseMsg?.localizedDescription ?? "")
        } errorCompletion: { [weak self] (error) in
            guard let `self` = self else { return }
            self.delegate?.verficationCodeSent(_manager: self, didGetError: error)
        }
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
                    UserDeafultData.UserID = data.userId
                }
                self.delegate?.signupManger(_manager: self, didSignupSuccessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func VerifyOtp() {
            APIHelper.makeAPIRequest(forAPI: .verfyOtp(param: verifyOtpReqModel), responseType: LoginApiResponse.self) { [weak self](response) in
            switch response {
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.verifyUser(_manager: self, didGetError: error)
            case .success(let responseData, let responseMsg):
                guard let `self` = self else { return }
                if let responseData = responseData {
                    self.loginApiResponseModel = responseData
                    self.delegate?.verifyUser(_manager: self, didVerifiedUserSucessfully: responseMsg?.localizedDescription ?? "")
                }
            }
        }
    }
    
    func UpdateFireBaseToken() {
        updateTokenModel.deviceToken = UserDeafultData.firebaseToken
        YKNetworkHelper().makeAPIRequest(forAPI: .updateFirebaseToken(params: updateTokenModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.updateFirebaseToken(_manager: self, updatedSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.updateFirebaseToken(_manager: self, firebaseDidGetErrorWithMessage: error)
        }
    }
}
