
import Foundation

class UpdateEmailReqModel: NSObject {
    var new_email : String?
    var conf_new_email : String?
    
    //MARK:- GENERAL METHOd
    func reqParameters() -> [String: Any] {
        var parameterDict  = [String : Any]()
        parameterDict["new_email"] = new_email
        parameterDict["conf_new_email"] = conf_new_email
        return parameterDict
    }
}


class ResendOtpReqModel: NSObject {
    var user_phone : Int?
    var user_dial_code : String?
    var user_country_iso : String?
    var flag : Int = 0
    var useFor: Int = 1
    
    //MARK:- GENERAL METHOd
    func reqParameters() -> [String: Any] {
        var parameterDict  = [String : Any]()
        parameterDict["user_phone"] = user_phone
        parameterDict["user_phone_dcode"] = user_dial_code
        parameterDict["user_country_iso"] = user_country_iso
        parameterDict["use_for"] = useFor
        return parameterDict
    }
}

class VerifyOtpReqModel: NSObject {
    var doLoginFlag : Int = 1
    var flag : Int = 0
    var user_id : Int?
    var upv_otp : Int?
    var isUpdateNumber: String?
    var recoverPwd: Int?
    
    //MARK:- GENERAL METHOd
    func reqParameters() -> [String: Any] {
        var parameterDict  = [String : Any]()
        parameterDict["user_id"] = user_id
        parameterDict["upv_otp"] = upv_otp
        parameterDict["recoverPwd"] = recoverPwd
        return parameterDict
    }
}
