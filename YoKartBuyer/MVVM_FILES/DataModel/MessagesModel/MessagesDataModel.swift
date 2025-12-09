//
//  MessagesDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 8/30/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation


extension PostVM {
    
    //MARK:- Chat List
    func chatListparsing(responseDict : ResponseJSON){
        var requestData : MessagesDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(MessagesDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        chatListResponse = requestData
    }
    
    
    //MARK:- Messahe List to Shop
    func singleUserchatList(responseDict : ResponseJSON){
        var requestData : MessagesDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(MessagesDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        singleUserChatList = requestData
    }
    
    //MARK:- Return Order Messages  
    func returnOrderchatList(responseDict : ResponseJSON){
        var requestData : MessagesDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(MessagesDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        returnOrderChatList = requestData
    }
    
}

struct MessagesDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let messages : [Messages]?
    let messagesList : [MessagesList]?
    let pageCount : String?
    let recordCount : String?
    let page : String?
    let pageSize : String?
    let threads : [Messages]?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case messages = "messages"
        case messagesList = "messagesList"
        case pageCount = "pageCount"
        case recordCount = "recordCount"
        case page = "page"
        case pageSize = "pageSize"
        case threads = "threads"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        messages = try values.decodeIfPresent([Messages].self, forKey: .messages)
        messagesList = try values.decodeIfPresent([MessagesList].self, forKey: .messagesList)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageSize = try values.decodeIfPresent(String.self, forKey: .pageSize)
        threads = try values.decodeIfPresent([Messages].self, forKey: .threads)
    }
    
}

struct Messages : Codable {
    let message_from_user_id : String?
    let message_from_name : String?
    let message_from_email : String?
    let message_from_username : String?
    let message_to_user_id : String?
    let message_to_name : String?
    let message_to_email : String?
    let message_to_username : String?
    let thread_started_by_name : String?
    let thread_started_by_email : String?
    let thread_started_by_username : String?
    let thread_id : String?
    let thread_subject : String?
    let thread_started_by : String?
    let thread_start_date : String?
    let thread_type : String?
    let thread_record_id : String?
    let message_id : String?
    let message_text : String?
    let message_date : String?
    let message_is_unread : String?
    let message_to : String?
    let message_from_profile_url : String?
    let message_to_profile_url : String?
    let message_timestamp : String?
    let message_from_shop_name : String?
    let message_to_shop_name : String?
    
    enum CodingKeys: String, CodingKey {
        
        case message_from_user_id = "message_from_user_id"
        case message_from_name = "message_from_name"
        case message_from_email = "message_from_email"
        case message_from_username = "message_from_username"
        case message_to_user_id = "message_to_user_id"
        case message_to_name = "message_to_name"
        case message_to_email = "message_to_email"
        case message_to_username = "message_to_username"
        case thread_started_by_name = "thread_started_by_name"
        case thread_started_by_email = "thread_started_by_email"
        case thread_started_by_username = "thread_started_by_username"
        case thread_id = "thread_id"
        case thread_subject = "thread_subject"
        case thread_started_by = "thread_started_by"
        case thread_start_date = "thread_start_date"
        case thread_type = "thread_type"
        case thread_record_id = "thread_record_id"
        case message_id = "message_id"
        case message_text = "message_text"
        case message_date = "message_date"
        case message_is_unread = "message_is_unread"
        case message_to = "message_to"
        case message_from_profile_url = "message_from_profile_url"
        case message_to_profile_url = "message_to_profile_url"
        case message_timestamp = "message_timestamp"
        
        case message_to_shop_name = "message_to_shop_name"
        
        case message_from_shop_name = "message_from_shop_name"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        message_from_user_id = try values.decodeIfPresent(String.self, forKey: .message_from_user_id)
        message_from_name = try values.decodeIfPresent(String.self, forKey: .message_from_name)
        message_from_email = try values.decodeIfPresent(String.self, forKey: .message_from_email)
        message_from_username = try values.decodeIfPresent(String.self, forKey: .message_from_username)
        message_to_user_id = try values.decodeIfPresent(String.self, forKey: .message_to_user_id)
        message_to_name = try values.decodeIfPresent(String.self, forKey: .message_to_name)
        message_to_email = try values.decodeIfPresent(String.self, forKey: .message_to_email)
        message_to_username = try values.decodeIfPresent(String.self, forKey: .message_to_username)
        thread_started_by_name = try values.decodeIfPresent(String.self, forKey: .thread_started_by_name)
        thread_started_by_email = try values.decodeIfPresent(String.self, forKey: .thread_started_by_email)
        thread_started_by_username = try values.decodeIfPresent(String.self, forKey: .thread_started_by_username)
        thread_id = try values.decodeIfPresent(String.self, forKey: .thread_id)
        thread_subject = try values.decodeIfPresent(String.self, forKey: .thread_subject)
        thread_started_by = try values.decodeIfPresent(String.self, forKey: .thread_started_by)
        thread_start_date = try values.decodeIfPresent(String.self, forKey: .thread_start_date)
        thread_type = try values.decodeIfPresent(String.self, forKey: .thread_type)
        thread_record_id = try values.decodeIfPresent(String.self, forKey: .thread_record_id)
        message_id = try values.decodeIfPresent(String.self, forKey: .message_id)
        message_text = try values.decodeIfPresent(String.self, forKey: .message_text)
        message_date = try values.decodeIfPresent(String.self, forKey: .message_date)
        message_is_unread = try values.decodeIfPresent(String.self, forKey: .message_is_unread)
        message_to = try values.decodeIfPresent(String.self, forKey: .message_to)
        message_from_profile_url = try values.decodeIfPresent(String.self, forKey: .message_from_profile_url)
        message_to_profile_url = try values.decodeIfPresent(String.self, forKey: .message_to_profile_url)
        message_timestamp = try values.decodeIfPresent(String.self, forKey: .message_timestamp)
        
        message_from_shop_name = try values.decodeIfPresent(String.self, forKey: .message_from_shop_name)
        
        message_to_shop_name = try values.decodeIfPresent(String.self, forKey: .message_to_shop_name)
    }
    
}


struct MessagesList : Codable {
    let orrmsg_id : String?
    let orrmsg_from_user_id : String?
    let orrmsg_msg : String?
    let orrmsg_date : String?
    let msg_user_name : String?
    let orrequest_status : String?
    let orrmsg_from_admin_id : String?
    let admin_name : String?
    let shop_identifier : String?
    let op_selprod_user_id : String?
    
    enum CodingKeys: String, CodingKey {
        
        case orrmsg_id = "orrmsg_id"
        case orrmsg_from_user_id = "orrmsg_from_user_id"
        case orrmsg_msg = "orrmsg_msg"
        case orrmsg_date = "orrmsg_date"
        case msg_user_name = "msg_user_name"
        case orrequest_status = "orrequest_status"
        case orrmsg_from_admin_id = "orrmsg_from_admin_id"
        case admin_name = "admin_name"
        case shop_identifier = "shop_identifier"
        case op_selprod_user_id = "op_selprod_user_id"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        orrmsg_id = try values.decodeIfPresent(String.self, forKey: .orrmsg_id)
        orrmsg_from_user_id = try values.decodeIfPresent(String.self, forKey: .orrmsg_from_user_id)
        orrmsg_msg = try values.decodeIfPresent(String.self, forKey: .orrmsg_msg)
        orrmsg_date = try values.decodeIfPresent(String.self, forKey: .orrmsg_date)
        msg_user_name = try values.decodeIfPresent(String.self, forKey: .msg_user_name)
        orrequest_status = try values.decodeIfPresent(String.self, forKey: .orrequest_status)
        orrmsg_from_admin_id = try values.decodeIfPresent(String.self, forKey: .orrmsg_from_admin_id)
        admin_name = try values.decodeIfPresent(String.self, forKey: .admin_name)
        shop_identifier = try values.decodeIfPresent(String.self, forKey: .shop_identifier)
        op_selprod_user_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_user_id)
    }
    
}
