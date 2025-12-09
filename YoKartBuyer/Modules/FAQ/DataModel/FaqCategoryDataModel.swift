import Foundation

class FaqCategoryDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    var faqMainCat : String?
    let listCategories : [FaqListCategories]?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case faqMainCat = "faqMainCat"
        case listCategories = "listCategories"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        faqMainCat = try values.decodeIfPresent(String.self, forKey: .faqMainCat)
        listCategories = try values.decodeIfPresent([FaqListCategories].self, forKey: .listCategories)
    }
}

struct FaqListCategories : Codable {
    let faqcat_name : String?
    let faqcat_id : String?
    let faq_count : String?

    enum CodingKeys: String, CodingKey {

        case faqcat_name = "faqcat_name"
        case faqcat_id = "faqcat_id"
        case faq_count = "faq_count"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        faqcat_name = try values.decodeIfPresent(String.self, forKey: .faqcat_name)
        faqcat_id = try values.decodeIfPresent(String.self, forKey: .faqcat_id)
        faq_count = try values.decodeIfPresent(String.self, forKey: .faq_count)
    }
}


class FaqCategoryDetailsModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let list : [FaQCategoryDetailsList]?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case list = "list"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        list = try values.decodeIfPresent([FaQCategoryDetailsList].self, forKey: .list)
    }
}


struct FaQCategoryDetailsList : Codable {
    let faqcat_id : String?
    let faqcat_identifier : String?
    let faqcat_active : String?
    let faqcat_type : String?
    let faqcat_deleted : String?
    let faqcat_display_order : String?
    let faqcat_featured : String?
    let faqcatlang_faqcat_id : String?
    let faqcatlang_lang_id : String?
    let faqcat_name : String?
    let faq_id : String?
    let faq_faqcat_id : String?
    let faq_identifier : String?
    let faq_active : String?
    let faq_deleted : String?
    let faq_display_order : String?
    let faq_featured : String?
    let faqlang_faq_id : String?
    let faqlang_lang_id : String?
    let faq_title : String?
    let faq_content : String?
    var isExpand: Bool = false

    enum CodingKeys: String, CodingKey {

        case faqcat_id = "faqcat_id"
        case faqcat_identifier = "faqcat_identifier"
        case faqcat_active = "faqcat_active"
        case faqcat_type = "faqcat_type"
        case faqcat_deleted = "faqcat_deleted"
        case faqcat_display_order = "faqcat_display_order"
        case faqcat_featured = "faqcat_featured"
        case faqcatlang_faqcat_id = "faqcatlang_faqcat_id"
        case faqcatlang_lang_id = "faqcatlang_lang_id"
        case faqcat_name = "faqcat_name"
        case faq_id = "faq_id"
        case faq_faqcat_id = "faq_faqcat_id"
        case faq_identifier = "faq_identifier"
        case faq_active = "faq_active"
        case faq_deleted = "faq_deleted"
        case faq_display_order = "faq_display_order"
        case faq_featured = "faq_featured"
        case faqlang_faq_id = "faqlang_faq_id"
        case faqlang_lang_id = "faqlang_lang_id"
        case faq_title = "faq_title"
        case faq_content = "faq_content"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        faqcat_id = try values.decodeIfPresent(String.self, forKey: .faqcat_id)
        faqcat_identifier = try values.decodeIfPresent(String.self, forKey: .faqcat_identifier)
        faqcat_active = try values.decodeIfPresent(String.self, forKey: .faqcat_active)
        faqcat_type = try values.decodeIfPresent(String.self, forKey: .faqcat_type)
        faqcat_deleted = try values.decodeIfPresent(String.self, forKey: .faqcat_deleted)
        faqcat_display_order = try values.decodeIfPresent(String.self, forKey: .faqcat_display_order)
        faqcat_featured = try values.decodeIfPresent(String.self, forKey: .faqcat_featured)
        faqcatlang_faqcat_id = try values.decodeIfPresent(String.self, forKey: .faqcatlang_faqcat_id)
        faqcatlang_lang_id = try values.decodeIfPresent(String.self, forKey: .faqcatlang_lang_id)
        faqcat_name = try values.decodeIfPresent(String.self, forKey: .faqcat_name)
        faq_id = try values.decodeIfPresent(String.self, forKey: .faq_id)
        faq_faqcat_id = try values.decodeIfPresent(String.self, forKey: .faq_faqcat_id)
        faq_identifier = try values.decodeIfPresent(String.self, forKey: .faq_identifier)
        faq_active = try values.decodeIfPresent(String.self, forKey: .faq_active)
        faq_deleted = try values.decodeIfPresent(String.self, forKey: .faq_deleted)
        faq_display_order = try values.decodeIfPresent(String.self, forKey: .faq_display_order)
        faq_featured = try values.decodeIfPresent(String.self, forKey: .faq_featured)
        faqlang_faq_id = try values.decodeIfPresent(String.self, forKey: .faqlang_faq_id)
        faqlang_lang_id = try values.decodeIfPresent(String.self, forKey: .faqlang_lang_id)
        faq_title = try values.decodeIfPresent(String.self, forKey: .faq_title)
        faq_content = try values.decodeIfPresent(String.self, forKey: .faq_content)
    }
}
