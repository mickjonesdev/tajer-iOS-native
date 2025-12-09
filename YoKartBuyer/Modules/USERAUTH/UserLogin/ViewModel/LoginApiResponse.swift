import Foundation

struct VerifyEmailResponse : Codable {
    let found : Int?
    let verified: Int?
    
    enum CodingKeys: String, CodingKey {
        case found = "found"
        case verified = "verified"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        found = try values.decodeIfPresent(Int.self, forKey: .found)
        verified = try values.decodeIfPresent(Int.self, forKey: .verified)
    }
}

struct LoginApiResponse : Codable {
    let cartItemsCount : String?
    let user_dial_code : String?
    let token : String?
    let user_phone : String?
    let user_phone_dcode : String?
    let totalUnreadNotificationCount : String?
    let totalUnreadMessageCount : String?
    let totalFavouriteItems : String?
    let user_image : String?
    let user_id : String?
    let user_name : String?
    let currencySymbol : String?
    let credential_email : String?
    
    enum CodingKeys: String, CodingKey {
        
        case cartItemsCount = "cartItemsCount"
        case user_dial_code = "user_dial_code"
        case token = "token"
        case user_phone = "user_phone"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalFavouriteItems = "totalFavouriteItems"
        case user_image = "user_image"
        case user_id = "user_id"
        case user_name = "user_name"
        case currencySymbol = "currencySymbol"
        case credential_email = "credential_email"
        case user_phone_dcode = "user_phone_dcode"
        
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        user_dial_code = try values.decodeIfPresent(String.self, forKey: .user_dial_code)
        token = try values.decodeIfPresent(String.self, forKey: .token)
        user_phone = try values.decodeIfPresent(String.self, forKey: .user_phone)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        user_image = try values.decodeIfPresent(String.self, forKey: .user_image)
        user_id = try values.decodeIfPresent(String.self, forKey: .user_id)
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        credential_email = try values.decodeIfPresent(String.self, forKey: .credential_email)
        user_phone_dcode = try values.decodeIfPresent(String.self, forKey: .user_phone_dcode)
    }
}


struct LoginBaseModel : Codable {
    let msg : String?
    let status : String?
    let data : Data?
    
    enum CodingKeys: String, CodingKey {
        
        case msg = "msg"
        case status = "status"
        case data = "data"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        msg = try values.decodeIfPresent(String.self, forKey: .msg)
        status = try values.decodeIfPresent(String.self, forKey: .status)
        data = try values.decodeIfPresent(Data.self, forKey: .data)
    }
}
