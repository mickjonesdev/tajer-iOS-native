//
//  RewardsDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/22/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation


//MARK:- Rewards Point Parsing
extension UserVM {
    //MARK:- Cancel Request List Parsing
    func rewardssOffersData(responseDict : ResponseJSON){
        var requestData : RewardsDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(RewardsDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        rewardsPointList = requestData
    }
}



struct RewardsDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let rewardPointsDetail : RewardPointsDetail?
    let rewardPointsStatement : [RewardPointsStatement]?
    let pageCount : String?
    let recordCount : String?
    let page : String?
    let pageSize : String?
    let convertReward : String?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case rewardPointsDetail = "rewardPointsDetail"
        case rewardPointsStatement = "rewardPointsStatement"
        case pageCount = "pageCount"
        case recordCount = "recordCount"
        case page = "page"
        case pageSize = "pageSize"
        case convertReward = "convertReward"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        rewardPointsDetail = try values.decodeIfPresent(RewardPointsDetail.self, forKey: .rewardPointsDetail)
        rewardPointsStatement = try values.decodeIfPresent([RewardPointsStatement].self, forKey: .rewardPointsStatement)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageSize = try values.decodeIfPresent(String.self, forKey: .pageSize)
        convertReward = try values.decodeIfPresent(String.self, forKey: .convertReward)
    }
    
}

struct RewardPointsDetail : Codable {
    let balance : String?
    let convertedValue : String?
    
    enum CodingKeys: String, CodingKey {
        
        case balance = "balance"
        case convertedValue = "convertedValue"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        balance = try values.decodeIfPresent(String.self, forKey: .balance)
        convertedValue = try values.decodeIfPresent(String.self, forKey: .convertedValue)
    }
    
}


struct RewardPointsStatement : Codable {
    let urp_id : String?
    let urp_user_id : String?
    let urp_referral_user_id : String?
    let urp_points : String?
    let urp_comments : String?
    let urp_used_order_id : String?
    let urp_date_added : String?
    let urp_date_expiry : String?
    let urp_used : String?
    let credential_username : String?
    
    enum CodingKeys: String, CodingKey {
        
        case urp_id = "urp_id"
        case urp_user_id = "urp_user_id"
        case urp_referral_user_id = "urp_referral_user_id"
        case urp_points = "urp_points"
        case urp_comments = "urp_comments"
        case urp_used_order_id = "urp_used_order_id"
        case urp_date_added = "urp_date_added"
        case urp_date_expiry = "urp_date_expiry"
        case urp_used = "urp_used"
        case credential_username = "credential_username"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        urp_id = try values.decodeIfPresent(String.self, forKey: .urp_id)
        urp_user_id = try values.decodeIfPresent(String.self, forKey: .urp_user_id)
        urp_referral_user_id = try values.decodeIfPresent(String.self, forKey: .urp_referral_user_id)
        urp_points = try values.decodeIfPresent(String.self, forKey: .urp_points)
        urp_comments = try values.decodeIfPresent(String.self, forKey: .urp_comments)
        urp_used_order_id = try values.decodeIfPresent(String.self, forKey: .urp_used_order_id)
        urp_date_added = try values.decodeIfPresent(String.self, forKey: .urp_date_added)
        urp_date_expiry = try values.decodeIfPresent(String.self, forKey: .urp_date_expiry)
        urp_used = try values.decodeIfPresent(String.self, forKey: .urp_used)
        credential_username = try values.decodeIfPresent(String.self, forKey: .credential_username)
    }
    
}
