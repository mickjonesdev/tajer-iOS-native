import Foundation

class LoginWithOtpReqModel {
    var dialCode: String?
    var phone: Int?
    var registerByPhone: Int = 0
    var recaptchaToken: String?

    
    func requestParameters() -> [String: Any] {
        var loginDict = [String:Any]()
        loginDict["username_dcode"] = dialCode
        loginDict["username"] = phone
        if registerByPhone != 0 {
            loginDict["registerByPhone"] = registerByPhone
        }
        loginDict["g-recaptcha-response"] = recaptchaToken
        return loginDict
    }
}

class LoginModel {
    
    //MARK:- VARIABLE
    var username : String?
    var password : String?
    var phone_number : String?
    var dialCode : String?
    var isPhoneSelected = false
    var upv_Otp : String?
    var loginWithOtp: Int?
    var countryCode : String?
    var recaptchaToken: String?
    init() {}
    
    func loginRequestParameters() -> [String: Any] {
        var loginDict = [String:Any]()
        loginDict["userType"] = "1"
        
        if isPhoneSelected {
            loginDict["username"] = phone_number
            loginDict["username_dcode"] = dialCode
            loginDict["upv_otp"] = upv_Otp
            loginDict["loginWithOtp"] = isPhoneSelected.toString.toInt
        } else {
            loginDict["password"] = password
            loginDict["username"] = username
        }
        loginDict["g-recaptcha-response"] = recaptchaToken
        return loginDict
    }
}

class UpdateTokenModel {
    
    //MARK:- VARIABLE
    var deviceToken : String?
    var deviceOs : Int?
    var userType : String?
    
    init() {}
    func requestParameters() -> [String: Any] {
        var dataDict = [String:Any]()
        dataDict["deviceToken"] = deviceToken
        dataDict["userType"] = "1"
        dataDict["deviceOs"] = 2
        return dataDict
    }
}


enum LoginValidationError: Error, LocalizedError {
    case userNameRequired
    case enterValidEmail
    case passwordRequired
    case passwordCharacterLimit
    case phoneRequired
    case multiple([LoginValidationError])
    
    var errorDescription: String? {
        switch self {
        
        case .userNameRequired:
            return "app_please_enter_your_email_address".localized
        case .enterValidEmail:
            return "app_please_enter_valid_email".localized
        case .passwordRequired:
            return "app_please_enter_your_password".localized
        case .passwordCharacterLimit:
            return "app_password_must_be_atleast_eight_characters_long_and_alphanumberic".localized
        case .phoneRequired:
            return "app_please_enter_phone_number".localized
        case .multiple(_):
            return nil
        }
    }
}

