//
//  UserDeafultData.swift
//  YoKartBuyer
//
//  Created by Mac on 6/26/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

enum UserDefaultKey: String {
    case kUserName = "user_name"
    case kLoginToken = "token"
    case kUserId = "user_id"
    case kuserImage = "user_image"
    case kUserEmail = "user_email"
    case kUserphone = "user_phone"
    case kisLoign = "isLoign"
    case kfirebaseToken = "firebaseToken"
    case ktempUserId = "tempUserId"
    case kcurrencyCode = "currencyCode"
    case kLanguageID = "LanguageID"
    case KAppSessionToken = "AppSessionToken"
    case isupdatingLocation = "isupdatingLocation"
    
    case kFavourite = "favourite"
    case UserID
    case kCartList = "cartList"
    case kAddressList = "addressList"
    case kShippingItemsList = "ShippingItemsList"
    case kHomePage = "Home"
    case khomePageNavItem = "homePageNavItem"
    case kProduct  = "Product"
    case localiseFileName
    case currentLanguage
    case socialEnables
    case appTheming
    case wishListEnable
    case updateToken
    case userAddress
    case kdailingCode = "dailingCode"
    case isLoginWithMobileEnable = "isLoginWithMobileEnable"
    case isSeeReview = "isSeeReview"
    case referalToken = "referalToken"
    case isLogInSocial = "isLogInSocial"
    case geolocationData
    case locationEnable
    case isLoginSkipped
    case isNewsLetterEnabled
    case expandedCategories = "expandedCategories"
    case minimumOrderCartAmount = "minimumOrderCartAmount"
    case CONF_DEFAULT_PLUGIN_6 = "CONF_DEFAULT_PLUGIN_6"
    case CONF_SIGNUP_WITH_PHONE_ENABLE = "CONF_SIGNUP_WITH_PHONE_ENABLE"
    case CurrentOrderId = "CurrentOrderId"
    case CONF_ENABLE_WITHDRAWALS = "CONF_ENABLE_WITHDRAWALS"
}


class UserDeafultData {
    static var minimumOrderCartAmount :String? {
        get { return _get(forkey: .minimumOrderCartAmount) as? String }
        set { _set(newValue, forkey: .minimumOrderCartAmount) }
    }
    
    static var currentOrderId :String? {
        get { return _get(forkey: .CurrentOrderId) as? String }
        set { _set(newValue, forkey: .CurrentOrderId) }
    }

    static var verifyNumber :String? {
        get { return _get(forkey: .CONF_DEFAULT_PLUGIN_6) as? String }
        set { _set(newValue, forkey: .CONF_DEFAULT_PLUGIN_6) }
    }

    static var isNewsLetterEnabled: String? {
        get { return _get(forkey: .isNewsLetterEnabled) as? String }
        set { _set(newValue, forkey: .isNewsLetterEnabled) }
    }
    static var CONF_SIGNUP_WITH_PHONE_ENABLE: String? {
        get { return _get(forkey: .CONF_SIGNUP_WITH_PHONE_ENABLE) as? String }
        set { _set(newValue, forkey: .CONF_SIGNUP_WITH_PHONE_ENABLE) }
    }
    static var expandedCategories:String? {
        get { return _get(forkey: .expandedCategories) as? String }
        set { _set(newValue, forkey: .expandedCategories) }
    }
    
    static var isLoginSkipped : Bool? {
        get { return _get(forkey: .isLoginSkipped) as? Bool }
        set { _set(newValue, forkey: .isLoginSkipped) }
    }
    
    static var referalToken: String? {
        get { return _get(forkey: .referalToken) as? String }
        set { return _set(newValue, forkey: .referalToken)}
    }
    
    static var isLogInSocial: Bool? {
        get { return _get(forkey: .isLogInSocial) as? Bool }
        set { return _set(newValue, forkey: .isLogInSocial)}
    }
    
    static var dialCode:String? {
        get { return _get(forkey: .kdailingCode) as? String }
        set { _set(newValue, forkey: .kdailingCode) }
    }
    
    static var currentUserAddress:String? {
        get { return _get(forkey: .userAddress) as? String }
        set { _set(newValue, forkey: .userAddress) }
    }
    
    static var Username :String? {
           get { return _get(forkey: .kUserName) as? String }
           set { _set(newValue, forkey: .kUserName) }
       }
    
    static var userID:String? {
        get { return _get(forkey: .UserID) as? String }
        set { _set(newValue, forkey: .UserID) }
    }
    
    static var currentLanguage: YKLanguageModel? {
        get {
            if let languageData = _get(forkey: .currentLanguage) as? Data,
                let language = try? JSONDecoder().decode(YKLanguageModel.self, from: languageData) {
                return language
            } else {
                return nil
            }
        } set {
            if let newValue = newValue,
                let languagesData = try? JSONEncoder().encode(newValue) {
                _set(languagesData, forkey: .currentLanguage)
            } else {
                _set(nil, forkey: .currentLanguage)
            }
            
        }
    }
   
    static var geoLocationData: GeoLocationDataModel? {
           get {
               if let languageData = _get(forkey: .geolocationData) as? Data,
                   let language = try? JSONDecoder().decode(GeoLocationDataModel.self, from: languageData) {
                   return language
               } else {
                   return nil
               }
           } set {
               if let newValue = newValue,
                   let languagesData = try? JSONEncoder().encode(newValue) {
                   _set(languagesData, forkey: .geolocationData)
               } else {
                   _set(nil, forkey: .geolocationData)
               }
               
           }
       }
    
    static var isGeoLocationEnable:String? {
        get { return _get(forkey: .locationEnable) as? String }
        set { _set(newValue, forkey: .locationEnable) }
    }
    
    static var appThemeSetting: ThemeSettingModel? {
        get {
            if let themeData = _get(forkey: .appTheming) as? Data,
                let theme = try? JSONDecoder().decode(ThemeSettingModel.self, from: themeData) {
                return theme
            } else {
                return nil
            }
        } set {
            if let newValue = newValue,
                let themeData = try? JSONEncoder().encode(newValue) {
                _set(themeData, forkey: .appTheming)
            } else {
                _set(nil, forkey: .appTheming)
            }
            
        }
    }
    
    static var socialEnablePulgins: EnableStatus? {
        get {
            if let social = _get(forkey: .socialEnables) as? Data,
                let socialPulgin = try? JSONDecoder().decode(EnableStatus.self, from: social) {
                return socialPulgin
            } else {
                return nil
            }
        } set {
            if let newValue = newValue,
                let pulginsData = try? JSONEncoder().encode(newValue) {
                _set(pulginsData, forkey: .socialEnables)
            } else {
                _set(nil, forkey: .socialEnables)
            }
            
        }
    }
    static var currencyCode:String? {
        get { return _get(forkey: .kcurrencyCode) as? String }
        set { _set(newValue, forkey: .kcurrencyCode) }
    }
    
    static var languageId :String? {
        get { return _get(forkey: .kLanguageID) as? String }
        set { _set(newValue, forkey: .kLanguageID) }
    }
    
    
    static var appSessionToken :String? {
        get { return _get(forkey: .KAppSessionToken) as? String }
        set { _set(newValue, forkey: .KAppSessionToken) }
    }

    static var isWishlistEnable :String? {
           get { return _get(forkey: .wishListEnable) as? String }
           set { _set(newValue, forkey: .wishListEnable) }
       }
    static var CONF_ENABLE_WITHDRAWALS :String? {
           get { return _get(forkey: .CONF_ENABLE_WITHDRAWALS) as? String }
           set { _set(newValue, forkey: .CONF_ENABLE_WITHDRAWALS) }
       }
    
     static var isLoign : Bool? {
        return self.loginToken != nil
    }
    
    static var isSeeCartOverlayTutorial : Bool? {
        get { return _get(forkey: .kCartList) as? Bool }
        set { _set(newValue, forkey: .kCartList) }
    }
    static var isSeeFavouriteOverlayTutorial : Bool? {
        get { return _get(forkey: .kFavourite) as? Bool }
        set { _set(newValue, forkey: .kFavourite) }
    }
    static var isSeeAddressOverlayTutorial : Bool? {
        get { return _get(forkey: .kAddressList) as? Bool }
        set { _set(newValue, forkey: .kAddressList) }
    }
    static var isHomeOverlayTutorial : Bool? {
        get { return _get(forkey: .kHomePage) as? Bool }
        set { _set(newValue, forkey: .kHomePage) }
    }
    
    static var isHomeNaigationItemOverlay : Bool? {
        get { return _get(forkey: .khomePageNavItem) as? Bool }
        set { _set(newValue, forkey: .khomePageNavItem) }
    }
    
    static var isSeeShippingOverlayTutorial : Bool? {
        get { return _get(forkey: .kShippingItemsList) as? Bool }
        set { _set(newValue, forkey: .kShippingItemsList) }
    }
    
    static var isUpdateFirebaseTokenGuestUser : Bool? {
        get { return _get(forkey: .updateToken) as? Bool }
        set { _set(newValue, forkey: .updateToken) }
    }
    
  
    
    static var isSeeProductDetailsOverlayTutorial : Bool? {
        get { return _get(forkey: .kProduct) as? Bool }
        set { _set(newValue, forkey: .kProduct) }
    }
    static var loginToken:String? {
        get { return _get(forkey: .kLoginToken) as? String }
        set { _set(newValue, forkey: .kLoginToken) }
    }
    static var isupdatingLocation:Bool? {
        get { return _get(forkey: .isupdatingLocation) as? Bool }
        set { _set(newValue, forkey: .isupdatingLocation) }
    }
    static var firebaseToken:String? {
        get { return _get(forkey: .kfirebaseToken) as? String }
        set { _set(newValue, forkey: .kfirebaseToken) }
    }
    
    static var tempUserId:String? {
        get { return _get(forkey: .ktempUserId) as? String }
        set { _set(newValue, forkey: .ktempUserId) }
    }
    
    
    static var UserID:String? {
        get { return _get(forkey: .kUserId) as? String }
        set { _set(newValue, forkey: .kUserId) }
    }
    
    
    static var userImage:String? {
        get { return _get(forkey: .kuserImage) as? String }
        set { _set(newValue, forkey: .kuserImage) }
    }
    
    static var userEmail:String? {
        get { return _get(forkey: .kUserEmail) as? String }
        set { _set(newValue, forkey: .kUserEmail) }
    }
    
    
    static var userPhone:String? {
        get { return _get(forkey: .kUserphone) as? String }
        set { _set(newValue, forkey: .kUserphone) }
    }
    
    static var isLoginWithMobileEnable:String? {
        get { return _get(forkey: .isLoginWithMobileEnable) as? String }
        set { _set(newValue, forkey: .isLoginWithMobileEnable) }
    }
    
    static var isSeeAddReview:String? {
        get { return _get(forkey: .isSeeReview) as? String }
        set { _set(newValue, forkey: .isSeeReview) }
    }
    
    static var localiseFileName: String? {
        get { return _get(forkey: .localiseFileName) as? String }
        set { _set(newValue, forkey: .localiseFileName) }
    }
    
    private static func _set(_ value: Any?, forkey key: UserDefaultKey) {
        UserDefaults.standard.set(value, forKey: key.rawValue)
    }
    
    private static func _get(forkey key: UserDefaultKey)-> Any? {
        return UserDefaults.standard.value(forKey: key.rawValue)
    }
}
