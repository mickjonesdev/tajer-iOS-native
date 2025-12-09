
import Foundation

class WithdrawRequestDataModel : NSObject {
    //MARK:- VARIABLE
    var amount  : String?
    var ub_user_id : String?
    var ub_bank_name : String?
    var ub_account_holder_name : String?
    var ub_account_number : String?
    var ub_ifsc_swift_code : String?
    var ub_bank_address : String?
    var other_info : String?
    var walletMoney: String?
        
    func getBankInfoParms() -> [String: Any] {
         var dict = [String:Any]()
        dict["withdrawal_amount"] = amount
        dict["ub_bank_name"] = ub_bank_name
        dict["ub_account_holder_name"] = ub_account_holder_name
        dict["ub_account_number"] = ub_account_number
        dict["ub_ifsc_swift_code"] = ub_ifsc_swift_code
        dict["ub_bank_address"] = ub_bank_address
        dict["withdrawal_comments"] = other_info
        
        return dict
    }
    
    //MARK:- GENERAL METHOD
    func validateForm() throws {
        
        var multipleError = [WithdrawRequestValidationError]()
        
        if ((self.amount?.emptyIsNIL) == nil) {
            
            multipleError.append(.amountRequired)
        }
        
        
        if ((self.ub_bank_name?.emptyIsNIL) == nil) {
            
            multipleError.append(.bankNameRequired)
        }
        
        if ((self.ub_account_holder_name?.emptyIsNIL) == nil) {
            
            multipleError.append(.accountHolderNameRequired)
        }
        
        if ((self.ub_account_number?.emptyIsNIL) == nil) {
            multipleError.append(.accountNumberRequired)
        }
        
        if ((self.ub_ifsc_swift_code?.emptyIsNIL) == nil) {
            
            multipleError.append(.ifscCodeRequired)
        }
        
//        if ((self.ub_bank_address?.isValidMobileNumber) == nil) {
//
//            multipleError.append(.bankAddressRequired)
//        }
//
//        if ((self.other_info?.emptyIsNIL) == nil) {
//            multipleError.append(.otherInfoRequired)
//        }
        
        
        if multipleError.count > 0 {
            throw WithdrawRequestValidationError.multiple(multipleError)
        }
    }
}
