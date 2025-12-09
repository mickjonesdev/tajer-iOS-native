import Foundation

struct RegisterResponseData : Codable {
    let totalUnreadMessageCount : String?
    let cartItemsCount : String?
    let totalUnreadNotificationCount : String?
    let userId : String?
    let totalFavouriteItems : String?
    let currencySymbol : String?
    let user_name : String?
    let user_image : String?
    let token : String?
    let user_phone_dcode: String?
    let credential_email: String?
    let user_phone: String?
    enum CodingKeys: String, CodingKey {

        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case cartItemsCount = "cartItemsCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case userId = "user_id"
        case totalFavouriteItems = "totalFavouriteItems"
        case currencySymbol = "currencySymbol"
        
        case user_name = "user_name"
        case user_image = "user_image"
        case token  = "token"
        case user_phone_dcode = "user_phone_dcode"
        case credential_email = "credential_email"
        case user_phone = "user_phone"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        userId = try values.decodeIfPresent(String.self, forKey: .userId)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        user_image = try values.decodeIfPresent(String.self, forKey: .user_image)
        token = try values.decodeIfPresent(String.self, forKey: .token)
        user_phone_dcode = try values.decodeIfPresent(String.self, forKey: .user_phone_dcode)
        credential_email = try values.decodeIfPresent(String.self, forKey: .credential_email)
        user_phone = try values.decodeIfPresent(String.self, forKey: .user_phone)
    }

}
