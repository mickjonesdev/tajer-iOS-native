//
//  NotificationDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 9/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension PostVM {
    
    //MARK:- Notifuication  List
    func userNotificationList(responseDict : ResponseJSON){
        var requestData : NotificationDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(NotificationDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        userNotifications = requestData
    }
    
    //MARK:- Custom Notification List
    func customNotificationList(responseDict : ResponseJSON){
        var requestData : CustomNotificationDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(CustomNotificationDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        customNoticationList = requestData
    }
    
}



struct NotificationDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let notifications : [Notifications]?
    let total_pages : String?
    let total_records : String?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case notifications = "notifications"
        case total_pages = "total_pages"
        case total_records = "total_records"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        notifications = try values.decodeIfPresent([Notifications].self, forKey: .notifications)
        total_pages = try values.decodeIfPresent(String.self, forKey: .total_pages)
        total_records = try values.decodeIfPresent(String.self, forKey: .total_records)
    }
    
}

struct Notifications : Codable {
    let unotification_body : String?
    let unotification_date : String?
    let unotification_user_id : String?
    let unotification_data : Unotification_data?
    let unotification_is_read : String?
    let unotification_id : String?
    let unotification_type : String?
    
    enum CodingKeys: String, CodingKey {
        
        case unotification_body = "unotification_body"
        case unotification_date = "unotification_date"
        case unotification_user_id = "unotification_user_id"
        case unotification_data = "unotification_data"
        case unotification_is_read = "unotification_is_read"
        case unotification_id = "unotification_id"
        case unotification_type = "unotification_type"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        unotification_body = try values.decodeIfPresent(String.self, forKey: .unotification_body)
        unotification_date = try values.decodeIfPresent(String.self, forKey: .unotification_date)
        unotification_user_id = try values.decodeIfPresent(String.self, forKey: .unotification_user_id)
        unotification_data = try values.decodeIfPresent(Unotification_data.self, forKey: .unotification_data)
        unotification_is_read = try values.decodeIfPresent(String.self, forKey: .unotification_is_read)
        unotification_id = try values.decodeIfPresent(String.self, forKey: .unotification_id)
        unotification_type = try values.decodeIfPresent(String.self, forKey: .unotification_type)
    }
    
}


struct Unotification_data : Codable {
    let username : String?
    let orderId : String?
    let invoiceNumber : String?
    let orderProductId : String?
    let messageId: String?
   
    let threadId: String?
    
    enum CodingKeys: String, CodingKey {
        case username = "username"
        case orderId = "orderId"
        case invoiceNumber = "invoiceNumber"
        case orderProductId = "orderProductId"
        
        case messageId = "messageId"
       
        case threadId = "threadId"
        
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        username = try values.decodeIfPresent(String.self, forKey: .username)
        orderId = try values.decodeIfPresent(String.self, forKey: .orderId)
        invoiceNumber = try values.decodeIfPresent(String.self, forKey: .invoiceNumber)
        orderProductId = try values.decodeIfPresent(String.self, forKey: .orderProductId)
        messageId = try values.decodeIfPresent(String.self, forKey: .messageId)
        threadId = try values.decodeIfPresent(String.self, forKey: .threadId)
    }
}



//MARK:- Push Notification Data Model

struct CustomNotificationDataModel : Codable {
    let total_records : String?
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let total_pages : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let pnotifications : [Pnotifications]?

    enum CodingKeys: String, CodingKey {

        case total_records = "total_records"
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case total_pages = "total_pages"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case pnotifications = "pnotifications"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        total_records = try values.decodeIfPresent(String.self, forKey: .total_records)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        total_pages = try values.decodeIfPresent(String.self, forKey: .total_pages)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        pnotifications = try values.decodeIfPresent([Pnotifications].self, forKey: .pnotifications)
    }

}

struct Pnotifications : Codable {
    let image : String?
    let pnotification_url : String?
    let pnotification_id : String?
    let urlDetail : UrlDetail?
    let pntu_user_id : String?
    let pnotification_description : String?
    let pnotification_title : String?

    enum CodingKeys: String, CodingKey {

        case image = "image"
        case pnotification_url = "pnotification_url"
        case pnotification_id = "pnotification_id"
        case urlDetail = "urlDetail"
        case pntu_user_id = "pntu_user_id"
        case pnotification_description = "pnotification_description"
        case pnotification_title = "pnotification_title"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        image = try values.decodeIfPresent(String.self, forKey: .image)
        pnotification_url = try values.decodeIfPresent(String.self, forKey: .pnotification_url)
        pnotification_id = try values.decodeIfPresent(String.self, forKey: .pnotification_id)
        urlDetail = try values.decodeIfPresent(UrlDetail.self, forKey: .urlDetail)
        pntu_user_id = try values.decodeIfPresent(String.self, forKey: .pntu_user_id)
        pnotification_description = try values.decodeIfPresent(String.self, forKey: .pnotification_description)
        pnotification_title = try values.decodeIfPresent(String.self, forKey: .pnotification_title)
    }

}


struct UrlDetail : Codable {
    let urlType : String?
    let extra : Extra?
    let url : String?
    let recordId : String?
    let collectionType : String?

    enum CodingKeys: String, CodingKey {

        case urlType = "urlType"
        case extra = "extra"
        case url = "url"
        case recordId = "recordId"
        case collectionType = "collectionType"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        urlType = try values.decodeIfPresent(String.self, forKey: .urlType)
        extra = try values.decodeIfPresent(Extra.self, forKey: .extra)
        url = try values.decodeIfPresent(String.self, forKey: .url)
        recordId = try values.decodeIfPresent(String.self, forKey: .recordId)
        collectionType = try values.decodeIfPresent(String.self, forKey: .collectionType)
    }

}


struct Extra : Codable {
    let collectionType : String?

    enum CodingKeys: String, CodingKey {
        case collectionType = "collectionType"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        collectionType = try values.decodeIfPresent(String.self, forKey: .collectionType)
    }

}
