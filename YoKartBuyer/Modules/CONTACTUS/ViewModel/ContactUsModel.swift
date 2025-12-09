import Foundation
class ContactUsModel {
    
    var full_name : String?
    var email : String?
    var phone_number : String?
    var message : String?
    var dialCode: String?
    var agree: Int?
    
    init() {}
    
    func contactUsRequestParameters() -> [String: Any] {
        var contactUsDict = [String:Any]()
        contactUsDict["name"] = full_name
        contactUsDict["email"] = email
        contactUsDict["phone"] = phone_number?.toInt
        contactUsDict["message"] = message
        contactUsDict["phone_dcode"] = dialCode
        contactUsDict["agree"] = agree
        return contactUsDict
    }
}



