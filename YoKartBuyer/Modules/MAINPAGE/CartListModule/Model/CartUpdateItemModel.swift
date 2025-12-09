//
//  CartUpdateItemModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/13/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


struct CartUpdateItemModel : Codable {
    let currencySymbol : String?
    var netPayable : NetPayable?
    let displayRemainingWalletBalance : String?
    let totalFavouriteItems : String?
    let rewardPoints : String?
    let canBeUseRPAmt : String?
    let totalUnreadMessageCount : String?
    let canBeUseRP : String?
    let remainingWalletBalance : String?
    let cartSummary : CartSummary?
    let cartItemsCount : String?
    let totalUnreadNotificationCount : String?
    let userWalletBalance : String?
    let walletCharged : String?
    var orderNetAmount : String?
    let displayUserWalletBalance : String?
    let priceDetail : [PriceDetail]?
    var isFreeDelCoupon : String?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case netPayable = "netPayable"
        case displayRemainingWalletBalance = "displayRemainingWalletBalance"
        case totalFavouriteItems = "totalFavouriteItems"
        case rewardPoints = "rewardPoints"
        case canBeUseRPAmt = "canBeUseRPAmt"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case canBeUseRP = "canBeUseRP"
        case remainingWalletBalance = "remainingWalletBalance"
        case cartSummary = "cartSummary"
        case cartItemsCount = "cartItemsCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case userWalletBalance = "userWalletBalance"
        case walletCharged = "walletCharged"
        case orderNetAmount = "orderNetAmount"
        case displayUserWalletBalance = "displayUserWalletBalance"
        case priceDetail = "priceDetail"
        case isFreeDelCoupon = "isFreeDelCoupon"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        netPayable = try values.decodeIfPresent(NetPayable.self, forKey: .netPayable)
        displayRemainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayRemainingWalletBalance)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        rewardPoints = try values.decodeIfPresent(String.self, forKey: .rewardPoints)
        canBeUseRPAmt = try values.decodeIfPresent(String.self, forKey: .canBeUseRPAmt)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        canBeUseRP = try values.decodeIfPresent(String.self, forKey: .canBeUseRP)
        remainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .remainingWalletBalance)
        cartSummary = try values.decodeIfPresent(CartSummary.self, forKey: .cartSummary)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        userWalletBalance = try values.decodeIfPresent(String.self, forKey: .userWalletBalance)
        walletCharged = try values.decodeIfPresent(String.self, forKey: .walletCharged)
        orderNetAmount = try values.decodeIfPresent(String.self, forKey: .orderNetAmount)
        displayUserWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayUserWalletBalance)
        priceDetail = try values.decodeIfPresent([PriceDetail].self, forKey: .priceDetail)
        isFreeDelCoupon = try values.decodeIfPresent(String.self, forKey: .isFreeDelCoupon)
    }

}
