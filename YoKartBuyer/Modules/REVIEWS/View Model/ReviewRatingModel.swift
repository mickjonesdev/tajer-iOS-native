import Foundation

struct ReviewRatingModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let selProdRating : RatingModel?
    let otherRating : [RatingModel]?
    let shopRating : RatingModel?
    let deliveryRating : RatingModel?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case selProdRating = "selProdRating"
        case otherRating = "otherRating"
        case shopRating = "shopRating"
        case deliveryRating = "deliveryRating"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        selProdRating = try values.decodeIfPresent(RatingModel.self, forKey: .selProdRating)
        otherRating = try values.decodeIfPresent([RatingModel].self, forKey: .otherRating)
        shopRating = try values.decodeIfPresent(RatingModel.self, forKey: .shopRating)
        deliveryRating = try values.decodeIfPresent(RatingModel.self, forKey: .deliveryRating)
    }
}

struct RatingModel : Codable {
    let id : String?
    let title : String?
    var isSelected: Bool = false
    
    enum CodingKeys: String, CodingKey {

        case id = "id"
        case title = "title"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        id = try values.decodeIfPresent(String.self, forKey: .id)
        title = try values.decodeIfPresent(String.self, forKey: .title)
    }
}

