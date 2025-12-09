import Foundation
//import RecaptchaEnterprise

protocol EmailPhoneVerficationViewModelDelegate: AnyObject  {
    func verficationCodeSent(_viewModel: EmailPhoneVerficationViewModel, didSentVerficationCodeSucessfully message: String)
    func verficationCodeSent(_viewModel: EmailPhoneVerficationViewModel, didGetError error: YKApiError)
    func verifyEmailVerificationCode(_viewModel: EmailPhoneVerficationViewModel, didVerifyCodeSucessfully message: String)
    func verifyUpdateUserDetailsVerificationCode(_viewModel: EmailPhoneVerficationViewModel, didVerifyCodeSucessfully message: String)
    func signupManger(_manager: EmailPhoneVerficationViewModel, didSignupSuccessfully message: String)
    func signupManger(_manager: EmailPhoneVerficationViewModel, didGetErrorWithMessage error: YKApiError)
    func resendOtpForUpdatedNumber(_manager: EmailPhoneVerficationViewModel, didResentCodeSucessfully message: String)
    func verifyUser(_manager: EmailPhoneVerficationViewModel, didVerifiedUserSucessfully message: String)
    func verifyUser(_manager: EmailPhoneVerficationViewModel, didGetError error: YKApiError)
    
    func updateFirebaseToken(_manager: EmailPhoneVerficationViewModel, updatedSuccessfully message: String)
    func updateFirebaseToken(_manager: EmailPhoneVerficationViewModel, firebaseDidGetErrorWithMessage error: YKApiError)
}


enum VerificationType {
    case emailVerfication
    case phoneVerification
    case forgotPassword
    case configureEmailVerification
    case configurePhoneVerification
    
    var value: String? {
        switch self {
        
        case .emailVerfication:
            return "0"
        case .phoneVerification:
            return "1"
        case .forgotPassword:
            return "2"
        case .configureEmailVerification:
            return "0"
        case .configurePhoneVerification:
            return "1"
        }
    }
    
}

class EmailPhoneVerficationViewModel {
    
    //MARK:- Variable
    weak var delegate: EmailPhoneVerficationViewModelDelegate?
    lazy var verficationManager: EmailPhoneVerificationManager = {
        return EmailPhoneVerificationManager(withDelegate: self)
    }()
    var isPhoneVerification = false
//    var recaptchaClient: RecaptchaClient?

    //MARK:- INIT
    
    init(withDelegate delegate: EmailPhoneVerficationViewModelDelegate?) {
        self.delegate = delegate
    }
    
    func verifyMobileEmailCode(code: String, userId: String, type: VerificationType) {
        Utils.showLoading()
        verficationManager.verifyEmailPhoneVerificationCode(userId: userId, code: code, type: type)
    }
    
    func updateFirebaseToken() {
        Utils.showLoading()
        verficationManager.UpdateFireBaseToken()
    }
    
    func resendOtp() {
        Utils.showLoading()
        verficationManager.resendOtp() 
    }
    
    func resentPhoneVerificationCode(phone: String, daileCode: String) {
        Utils.showLoading()
        verficationManager.resentPhoneVerficationCode(phone: phone, daileCode: daileCode)
    }
    
    func forgotPasswordResendCode(userId: String, type: String) {
        Utils.showLoading()
        verficationManager.resentForgotPasswordCode(userId: userId, type: type)
    }
    
    func verifyUserInfoVerficationCode(code: String, userId: String, type: VerificationType) {
        Utils.showLoading()
        verficationManager.verifyResetUserInfoandPasswordVerificationCode(userId: userId, code: code, type: type)
    }
    
    func resendOtpForupdatedNumber() {
        Utils.showLoading()
        verficationManager.resendOtpForUpdatedNumber()
    }
    
    func VerifyOtp() {
        Utils.showLoading()
//        getRecaptchaToken { [self] token in
//            guard let recaptchaToken = token else { return }
//            verficationManager.verifyOtpReqModel.recaptchaToken = recaptchaToken
            verficationManager.VerifyOtp()
//        }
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
}

//MARK:- Verfication Manager Delegate Methods

extension EmailPhoneVerficationViewModel: EmailPhoneVerficationManagerDelegate {
    
    func updateFirebaseToken(_manager: EmailPhoneVerificationManager, updatedSuccessfully message: String) {
        self.delegate?.updateFirebaseToken(_manager: self, updatedSuccessfully: message)
    }
    
    func updateFirebaseToken(_manager: EmailPhoneVerificationManager, firebaseDidGetErrorWithMessage error: YKApiError) {
        self.delegate?.updateFirebaseToken(_manager: self, firebaseDidGetErrorWithMessage: error)
    }
    
    func verifyUser(_manager: EmailPhoneVerificationManager, didVerifiedUserSucessfully message: String) {
        if !isPhoneVerification{
            UserDeafultData.Username = verficationManager.loginApiResponseModel?.user_name
            UserDeafultData.userPhone = verficationManager.loginApiResponseModel?.user_phone
            UserDeafultData.dialCode = verficationManager.loginApiResponseModel?.user_phone_dcode
            UserDeafultData.loginToken = verficationManager.loginApiResponseModel?.token
            UserDeafultData.UserID = verficationManager.loginApiResponseModel?.user_id
        }
        
        self.delegate?.verifyUser(_manager: self, didVerifiedUserSucessfully: message)
    }
    
    func verifyUser(_manager: EmailPhoneVerificationManager, didGetError error: YKApiError) {
        self.delegate?.verifyUser(_manager: self, didGetError: error)
    }
    
    func verifyEmailVerificationCode(_manager: EmailPhoneVerificationManager, didVerifyCodeSucessfully message: String) {
        self.delegate?.verifyEmailVerificationCode(_viewModel: self, didVerifyCodeSucessfully: message)
    }
    
    func verficationCodeSent(_manager: EmailPhoneVerificationManager, didSentVerficationCodeSucessfully message: String) {
        self.delegate?.verficationCodeSent(_viewModel: self, didSentVerficationCodeSucessfully: message)
    }
    
    func verficationCodeSent(_manager: EmailPhoneVerificationManager, didGetError error: YKApiError) {
        self.delegate?.verficationCodeSent(_viewModel: self, didGetError: error)
    }
    
    func verifyUpdateUserDetailsVerificationCode(_manager: EmailPhoneVerificationManager, didVerifyCodeSucessfully message: String) {
        self.delegate?.verifyUpdateUserDetailsVerificationCode(_viewModel: self, didVerifyCodeSucessfully: message)
    }
    
    func signupManger(_manager: EmailPhoneVerificationManager, didSignupSuccessfully message: String) {
        self.delegate?.signupManger(_manager: self, didSignupSuccessfully: message)
    }
    
    func signupManger(_manager: EmailPhoneVerificationManager, didGetErrorWithMessage error: YKApiError) {
        self.delegate?.signupManger(_manager: self, didGetErrorWithMessage: error)
    }
    
    func resendOtpForUpdatedNumber(_manager: EmailPhoneVerificationManager, didResentCodeSucessfully message: String) {
        self.delegate?.resendOtpForUpdatedNumber(_manager: self, didResentCodeSucessfully: message)
    }
    
    func resendOtpForUpdatedNumber(_manager: EmailPhoneVerificationManager, didGetError error: YKApiError) {
        self.delegate?.signupManger(_manager: self, didGetErrorWithMessage: error)
    }
    
}
