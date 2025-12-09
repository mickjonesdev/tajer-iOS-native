//
//  Notification.Name+Extesnsions.swift
//  YoKart
//
//  Created by Mac on 6/22/18.
//  Copyright © 2018 User. All rights reserved.
//

import Foundation

extension Notification.Name {
    static let YKUserLogedOut = Notification.Name("YKUserLogedOut")
    static let YKUserSucessLogin = Notification.Name("UserSucessLogin")
    static let YKLanguageChange = Notification.Name("ChangeLanguage")
    static let YKNotifyConfigureScreen = Notification.Name("NotifyConfigureVC")
    static let YKNotifyUpdateMobile = Notification.Name("NotifyMobileScreen")
    static let YKReadAllNotifications = Notification.Name("ReadAllNotifications")
    static let YKUserAllProductToFavorite = Notification.Name("YKUserAllProductToFavorite")
    
    static let YKUserWallet = Notification.Name("YKUserWallet")
    
    static let selectPickupSlot = Notification.Name("selectPickupSlot")
    
    static let profileTabBarSeleted = Notification.Name("profileTabBarSeleted")
    static let wishListTabBarSeleted = Notification.Name("wishListTabBarSeleted")
    static let cartTabBarSeleted = Notification.Name("cartTabBarSeleted")
    static let refershTranscations = Notification.Name("refershTranscations")
    static let updateEmail = Notification.Name("updateEmail")

}
