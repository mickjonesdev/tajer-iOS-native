//
//  ShippingStatusModel.swift
//  YoKartBuyer
//
//  Created by Mac on 12/15/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


struct ShippingStatusModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let meta : Meta?
    let data : TrackingData?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case meta = "meta"
        case data = "data"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        meta = try values.decodeIfPresent(Meta.self, forKey: .meta)
        data = try values.decodeIfPresent(TrackingData.self, forKey: .data)
    }

}

struct Meta : Codable {
    let code : String?

    enum CodingKeys: String, CodingKey {

        case code = "code"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        code = try values.decodeIfPresent(String.self, forKey: .code)
    }

}


struct TrackingData: Codable {
    
    let tracking : Tracking?
    
    enum CodingKeys: String, CodingKey {
        
        case tracking = "tracking"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        tracking = try values.decodeIfPresent(Tracking.self, forKey: .tracking)
    }
    
}


struct Tracking : Codable {
    let id : String?
    let created_at : String?
    let updated_at : String?
    let last_updated_at : String?
    let tracking_number : String?
    let slug : String?
    let active : String?
    let android : [String]?
    let custom_fields : String?
    let customer_name : String?
    let delivery_time : String?
    let destination_country_iso3 : String?
    let courier_destination_country_iso3 : String?
    let emails : [String]?
    let expected_delivery : String?
    let ios : [String]?
    let note : String?
    let order_id : String?
    let order_id_path : String?
    let origin_country_iso3 : String?
    let shipment_package_count : String?
    let shipment_pickup_date : String?
    let shipment_delivery_date : String?
    let shipment_type : String?
    let shipment_weight : String?
    let shipment_weight_unit : String?
    let signed_by : String?
    let smses : [String]?
    let source : String?
    let tag : String?
    let subtag : String?
    let subtag_message : String?
    let title : String?
    let tracked_count : String?
    let last_mile_tracking_supported : String?
    let language : String?
    let unique_token : String?
    let checkpoints : [Checkpoints]?
    let subscribed_smses : [String]?
    let subscribed_emails : [String]?
    let return_to_sender : String?
    let order_promised_delivery_date : String?
    let delivery_type : String?
    let pickup_location : String?
    let pickup_note : String?
    let courier_tracking_link : String?
    let first_attempted_at : String?
    let courier_redirect_link : String?
    let tracking_account_number : String?
    let tracking_origin_country : String?
    let tracking_destination_country : String?
  //  let tracking_tracking_key : String?
    let tracking_postal_code : String?
    let tracking_ship_date : String?
    let tracking_state : String?

    enum CodingKeys: String, CodingKey {

        case id = "id"
        case created_at = "created_at"
        case updated_at = "updated_at"
        case last_updated_at = "last_updated_at"
        case tracking_number = "tracking_number"
        case slug = "slug"
        case active = "active"
        case android = "android"
        case custom_fields = "custom_fields"
        case customer_name = "customer_name"
        case delivery_time = "delivery_time"
        case destination_country_iso3 = "destination_country_iso3"
        case courier_destination_country_iso3 = "courier_destination_country_iso3"
        case emails = "emails"
        case expected_delivery = "expected_delivery"
        case ios = "ios"
        case note = "note"
        case order_id = "order_id"
        case order_id_path = "order_id_path"
        case origin_country_iso3 = "origin_country_iso3"
        case shipment_package_count = "shipment_package_count"
        case shipment_pickup_date = "shipment_pickup_date"
        case shipment_delivery_date = "shipment_delivery_date"
        case shipment_type = "shipment_type"
        case shipment_weight = "shipment_weight"
        case shipment_weight_unit = "shipment_weight_unit"
        case signed_by = "signed_by"
        case smses = "smses"
        case source = "source"
        case tag = "tag"
        case subtag = "subtag"
        case subtag_message = "subtag_message"
        case title = "title"
        case tracked_count = "tracked_count"
        case last_mile_tracking_supported = "last_mile_tracking_supported"
        case language = "language"
        case unique_token = "unique_token"
        case checkpoints = "checkpoints"
        case subscribed_smses = "subscribed_smses"
        case subscribed_emails = "subscribed_emails"
        case return_to_sender = "return_to_sender"
        case order_promised_delivery_date = "order_promised_delivery_date"
        case delivery_type = "delivery_type"
        case pickup_location = "pickup_location"
        case pickup_note = "pickup_note"
        case courier_tracking_link = "courier_tracking_link"
        case first_attempted_at = "first_attempted_at"
        case courier_redirect_link = "courier_redirect_link"
        case tracking_account_number = "tracking_account_number"
        case tracking_origin_country = "tracking_origin_country"
        case tracking_destination_country = "tracking_destination_country"
        //case tracking_key = "tracking_key"
        case tracking_postal_code = "tracking_postal_code"
        case tracking_ship_date = "tracking_ship_date"
        case tracking_state = "tracking_state"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        id = try values.decodeIfPresent(String.self, forKey: .id)
        created_at = try values.decodeIfPresent(String.self, forKey: .created_at)
        updated_at = try values.decodeIfPresent(String.self, forKey: .updated_at)
        last_updated_at = try values.decodeIfPresent(String.self, forKey: .last_updated_at)
        tracking_number = try values.decodeIfPresent(String.self, forKey: .tracking_number)
        slug = try values.decodeIfPresent(String.self, forKey: .slug)
        active = try values.decodeIfPresent(String.self, forKey: .active)
        android = try values.decodeIfPresent([String].self, forKey: .android)
        custom_fields = try values.decodeIfPresent(String.self, forKey: .custom_fields)
        customer_name = try values.decodeIfPresent(String.self, forKey: .customer_name)
        delivery_time = try values.decodeIfPresent(String.self, forKey: .delivery_time)
        destination_country_iso3 = try values.decodeIfPresent(String.self, forKey: .destination_country_iso3)
        courier_destination_country_iso3 = try values.decodeIfPresent(String.self, forKey: .courier_destination_country_iso3)
        emails = try values.decodeIfPresent([String].self, forKey: .emails)
        expected_delivery = try values.decodeIfPresent(String.self, forKey: .expected_delivery)
        ios = try values.decodeIfPresent([String].self, forKey: .ios)
        note = try values.decodeIfPresent(String.self, forKey: .note)
        order_id = try values.decodeIfPresent(String.self, forKey: .order_id)
        order_id_path = try values.decodeIfPresent(String.self, forKey: .order_id_path)
        origin_country_iso3 = try values.decodeIfPresent(String.self, forKey: .origin_country_iso3)
        shipment_package_count = try values.decodeIfPresent(String.self, forKey: .shipment_package_count)
        shipment_pickup_date = try values.decodeIfPresent(String.self, forKey: .shipment_pickup_date)
        shipment_delivery_date = try values.decodeIfPresent(String.self, forKey: .shipment_delivery_date)
        shipment_type = try values.decodeIfPresent(String.self, forKey: .shipment_type)
        shipment_weight = try values.decodeIfPresent(String.self, forKey: .shipment_weight)
        shipment_weight_unit = try values.decodeIfPresent(String.self, forKey: .shipment_weight_unit)
        signed_by = try values.decodeIfPresent(String.self, forKey: .signed_by)
        smses = try values.decodeIfPresent([String].self, forKey: .smses)
        source = try values.decodeIfPresent(String.self, forKey: .source)
        tag = try values.decodeIfPresent(String.self, forKey: .tag)
        subtag = try values.decodeIfPresent(String.self, forKey: .subtag)
        subtag_message = try values.decodeIfPresent(String.self, forKey: .subtag_message)
        title = try values.decodeIfPresent(String.self, forKey: .title)
        tracked_count = try values.decodeIfPresent(String.self, forKey: .tracked_count)
        last_mile_tracking_supported = try values.decodeIfPresent(String.self, forKey: .last_mile_tracking_supported)
        language = try values.decodeIfPresent(String.self, forKey: .language)
        unique_token = try values.decodeIfPresent(String.self, forKey: .unique_token)
        checkpoints = try values.decodeIfPresent([Checkpoints].self, forKey: .checkpoints)
        subscribed_smses = try values.decodeIfPresent([String].self, forKey: .subscribed_smses)
        subscribed_emails = try values.decodeIfPresent([String].self, forKey: .subscribed_emails)
        return_to_sender = try values.decodeIfPresent(String.self, forKey: .return_to_sender)
        order_promised_delivery_date = try values.decodeIfPresent(String.self, forKey: .order_promised_delivery_date)
        delivery_type = try values.decodeIfPresent(String.self, forKey: .delivery_type)
        pickup_location = try values.decodeIfPresent(String.self, forKey: .pickup_location)
        pickup_note = try values.decodeIfPresent(String.self, forKey: .pickup_note)
        courier_tracking_link = try values.decodeIfPresent(String.self, forKey: .courier_tracking_link)
        first_attempted_at = try values.decodeIfPresent(String.self, forKey: .first_attempted_at)
        courier_redirect_link = try values.decodeIfPresent(String.self, forKey: .courier_redirect_link)
        tracking_account_number = try values.decodeIfPresent(String.self, forKey: .tracking_account_number)
        tracking_origin_country = try values.decodeIfPresent(String.self, forKey: .tracking_origin_country)
        tracking_destination_country = try values.decodeIfPresent(String.self, forKey: .tracking_destination_country)
       // tracking_key = try values.decodeIfPresent(String.self, forKey: .tracking_key)
        tracking_postal_code = try values.decodeIfPresent(String.self, forKey: .tracking_postal_code)
        tracking_ship_date = try values.decodeIfPresent(String.self, forKey: .tracking_ship_date)
        tracking_state = try values.decodeIfPresent(String.self, forKey: .tracking_state)
    }

}

struct Checkpoints : Codable {
    let slug : String?
    let city : String?
    let created_at : String?
    let location : String?
    let country_name : String?
    let message : String?
    let country_iso3 : String?
    let tag : String?
    let subtag : String?
    let subtag_message : String?
    let checkpoint_time : String?
    let coordinates : [String]?
    let state : String?
    let zip : String?
    let raw_tag : String?

    enum CodingKeys: String, CodingKey {

        case slug = "slug"
        case city = "city"
        case created_at = "created_at"
        case location = "location"
        case country_name = "country_name"
        case message = "message"
        case country_iso3 = "country_iso3"
        case tag = "tag"
        case subtag = "subtag"
        case subtag_message = "subtag_message"
        case checkpoint_time = "checkpoint_time"
        case coordinates = "coordinates"
        case state = "state"
        case zip = "zip"
        case raw_tag = "raw_tag"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        slug = try values.decodeIfPresent(String.self, forKey: .slug)
        city = try values.decodeIfPresent(String.self, forKey: .city)
        created_at = try values.decodeIfPresent(String.self, forKey: .created_at)
        location = try values.decodeIfPresent(String.self, forKey: .location)
        country_name = try values.decodeIfPresent(String.self, forKey: .country_name)
        message = try values.decodeIfPresent(String.self, forKey: .message)
        country_iso3 = try values.decodeIfPresent(String.self, forKey: .country_iso3)
        tag = try values.decodeIfPresent(String.self, forKey: .tag)
        subtag = try values.decodeIfPresent(String.self, forKey: .subtag)
        subtag_message = try values.decodeIfPresent(String.self, forKey: .subtag_message)
        checkpoint_time = try values.decodeIfPresent(String.self, forKey: .checkpoint_time)
        coordinates = try values.decodeIfPresent([String].self, forKey: .coordinates)
        state = try values.decodeIfPresent(String.self, forKey: .state)
        zip = try values.decodeIfPresent(String.self, forKey: .zip)
        raw_tag = try values.decodeIfPresent(String.self, forKey: .raw_tag)
    }

}
