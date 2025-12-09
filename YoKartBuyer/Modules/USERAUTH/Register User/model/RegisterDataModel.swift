import Foundation
class RegisterDataModel : NSObject {
    
    var name : String?
    var user_name : String?
    var email : String?
    var phone : String?
    var password : String?
    var confirm_password : String?
    var agree : Int = 0
    var user_newsletter_signup : Int = 0
    var signUpWithPhone : Int = 0
    var user_country_iso : String?
    var user_dial_code : String?
    var recaptchaToken: String?
    
    //MARK:- GENERAL METHOD
    func registerRequestParameters() -> [String: Any] {
        var signupDataDict  = [String : Any]()
        signupDataDict["user_name"] = name
        signupDataDict["user_username"] = user_name
        signupDataDict["agree"] = agree
        signupDataDict["agree"] = agree
        signupDataDict["user_newsletter_signup"] = user_newsletter_signup
        signupDataDict["referralToken"] = UserDeafultData.referalToken
        signupDataDict["user_country_iso"] = user_country_iso

        if signUpWithPhone == 1 {
            signupDataDict["user_phone"] = phone
            signupDataDict["user_phone_dcode"] = user_dial_code
            signupDataDict["signUpWithPhone"] = signUpWithPhone
            
        } else {
            signupDataDict["user_email"] = email
            signupDataDict["user_password"] = password
            signupDataDict["password1"] = confirm_password
        }
        signupDataDict["g-recaptcha-response"] = recaptchaToken
        return signupDataDict
    }
    
    func validateForm() throws {
        
        var multipleError = [RegisterValidationError]()
        
        if ((self.name?.emptyIsNIL) == nil) {
            
            multipleError.append(.nameRequired)
        }
        
        if ((self.user_name?.emptyIsNIL) == nil) {
            
            multipleError.append(.userNameRequired)
        }
        
        if signUpWithPhone == 1 {
            if ((self.phone?.emptyIsNIL) == nil) {
                
                multipleError.append(.phoneRequired)
            }
        } else {
            if ((self.email?.emptyIsNIL) == nil) {
                
                multipleError.append(.emailRequired)
            }
            
            else if !(self.email?.isValidEmail ?? false)  {
                
                multipleError.append(.enterValidEmail)
            }
            
            if ((self.password?.emptyIsNIL) == nil) {
                multipleError.append(.passwordRequired)
            }
            
            if let password = self.password?.emptyIsNIL, password.count < 8 {
                multipleError.append(.requiredValidPassword)
            }
            
            if ((self.confirm_password?.emptyIsNIL) == nil) {
                
                if ((self.password?.emptyIsNIL) == nil) {
                    multipleError.append(.passwordRequired)
                }
                
                if ((self.confirm_password?.emptyIsNIL) == nil) {
                    
                    multipleError.append(.confirmPasswordRequired)
                }
                
            }
            else if (self.confirm_password?.emptyIsNIL) != nil && (self.confirm_password != self.password) {
                multipleError.append(.confirmPasswordNotMatched)
            }
        }
        
        if agree == 0  {
            multipleError.append(.termsAndConditionsRequired)
        }
        
        if multipleError.count > 0 {
            throw RegisterValidationError.multiple(multipleError)
            
        }
    }
}
