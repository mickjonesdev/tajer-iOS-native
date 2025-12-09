//
//  TimeSlotsModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation




class TimeSlotsModel: Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let slotDays : [String]?
    let activeDate : String?
    var timeSlots : [TimeSlots]?
    let selectedDate : String?
    let pickUpBy : String?
    let selectedSlot : String?

    enum CodingKeys: String, CodingKey {
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case slotDays = "slotDays"
        case activeDate = "activeDate"
        case timeSlots = "timeSlots"
        case selectedDate = "selectedDate"
        case pickUpBy = "pickUpBy"
        case selectedSlot = "selectedSlot"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        slotDays = try values.decodeIfPresent([String].self, forKey: .slotDays)
        activeDate = try values.decodeIfPresent(String.self, forKey: .activeDate)
        timeSlots = try values.decodeIfPresent([TimeSlots].self, forKey: .timeSlots)
        selectedDate = try values.decodeIfPresent(String.self, forKey: .selectedDate)
        pickUpBy = try values.decodeIfPresent(String.self, forKey: .pickUpBy)
        selectedSlot = try values.decodeIfPresent(String.self, forKey: .selectedSlot)
    }

}

struct TimeSlots : Codable {
    let tslot_id : String?
    let tslot_availability : String?
    let tslot_type : String?
    let tslot_record_id : String?
    let tslot_subrecord_id : String?
    let tslot_day : String?
    let tslot_from_time : String?
    let tslot_to_time : String?

    enum CodingKeys: String, CodingKey {

        case tslot_id = "tslot_id"
        case tslot_availability = "tslot_availability"
        case tslot_type = "tslot_type"
        case tslot_record_id = "tslot_record_id"
        case tslot_subrecord_id = "tslot_subrecord_id"
        case tslot_day = "tslot_day"
        case tslot_from_time = "tslot_from_time"
        case tslot_to_time = "tslot_to_time"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        tslot_id = try values.decodeIfPresent(String.self, forKey: .tslot_id)
        tslot_availability = try values.decodeIfPresent(String.self, forKey: .tslot_availability)
        tslot_type = try values.decodeIfPresent(String.self, forKey: .tslot_type)
        tslot_record_id = try values.decodeIfPresent(String.self, forKey: .tslot_record_id)
        tslot_subrecord_id = try values.decodeIfPresent(String.self, forKey: .tslot_subrecord_id)
        tslot_day = try values.decodeIfPresent(String.self, forKey: .tslot_day)
        tslot_from_time = try values.decodeIfPresent(String.self, forKey: .tslot_from_time)
        tslot_to_time = try values.decodeIfPresent(String.self, forKey: .tslot_to_time)
    }

}

