//
//  ExchangeRetuenMassgeModel.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 25/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import Foundation
extension PostVM {
    
    func exchangeOrderchatList(responseDict : ResponseJSON){
        var requestData : ExchangeOrderMessagesData?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(ExchangeOrderMessagesData.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        exchangeOrderChatList = requestData 
    }
}
// MARK: - ExchangeOrderMessagesData
struct ExchangeOrderMessagesData: Codable {
    let pageCount:  String?
    let totalUnreadNotificationCount: String
    let totalFavouriteItems:  String?
    let currencySymbol:  String?
    let exchangeMessagesList: [ExchangeMessage]
    let totalRecords:  String?
    let page:  String?
    let cartItemsCount:  String?
    let totalUnreadMessageCount:  String?
}


// MARK: - ExchangeMessage
struct ExchangeMessage: Codable {
    let oermsgID: String?
    let oermsgDate: String?
    let oerequestStatus: String?
    let adminName: String?
    let shopID:  String?
    let msgUserName:  String?
    let oermsgFromUserID:  String?
    let shopName:  String?
    let oermsgMsg:  String?
    let opRoundingOff:  String?
    let oermsgFromAdminID:  String?
    let opSelprodUserID:  String?

    enum CodingKeys: String, CodingKey {
        case oermsgID = "oermsg_id"
        case oermsgDate = "oermsg_date"
        case oerequestStatus = "oerequest_status"
        case adminName = "admin_name"
        case shopID = "shop_id"
        case msgUserName = "msg_user_name"
        case oermsgFromUserID = "oermsg_from_user_id"
        case shopName = "shop_name"
        case oermsgMsg = "oermsg_msg"
        case opRoundingOff = "op_rounding_off"
        case oermsgFromAdminID = "oermsg_from_admin_id"
        case opSelprodUserID = "op_selprod_user_id"
    }
}
