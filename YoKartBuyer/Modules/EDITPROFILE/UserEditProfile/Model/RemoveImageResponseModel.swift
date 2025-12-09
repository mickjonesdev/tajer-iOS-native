import Foundation

struct RemoveImageResponseModel : Codable {
    let totalFavouriteItems : String?
    let totalUnreadNotificationCount : String?
    let currencySymbol : String?
    let cartItemsCount : String?
    let totalUnreadMessageCount : String?
    let userImage : String?
    
    enum CodingKeys: String, CodingKey {
        
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case currencySymbol = "currencySymbol"
        case cartItemsCount = "cartItemsCount"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case userImage = "userImage"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        userImage = try values.decodeIfPresent(String.self, forKey: .userImage)
    }
    
}
