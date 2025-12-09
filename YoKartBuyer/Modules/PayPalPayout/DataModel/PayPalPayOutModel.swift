import Foundation

class PayPalPayOutModel {
    var amount: Float?
    var email: String?
    var papPalId: String?
    
    init() {
        
    }
    
    func getParams() -> [String: Any] {
        var dict = [String: Any]()
        dict["amount"] = amount
        dict["email"] = email
        dict["paypal_id"] = papPalId
        return dict
    }
}

struct WithDrawRequestPayoutModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let isBankPayoutEnabled : String?
    let payoutPlugins : [PaymentMethods]?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case isBankPayoutEnabled = "isBankPayoutEnabled"
        case payoutPlugins = "payoutPlugins"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        isBankPayoutEnabled = try values.decodeIfPresent(String.self, forKey: .isBankPayoutEnabled)
        payoutPlugins = try values.decodeIfPresent([PaymentMethods].self, forKey: .payoutPlugins)
    }
}


