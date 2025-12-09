//
//  TranscationsModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/24/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension UserVM {
    //MARK:- Transactions Request List Parsing
    func walletTransactionsData(responseDict : ResponseJSON){
        var requestData : WalletTransactionsModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(WalletTransactionsModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        transactionList = requestData
    }
}


struct WalletTransactionsModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let creditsListing : [CreditsListing]?
    let page : String?
    let pageCount : String?
    let recordCount : String?
    let userWalletBalance : String?
    let userTotalWalletBalance : String?
    let promotionWalletToBeCharged : String?
    let withdrawlRequestAmount : String?
    let displayUserWalletBalance: String?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case creditsListing = "creditsListing"
        case page = "page"
        case pageCount = "pageCount"
        case recordCount = "recordCount"
        case userWalletBalance = "userWalletBalance"
        case userTotalWalletBalance = "userTotalWalletBalance"
        case promotionWalletToBeCharged = "promotionWalletToBeCharged"
        case withdrawlRequestAmount = "withdrawlRequestAmount"
        case displayUserWalletBalance = "displayUserWalletBalance"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        creditsListing = try values.decodeIfPresent([CreditsListing].self, forKey: .creditsListing)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        userWalletBalance = try values.decodeIfPresent(String.self, forKey: .userWalletBalance)
        userTotalWalletBalance = try values.decodeIfPresent(String.self, forKey: .userTotalWalletBalance)
        promotionWalletToBeCharged = try values.decodeIfPresent(String.self, forKey: .promotionWalletToBeCharged)
        withdrawlRequestAmount = try values.decodeIfPresent(String.self, forKey: .withdrawlRequestAmount)
        displayUserWalletBalance = try values.decodeIfPresent(String.self, forKey: .displayUserWalletBalance)
    }
    
}

struct CreditsListing : Codable {
    let utxn_id : String?
    let utxn_user_id : String?
    let utxn_date : String?
    let utxn_credit : String?
    let utxn_debit : String?
    let utxn_comments : String?
    let utxn_status : String?
    let utxn_order_id : String?
    let utxn_op_id : String?
    let utxn_withdrawal_id : String?
    let utxn_type : String?
    let balance : String?
    let utxn_statusLabel : String?
    let txnPaymentType : String?
    
    enum CodingKeys: String, CodingKey {
        
        case utxn_id = "utxn_id"
        case utxn_user_id = "utxn_user_id"
        case utxn_date = "utxn_date"
        case utxn_credit = "utxn_credit"
        case utxn_debit = "utxn_debit"
        case utxn_comments = "utxn_comments"
        case utxn_status = "utxn_status"
        case utxn_order_id = "utxn_order_id"
        case utxn_op_id = "utxn_op_id"
        case utxn_withdrawal_id = "utxn_withdrawal_id"
        case utxn_type = "utxn_type"
        case balance = "balance"
        case utxn_statusLabel = "utxn_statusLabel"
        case txnPaymentType = "txnPaymentType"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        utxn_id = try values.decodeIfPresent(String.self, forKey: .utxn_id)
        utxn_user_id = try values.decodeIfPresent(String.self, forKey: .utxn_user_id)
        utxn_date = try values.decodeIfPresent(String.self, forKey: .utxn_date)
        utxn_credit = try values.decodeIfPresent(String.self, forKey: .utxn_credit)
        utxn_debit = try values.decodeIfPresent(String.self, forKey: .utxn_debit)
        utxn_comments = try values.decodeIfPresent(String.self, forKey: .utxn_comments)
        utxn_status = try values.decodeIfPresent(String.self, forKey: .utxn_status)
        utxn_order_id = try values.decodeIfPresent(String.self, forKey: .utxn_order_id)
        utxn_op_id = try values.decodeIfPresent(String.self, forKey: .utxn_op_id)
        utxn_withdrawal_id = try values.decodeIfPresent(String.self, forKey: .utxn_withdrawal_id)
        utxn_type = try values.decodeIfPresent(String.self, forKey: .utxn_type)
        balance = try values.decodeIfPresent(String.self, forKey: .balance)
        utxn_statusLabel = try values.decodeIfPresent(String.self, forKey: .utxn_statusLabel)
        txnPaymentType = try values.decodeIfPresent(String.self, forKey: .txnPaymentType)
    }
    
}

