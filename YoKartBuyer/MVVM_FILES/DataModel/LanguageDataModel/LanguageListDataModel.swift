//
//  LanguageListDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/22/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

extension UserVM {
    
    //MARK:- LocalLanguage  List
    func getlanguageList(responseDict : ResponseJSON){
        var requestData : [YKLanguageModel]?
        if let responseData = try? responseDict["data"]["languages"].rawData() {
            do {
                requestData = try JSONDecoder().decode([YKLanguageModel].self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        getLanguageLabelsList = requestData
    }
}


struct LanguageDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let languageCode : String?
    let langLabelUpdatedAt : String?
    let downloadUrl : String?
    let isWishlistEnable : String?
    let CONF_ENABLE_WITHDRAWALS : String?
    let canSendSms : String?
    let canAddReview : String?
    let locationEnable: String?
    //let languageLabels : LanguageLabels?
    let languageLabels : YKLanguageModel?
    let appThemeSetting : ThemeSettingModel?
    var currency_id: String?
    let siteLangId : String?
    let newsletterEnabled: String?
    let app_session_id: String?
    let CONF_SINGLE_SELLER_CART:Bool?
    let CONF_MIN_ORDER_VALUE_FOR_FREE_SHIPPING:String?
    let CONF_SMS_PLUGIN_ENABLED: String?
    let CONF_SIGNUP_WITH_PHONE_ENABLE: String?

    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case languageCode = "languageCode"
        case langLabelUpdatedAt = "langLabelUpdatedAt"
        case downloadUrl = "downloadUrl"
        case isWishlistEnable = "isWishlistEnable"
        case canSendSms = "canSendSms"
        case canAddReview = "canAddReview"
        case languageLabels = "languageLabels"
        case appThemeSetting = "appThemeSetting"
        case locationEnable  = "CONF_ENABLE_GEO_LOCATION"
        case currency_id = "currency_id"
        case CONF_ENABLE_WITHDRAWALS = "CONF_ENABLE_WITHDRAWALS"
        case siteLangId = "siteLangId"
        case newsletterEnabled = "newsletterEnabled"
        case app_session_id = "app_session_id"
        case CONF_SINGLE_SELLER_CART = "CONF_SINGLE_SELLER_CART"
        case CONF_MIN_ORDER_VALUE_FOR_FREE_SHIPPING = "CONF_MIN_ORDER_VALUE_FOR_FREE_SHIPPING"
        case CONF_SMS_PLUGIN_ENABLED = "CONF_SMS_PLUGIN_ENABLED"
        case CONF_SIGNUP_WITH_PHONE_ENABLE = "CONF_SIGNUP_WITH_PHONE_ENABLE"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        languageCode = try values.decodeIfPresent(String.self, forKey: .languageCode)
        langLabelUpdatedAt = try values.decodeIfPresent(String.self, forKey: .langLabelUpdatedAt)
        downloadUrl = try values.decodeIfPresent(String.self, forKey: .downloadUrl)
       // languageLabels =  try values.decode(LanguageLabels.self, forKey: .languageLabels)
        isWishlistEnable = try values.decodeIfPresent(String.self, forKey: .isWishlistEnable)
        canSendSms = try values.decodeIfPresent(String.self, forKey: .canSendSms)
        canAddReview = try values.decodeIfPresent(String.self, forKey: .canAddReview)
        languageLabels =  try values.decode(YKLanguageModel.self, forKey: .languageLabels)
        appThemeSetting = try values.decode(ThemeSettingModel.self, forKey: .appThemeSetting)
        locationEnable = try values.decodeIfPresent(String.self, forKey: .locationEnable)
        currency_id = try values.decodeIfPresent(String.self, forKey: .currency_id)
        siteLangId = try values.decodeIfPresent(String.self, forKey: .siteLangId)
        newsletterEnabled = try values.decodeIfPresent(String.self, forKey: .newsletterEnabled)
        app_session_id = try values.decodeIfPresent(String.self, forKey: .app_session_id)
        CONF_SIGNUP_WITH_PHONE_ENABLE = try values.decodeIfPresent(String.self, forKey: .CONF_SIGNUP_WITH_PHONE_ENABLE)

        CONF_MIN_ORDER_VALUE_FOR_FREE_SHIPPING = try values.decodeIfPresent(String.self, forKey: .CONF_MIN_ORDER_VALUE_FOR_FREE_SHIPPING)
        CONF_SMS_PLUGIN_ENABLED = try values.decodeIfPresent(String.self, forKey: .CONF_SMS_PLUGIN_ENABLED)
        CONF_ENABLE_WITHDRAWALS = try values.decodeIfPresent(String.self, forKey: .CONF_ENABLE_WITHDRAWALS)
        let isSIngleSeller = try values.decodeIfPresent(String.self, forKey: .CONF_SINGLE_SELLER_CART)
        isSIngleSeller == "1" ? (CONF_SINGLE_SELLER_CART = true) : (CONF_SINGLE_SELLER_CART = false)
        UserDefaults.isSingleVender = CONF_SINGLE_SELLER_CART
    }
    
}


struct LanguageLabels : Codable {
    let language_code : String
    let downloadUrl : String
    let langLabelUpdatedAt : String?

    enum CodingKeys: String, CodingKey {

        case language_code = "language_code"
        case downloadUrl = "downloadUrl"
        case langLabelUpdatedAt = "langLabelUpdatedAt"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        language_code = try values.decode(String.self, forKey: .language_code)
        downloadUrl = try values.decode(String.self, forKey: .downloadUrl)
        langLabelUpdatedAt = try values.decodeIfPresent(String.self, forKey: .langLabelUpdatedAt)
    }

}

struct ThemeSettingModel : Codable {
    let primaryThemeColor : String?
    let secondaryInverseThemeColor : String?
    let primaryInverseThemeColor : String?
    let secondaryThemeColor : String?
    let mainScreenImage : String?
    let logo : String?

    enum CodingKeys: String, CodingKey {

        case primaryThemeColor = "primaryThemeColor"
        case secondaryInverseThemeColor = "secondaryInverseThemeColor"
        case primaryInverseThemeColor = "primaryInverseThemeColor"
        case secondaryThemeColor = "secondaryThemeColor"
        case mainScreenImage = "mainScreenImage"
        case logo = "logo"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        primaryThemeColor = try values.decodeIfPresent(String.self, forKey: .primaryThemeColor)
        secondaryInverseThemeColor = try values.decodeIfPresent(String.self, forKey: .secondaryInverseThemeColor)
        primaryInverseThemeColor = try values.decodeIfPresent(String.self, forKey: .primaryInverseThemeColor)
        secondaryThemeColor = try values.decodeIfPresent(String.self, forKey: .secondaryThemeColor)
        mainScreenImage = try values.decodeIfPresent(String.self, forKey: .mainScreenImage)
        logo = try values.decodeIfPresent(String.self, forKey: .logo)
    }

}


struct YKLanguageModel : Codable {
    let language_id : String?
    let language_code : String
    let language_flag : String?
    let language_name : String?
    let language_active : String?
    let language_css : String?
    let downloadUrl : String?
    let langLabelUpdatedAt : String?
    let language_layout_direction : YKLaguageDirection
    let isSiteDefaultLang : String?
    
    enum CodingKeys: String, CodingKey {
        
        case language_id = "language_id"
        case language_code = "language_code"
        case language_flag = "language_flag"
        case language_name = "language_name"
        case language_active = "language_active"
        case language_css = "language_css"
        case downloadUrl = "downloadUrl"
        case langLabelUpdatedAt = "langLabelUpdatedAt"
        case language_layout_direction = "language_layout_direction"
        case isSiteDefaultLang = "isSiteDefaultLang"
    }

}

enum YKLaguageDirection: String, Codable {
    case ltr
    case rtl
    
    var semantic: UISemanticContentAttribute {
        switch self {
        case .ltr:
            return .forceLeftToRight
        case .rtl:
            return .forceRightToLeft
        }
    }
    
}
