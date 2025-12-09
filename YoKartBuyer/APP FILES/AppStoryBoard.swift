//
//  AppStoryBoard.swift
//  YoKartBuyer
//
//  Created by Mac on 6/4/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

enum AppStoryboard : String {
    case Main = "Main"
    case UserAuthentication = "UserAuth"
    case ShippingAddress = "Address"
    case OrderDetails = "orders"
    case PaymentDetails = "Paymemt"
    case MessageView = "Message"
    case Profile = "ProfileEdit"
    case ShowCategory = "Category"
    case ContactUs = "Contactus"
    case RequestData = "RequestData"
    case ShareandEarn = "Share"
    case Privacypolicy = "Privacy"
    case OldProductDetailPage = "ProductDetails"
    case Filter = "Filter"
    case ShippingSummery = "Summery"
    case OrderRequest = "requestOrder"
    case Offres = "CouponOffers"
    case UserWallet = "Wallet"
    case Downloads = "Downloads"
    case CategorySearch = "CategorySearch"
    case ShopReview = "shopDetails"
    case UserNotification = "Notification"
    case Location = "Location"
    case Product = "ProductDetailPage"
    case NewShippingModule = "Shipping"
    case PickupModule = "Pickup"
    case OrderReview = "OrderReview"
    case FaQModule = "Faq"
    case WishList = "WishList"
    case HomeCollection = "HomeCollection"
    case papPalWithdraw = "Paypal"
    case GiftCards = "GiftCards"
    var instance : UIStoryboard {
        return UIStoryboard(name: self.rawValue, bundle: Bundle.main)
    }
}



