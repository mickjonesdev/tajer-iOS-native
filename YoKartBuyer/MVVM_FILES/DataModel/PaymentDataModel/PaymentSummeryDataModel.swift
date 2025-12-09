//
//  PaymentSummeryDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 8/19/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension PostVM {
    //MARK:- Patment Type  List Parsing
    func paymentSummery(responseDict : ResponseJSON){
        if let responseData = try? responseDict["data"].rawData() {
            do {
                paymentSummmeryData = try JSONDecoder().decode(PaymentSummeryModel.self, from: responseData)
            }  catch let error {
                print(error)
            }  }
         }
    
    func baseModelResponse(responseDict : ResponseJSON){
        if let responseData = try? responseDict["data"].rawData() {
            do {
                baseModelResponse = try JSONDecoder().decode(AppBaseModel.self, from: responseData)
             }  catch let error {
                print(error)
            }  }
      }
    
    
   }


extension UserVM {
    func walletChargeResponse(responseDict : ResponseJSON){
        if let responseData = try? responseDict["data"].rawData() {
            do {
                walletRechargeResponse = try JSONDecoder().decode(PaymentSummeryModel.self, from: responseData)
            }  catch let error {
                print(error)
            }  }
      }
}


struct AppBaseModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let orderId : String?
    let orderType : String?
    let orderPayment : String?


enum CodingKeys: String, CodingKey {
    case currencySymbol = "currencySymbol"
    case totalFavouriteItems = "totalFavouriteItems"
    case totalUnreadMessageCount = "totalUnreadMessageCount"
    case totalUnreadNotificationCount = "totalUnreadNotificationCount"
    case cartItemsCount = "cartItemsCount"
    case orderId = "orderId"
    case orderType = "orderType"
    case orderPayment = "orderPayment"
 
}

init(from decoder: Decoder) throws {
    let values = try decoder.container(keyedBy: CodingKeys.self)
    currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
    totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
    totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
    totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
    cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
    orderId = try values.decodeIfPresent(String.self, forKey: .orderId)
    orderType = try values.decodeIfPresent(String.self, forKey: .orderType)
    orderPayment = try values.decodeIfPresent(String.self, forKey: .orderPayment)
  }

}

class PaymentSummeryModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let orderId : String?
    let orderType : String?
    let order_id : String?
    var paymentMethods : [PulginMethods]?
    let userWalletBalance : String?
    var isUseWallet: Bool = true
    var rewardPoints : String?
    let canBeUseRP : String?
    let canBeUseRPAmt : String?
    var usingRewardPoint: String?
    let remainingWalletBalance : String?
    let orderNetAmount : String?
    let displayUserWalletBalance : String?
    let displayRemainingWalletBalance : String?
    let orderPayment : String?
    var priceDetail : [PriceDetail]?
    var netPayable : NetPayable?
    var cartSummary:CartSummary?
    var canUseWalletForPayment:String?
    var isFreeDelCoupon: String?
    
    enum CodingKeys: String, CodingKey {
        case canUseWalletForPayment = "canUseWalletForPayment"
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case orderId = "orderId"
        case orderType = "orderType"
        case paymentMethods = "paymentMethods"
        case userWalletBalance = "userWalletBalance"
        case rewardPoints = "rewardPoints"
        case canBeUseRP = "canBeUseRP"
        case canBeUseRPAmt = "canBeUseRPAmt"
        case remainingWalletBalance = "remainingWalletBalance"
        case orderNetAmount = "orderNetAmount"
        case orderPayment = "orderPayment"
        case priceDetail = "priceDetail"
        case netPayable = "netPayable"
        case order_id = "order_id"
        case displayUserWalletBalance = "displayUserWalletBalance"
        case displayRemainingWalletBalance = "displayRemainingWalletBalance"
        case cartSummary = "cartSummary"
        case isFreeDelCoupon = "isFreeDelCoupon"
    }
    
    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        orderId = try values.decodeIfPresent(String.self, forKey: .orderId)
        orderType = try values.decodeIfPresent(String.self, forKey: .orderType)
        paymentMethods = try values.decodeIfPresent([PulginMethods].self, forKey: .paymentMethods)
        userWalletBalance = try values.decodeIfPresent(String.self, forKey: .userWalletBalance)
        rewardPoints = try values.decodeIfPresent(String.self, forKey: .rewardPoints)
        canBeUseRP = try values.decodeIfPresent(String.self, forKey: .canBeUseRP)
        canBeUseRPAmt = try values.decodeIfPresent(String.self, forKey: .canBeUseRPAmt)
        remainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .remainingWalletBalance)
        orderNetAmount = try values.decodeIfPresent(String.self, forKey: .orderNetAmount)
        orderPayment = try values.decodeIfPresent(String.self, forKey: .orderNetAmount)
        priceDetail = try values.decodeIfPresent([PriceDetail].self, forKey: .priceDetail)
        netPayable = try values.decodeIfPresent(NetPayable.self, forKey: .netPayable)
        order_id = try values.decodeIfPresent(String.self, forKey: .order_id)
        displayUserWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayUserWalletBalance)
        displayRemainingWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayRemainingWalletBalance)
        cartSummary = try values.decodeIfPresent(CartSummary.self, forKey: .cartSummary)
        canUseWalletForPayment = try values.decodeIfPresent(String.self, forKey: .canUseWalletForPayment)
        isFreeDelCoupon = try values.decodeIfPresent(String.self, forKey: .isFreeDelCoupon)
        //isUseWallet = canUseWalletForPayment?.toBoolValue ?? false
    }
    
}


struct PulginMethods: Codable {
    
    let image : String?
    let plugin_name : String?
    let plugin_code : String?
    let plugin_active : String?
    let plugin_id: String?
    let plugin_description : String?
    var tokens: [CardToken]? = nil

    //var isWallet:Bool = false
    
//    enum CodingKeys: String, CodingKey {
//
//        case plugin_name = "plugin_name"
//        case plugin_code = "plugin_code"
//        case plugin_active = "plugin_active"
//        case plugin_id = "plugin_id"
//        case plugin_description = "plugin_description"
//        case image = "image"
//    }
//
//    init(from decoder: Decoder) throws {
//        let values = try decoder.container(keyedBy: CodingKeys.self)
//        plugin_name = try values.decodeIfPresent(String.self, forKey: .plugin_name)
//        plugin_code = try values.decodeIfPresent(String.self, forKey: .plugin_code)
//        plugin_active = try values.decodeIfPresent(String.self, forKey: .plugin_active)
//        plugin_id = try values.decodeIfPresent(String.self, forKey: .plugin_id)
//        plugin_description = try values.decodeIfPresent(String.self, forKey: .plugin_description)
//        image = try values.decodeIfPresent(String.self, forKey: .image)
//    }
    
    
}

struct PaymentMethodss : Codable {
    let pmethod_id : String?
    let pmethod_name : String?
    let pmethod_code : String?
    let pmethod_description : String?
    let image : String?
    
    enum CodingKeys: String, CodingKey {
        
        case pmethod_id = "pmethod_id"
        case pmethod_name = "pmethod_name"
        case pmethod_code = "pmethod_code"
        case pmethod_description = "pmethod_description"
        case image = "image"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        pmethod_id = try values.decodeIfPresent(String.self, forKey: .pmethod_id)
        pmethod_name = try values.decodeIfPresent(String.self, forKey: .pmethod_name)
        pmethod_code = try values.decodeIfPresent(String.self, forKey: .pmethod_code)
        pmethod_description = try values.decodeIfPresent(String.self, forKey: .pmethod_description)
        image = try values.decodeIfPresent(String.self, forKey: .image)
    }
    
}

struct PaymentMethods : Codable {
    let plugin_name : String?
    let plugin_code : String?
    let plugin_description : String?
    let plugin_active : String?
    let plugin_id : String?
    let image : String?
    
    enum CodingKeys: String, CodingKey {
        
        case plugin_name = "plugin_name"
        case plugin_code = "plugin_code"
        case plugin_description = "plugin_description"
        case plugin_active = "plugin_active"
        case image = "image"
        case plugin_id = "plugin_id"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        plugin_name = try values.decodeIfPresent(String.self, forKey: .plugin_name)
        plugin_code = try values.decodeIfPresent(String.self, forKey: .plugin_code)
        plugin_active = try values.decodeIfPresent(String.self, forKey: .plugin_active)
        plugin_description = try values.decodeIfPresent(String.self, forKey: .plugin_description)
        plugin_id = try values.decodeIfPresent(String.self, forKey: .plugin_id)
        image = try values.decodeIfPresent(String.self, forKey: .image)
    }
    
}




// MARK: - SetupShippingModel
struct SetupShippingModel: Codable {
    let userWalletBalance, rewardPoints: String?
    let netPayable: NetPayable?
    let orderNetAmount, canBeUseRPAmt, orderID, totalUnreadMessageCount: String?
    let displayRemainingWalletBalance, canBeUseRP, remainingWalletBalance, displayUserWalletBalance: String?
    let cartItemsCount: String?
    let cartSummary: CartSummary?
    let totalFavouriteItems, currencySymbol: String?
    let rewardPointsDetail: RewardPointsDetail?
    let priceDetail: [NetPayable]?
    let walletCharged, totalUnreadNotificationCount: String?

    enum CodingKeys: String, CodingKey {
        case userWalletBalance, rewardPoints, netPayable, orderNetAmount, canBeUseRPAmt
        case orderID = "orderId"
        case totalUnreadMessageCount, displayRemainingWalletBalance, canBeUseRP, remainingWalletBalance, displayUserWalletBalance, cartItemsCount, cartSummary, totalFavouriteItems, currencySymbol, rewardPointsDetail, priceDetail, walletCharged, totalUnreadNotificationCount
    }
}

