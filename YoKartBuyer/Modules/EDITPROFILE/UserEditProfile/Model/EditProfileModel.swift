import Foundation

struct EditProfileModel  {
    
    //MARK:- VARIABLE
    var name : String?
    var email : String?
    var dateOfBirth : String?
    var phone : String?
    var country : LocationData?
    var state : LocationData?
    var city  : String?
    var profileImgUrl : String?
    var address : String?
    var user_profile_info : String?
    var user_products_services : String?
    var user_company : String?
    var User_phone_dcode : String?
    
    var profileRequestData : [String: Any] {
        return [APIKeys.kuser_name : name ?? "", // "email" : email ?? "",
                APIKeys.kuser_dob :dateOfBirth ?? "",
                APIKeys.kuser_phone : phone ?? "",
                APIKeys.kuser_country_id:country?.id.toInt ?? 0,
                APIKeys.kuser_state_id : state?.id.toInt ?? 0,
                APIKeys.kuser_city:city ?? "",
                APIKeys.kuser_company : user_company ?? "",
                APIKeys.kuser_profile_info : user_profile_info ?? "",
                APIKeys.kuser_products_services : user_products_services ?? "",
                APIKeys.kuser_phone_dcode : User_phone_dcode ?? ""] //  "profileImgUrl" : profileImgUrl ?? ""
    }
    
    //MARK:- GENERAL METHOD
    func validateForm() throws {
        
        var multipleError = [EditProfileValidationError]()
        
        if ((self.name?.emptyIsNIL) == nil) {
            
            multipleError.append(.nameRequired)
        }
        
//        if ((self.email?.emptyIsNIL) == nil) {
//            
//            multipleError.append(.emailRequired)
//        }
//        
//        if ((self.email?.isValidEmail) == false) {
//            
//            multipleError.append(.enterValidEmail)
//        }
        
        if ((self.dateOfBirth?.emptyIsNIL) == nil) {
            multipleError.append(.dateOfBirthRequired)
        }
        
        if UserDeafultData.isLoginWithMobileEnable != "1" {
            if ((self.phone?.emptyIsNIL) == nil) {
                
                multipleError.append(.phoneRequired)
            }
            
            if ((self.phone?.isValidMobileNumber) == nil) {
                
                multipleError.append(.enterValidPhoneNO)
            }
            if let phone = phone {
                if (phone).whiteSpaceCount() < 8 {
                    multipleError.append(.validPhoneNumberLength)
                }
            }
            
        }
        
        if ((self.country?.name.emptyIsNIL) == nil) {
            multipleError.append(.countryRequired)
        }
        
        if ((self.state?.name.emptyIsNIL) == nil) {
            multipleError.append(.stateRequired)
        }
        
        if ((self.city?.emptyIsNIL) == nil) {
            
            multipleError.append(.cityRequired)
        }
        
        if multipleError.count > 0 {
            throw EditProfileValidationError.multiple(multipleError)
        }
    }
}
