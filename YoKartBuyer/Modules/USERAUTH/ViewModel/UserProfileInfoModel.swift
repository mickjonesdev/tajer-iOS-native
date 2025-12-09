import Foundation


struct UserProfileInfoModel : Codable {
   
    var user_phone_code : String?
    var token : String?
    var user_lname : String?
    var user_id : Int?
    var user_gender : String?
    var user_dob : String?
    var user_fname : String?
    var currency : CurrencyModel?
    var user_email : String?
    var total_unread_message_count : Int?
    var total_unread_notification_count : Int?
    var cart_items_count : Int?
    var total_favourite_items : Int?
    var user_phone : String?
    var user_image : String?
    var user_name : String?
    var verification_required: String?
    var account_disabled: String?
    var data_required: String?
    
}


struct CurrencyModel : Codable {
    var currency_id : Int?
    var currency_value : String?
    var currency_symbol : String?
    var currency_position : Int?
    var currency_code : String?
    
}
