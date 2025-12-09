import Foundation

struct UserProfileMainDataModel : Codable {
    let totalUnreadMessageCount : String?
    let cartItemsCount : String?
    let currencySymbol : String?
    let totalUnreadNotificationCount : String?
    let privacyPolicyLink : String?
    let referralModuleIsEnabled : String?
    let hasDigitalProducts : String?
    let personalInfo : UserPersonalInfoModel?
    let totalFavouriteItems : String?
    let bankInfo : BankDetailsModel?
    let faqLink : String?

    enum CodingKeys: String, CodingKey {

        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case cartItemsCount = "cartItemsCount"
        case currencySymbol = "currencySymbol"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case privacyPolicyLink = "privacyPolicyLink"
        case referralModuleIsEnabled = "referralModuleIsEnabled"
        case hasDigitalProducts = "hasDigitalProducts"
        case personalInfo = "personalInfo"
        case totalFavouriteItems = "totalFavouriteItems"
        case bankInfo = "bankInfo"
        case faqLink = "faqLink"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        privacyPolicyLink = try values.decodeIfPresent(String.self, forKey: .privacyPolicyLink)
        referralModuleIsEnabled = try values.decodeIfPresent(String.self, forKey: .referralModuleIsEnabled)
        hasDigitalProducts = try values.decodeIfPresent(String.self, forKey: .hasDigitalProducts)
        personalInfo = try values.decodeIfPresent(UserPersonalInfoModel.self, forKey: .personalInfo)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        bankInfo = try values.decodeIfPresent(BankDetailsModel.self, forKey: .bankInfo)
        faqLink = try values.decodeIfPresent(String.self, forKey: .faqLink)
    }
}

struct BankDetailsModel : Codable {
    let ub_user_id : String?
    let ub_account_number : String?
    let ub_account_holder_name : String?
    let ub_bank_name : String?
    let ub_bank_address : String?
    let ub_ifsc_swift_code : String?

    enum CodingKeys: String, CodingKey {

        case ub_user_id = "ub_user_id"
        case ub_account_number = "ub_account_number"
        case ub_account_holder_name = "ub_account_holder_name"
        case ub_bank_name = "ub_bank_name"
        case ub_bank_address = "ub_bank_address"
        case ub_ifsc_swift_code = "ub_ifsc_swift_code"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        ub_user_id = try values.decodeIfPresent(String.self, forKey: .ub_user_id)
        ub_account_number = try values.decodeIfPresent(String.self, forKey: .ub_account_number)
        ub_account_holder_name = try values.decodeIfPresent(String.self, forKey: .ub_account_holder_name)
        ub_bank_name = try values.decodeIfPresent(String.self, forKey: .ub_bank_name)
        ub_bank_address = try values.decodeIfPresent(String.self, forKey: .ub_bank_address)
        ub_ifsc_swift_code = try values.decodeIfPresent(String.self, forKey: .ub_ifsc_swift_code)
    }
}

class UserPersonalInfoModel : Codable {
    let user_dob : String?
    let user_company : String?
    let user_fb_access_token : String?
    let user_is_buyer : String?
    let user_state_id : String?
    let user_city : String?
    let user_profile_info : String?
//    let user_dial_code : String?
    let user_referrer_user_id : String?
    let user_country_id : String?
    let credential_verified : String?
    let user_deleted : String?
    let country_name : String?
    let user_order_tracking_url : String?
    let user_name : String?
    let user_updated_on : String?
    let user_regdate : String?
    let user_referral_code : String?
    let user_is_supplier : String?
    let user_address1 : String?
    let user_parent : String?
    let user_preferred_dashboard : String?
    let user_affiliate_commission : String?
    let user_autorenew_subscription : String?
    let credential_active : String?
    let user_zip : String?
    let user_is_affiliate : String?
    let credential_username : String?
    let user_id : String?
    let user_affiliate_referrer_user_id : String?
    let user_phone : String?
    let user_is_shipping_company : String?
    let user_products_services : String?
    let user_registered_initially_for : String?
    let state_name : String?
    let user_is_advertiser : String?
    let userImage : String?
    let credential_email : String?
    let user_address2 : String?
    let user_phone_dcode: String?
    let user_order_return_request_count: String?
    let user_ballance: String?
    let user_wishlist_count: String?

    enum CodingKeys: String, CodingKey {

        case user_dob = "user_dob"
        case user_company = "user_company"
        case user_fb_access_token = "user_fb_access_token"
        case user_is_buyer = "user_is_buyer"
        case user_state_id = "user_state_id"
        case user_city = "user_city"
        case user_profile_info = "user_profile_info"
      //  case user_dial_code = "user_dial_code"
        case user_referrer_user_id = "user_referrer_user_id"
        case user_country_id = "user_country_id"
        case credential_verified = "credential_verified"
        case user_deleted = "user_deleted"
        case country_name = "country_name"
        case user_order_tracking_url = "user_order_tracking_url"
        case user_name = "user_name"
        case user_updated_on = "user_updated_on"
        case user_regdate = "user_regdate"
        case user_referral_code = "user_referral_code"
        case user_is_supplier = "user_is_supplier"
        case user_address1 = "user_address1"
        case user_parent = "user_parent"
        case user_preferred_dashboard = "user_preferred_dashboard"
        case user_affiliate_commission = "user_affiliate_commission"
        case user_autorenew_subscription = "user_autorenew_subscription"
        case credential_active = "credential_active"
        case user_zip = "user_zip"
        case user_is_affiliate = "user_is_affiliate"
        case credential_username = "credential_username"
        case user_id = "user_id"
        case user_affiliate_referrer_user_id = "user_affiliate_referrer_user_id"
        case user_phone = "user_phone"
        case user_is_shipping_company = "user_is_shipping_company"
        case user_products_services = "user_products_services"
        case user_registered_initially_for = "user_registered_initially_for"
        case state_name = "state_name"
        case user_is_advertiser = "user_is_advertiser"
        case userImage = "userImage"
        case credential_email = "credential_email"
        case user_address2 = "user_address2"
        case user_phone_dcode = "user_phone_dcode"
        case user_order_return_request_count = "user_order_return_request_count"
        case user_ballance = "user_ballance"
        case user_wishlist_count = "user_wishlist_count"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        user_dob = try values.decodeIfPresent(String.self, forKey: .user_dob)
        user_company = try values.decodeIfPresent(String.self, forKey: .user_company)
        user_fb_access_token = try values.decodeIfPresent(String.self, forKey: .user_fb_access_token)
        user_is_buyer = try values.decodeIfPresent(String.self, forKey: .user_is_buyer)
        user_state_id = try values.decodeIfPresent(String.self, forKey: .user_state_id)
        user_city = try values.decodeIfPresent(String.self, forKey: .user_city)
        user_profile_info = try values.decodeIfPresent(String.self, forKey: .user_profile_info)
    //    user_dial_code = try values.decodeIfPresent(String.self, forKey: .user_dial_code)
        user_referrer_user_id = try values.decodeIfPresent(String.self, forKey: .user_referrer_user_id)
        user_country_id = try values.decodeIfPresent(String.self, forKey: .user_country_id)
        credential_verified = try values.decodeIfPresent(String.self, forKey: .credential_verified)
        user_deleted = try values.decodeIfPresent(String.self, forKey: .user_deleted)
        country_name = try values.decodeIfPresent(String.self, forKey: .country_name)
        user_order_tracking_url = try values.decodeIfPresent(String.self, forKey: .user_order_tracking_url)
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        user_updated_on = try values.decodeIfPresent(String.self, forKey: .user_updated_on)
        user_regdate = try values.decodeIfPresent(String.self, forKey: .user_regdate)
        user_referral_code = try values.decodeIfPresent(String.self, forKey: .user_referral_code)
        user_is_supplier = try values.decodeIfPresent(String.self, forKey: .user_is_supplier)
        user_address1 = try values.decodeIfPresent(String.self, forKey: .user_address1)
        user_parent = try values.decodeIfPresent(String.self, forKey: .user_parent)
        user_preferred_dashboard = try values.decodeIfPresent(String.self, forKey: .user_preferred_dashboard)
        user_affiliate_commission = try values.decodeIfPresent(String.self, forKey: .user_affiliate_commission)
        user_autorenew_subscription = try values.decodeIfPresent(String.self, forKey: .user_autorenew_subscription)
        credential_active = try values.decodeIfPresent(String.self, forKey: .credential_active)
        user_zip = try values.decodeIfPresent(String.self, forKey: .user_zip)
        user_is_affiliate = try values.decodeIfPresent(String.self, forKey: .user_is_affiliate)
        credential_username = try values.decodeIfPresent(String.self, forKey: .credential_username)
        user_id = try values.decodeIfPresent(String.self, forKey: .user_id)
        user_affiliate_referrer_user_id = try values.decodeIfPresent(String.self, forKey: .user_affiliate_referrer_user_id)
        user_phone = try values.decodeIfPresent(String.self, forKey: .user_phone)
        user_is_shipping_company = try values.decodeIfPresent(String.self, forKey: .user_is_shipping_company)
        user_products_services = try values.decodeIfPresent(String.self, forKey: .user_products_services)
        user_registered_initially_for = try values.decodeIfPresent(String.self, forKey: .user_registered_initially_for)
        state_name = try values.decodeIfPresent(String.self, forKey: .state_name)
        user_is_advertiser = try values.decodeIfPresent(String.self, forKey: .user_is_advertiser)
        userImage = try values.decodeIfPresent(String.self, forKey: .userImage)
        credential_email = try values.decodeIfPresent(String.self, forKey: .credential_email)
        user_address2 = try values.decodeIfPresent(String.self, forKey: .user_address2)
        user_phone_dcode = try values.decodeIfPresent(String.self, forKey: .user_phone_dcode)
        user_order_return_request_count = try values.decodeIfPresent(String.self, forKey: .user_order_return_request_count)
        user_ballance = try values.decodeIfPresent(String.self, forKey: .user_ballance)
        user_wishlist_count = try values.decodeIfPresent(String.self, forKey: .user_wishlist_count)
    }
}
