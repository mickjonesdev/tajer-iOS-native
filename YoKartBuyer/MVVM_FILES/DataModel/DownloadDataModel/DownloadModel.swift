//
//  DownloadModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/3/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

class DownloadModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let downloads : [Downloads]?
    let page : String?
    let pageCount : String?
    let recordCount : String?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case downloads = "downloads"
        case page = "page"
        case pageCount = "pageCount"
        case recordCount = "recordCount"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        downloads = try values.decodeIfPresent([Downloads].self, forKey: .downloads)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
    }

}

struct Downloads : Codable {
    let op_id : String?
    let op_invoice_number : String?
    let order_user_id : String?
    let op_product_type : String?
    let order_date_added : String?
    let op_qty : String?
    let op_status_id : String?
    let op_selprod_max_download_times : String?
    let op_selprod_id : String?
    let product_updated_on : String?
    let selprod_product_id : String?
    let op_selprod_download_validity_in_days : String?
    let opddl_link_id : String?
    let opddl_op_id : String?
    let opddl_downloadable_link : String?
    let opddl_downloaded_times : String?
    let afile_id : String?
    let afile_type : String?
    var afile_record_id : String?
    let afile_record_subid : String?
    let afile_lang_id : String?
    let afile_screen : String?
    let afile_physical_path : String?
    let afile_name : String?
    let afile_attribute_title : String?
    let afile_attribute_alt : String?
    let afile_aspect_ratio : String?
    let afile_display_order : String?
    let afile_downloaded_times : String?
    let afile_updated_at : String?
    let expiry_date : String?
    let downloadable : String?
    let downloadable_count : String?
    let product_image_url : String?
    let downloadUrl : String?
    let selprod_title: String?
    let files: [Downloads]?
    let links: [Downloads]?
    let op_order_id: String?

    enum CodingKeys: String, CodingKey {

        case op_id = "op_id"
        case op_invoice_number = "op_invoice_number"
        case order_user_id = "order_user_id"
        case op_product_type = "op_product_type"
        case order_date_added = "order_date_added"
        case op_qty = "op_qty"
        case op_status_id = "op_status_id"
        case op_selprod_max_download_times = "op_selprod_max_download_times"
        case op_selprod_id = "op_selprod_id"
        case product_updated_on = "product_updated_on"
        case selprod_product_id = "selprod_product_id"
        case op_selprod_download_validity_in_days = "op_selprod_download_validity_in_days"
        case opddl_link_id = "opddl_link_id"
        case opddl_op_id = "opddl_op_id"
        case opddl_downloadable_link = "opddl_downloadable_link"
        case opddl_downloaded_times = "opddl_downloaded_times"
        case afile_id = "afile_id"
        case afile_type = "afile_type"
        case afile_record_id = "afile_record_id"
        case afile_record_subid = "afile_record_subid"
        case afile_lang_id = "afile_lang_id"
        case afile_screen = "afile_screen"
        case afile_physical_path = "afile_physical_path"
        case afile_name = "afile_name"
        case afile_attribute_title = "afile_attribute_title"
        case afile_attribute_alt = "afile_attribute_alt"
        case afile_aspect_ratio = "afile_aspect_ratio"
        case afile_display_order = "afile_display_order"
        case afile_downloaded_times = "afile_downloaded_times"
        case afile_updated_at = "afile_updated_at"
        case expiry_date = "expiry_date"
        case downloadable = "downloadable"
        case downloadable_count = "downloadable_count"
        case product_image_url = "product_image_url"
        case downloadUrl = "downloadUrl"
        case selprod_title = "selprod_title"
        case files = "files"
        case links = "links"
        case op_order_id = "op_order_id"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        op_id = try values.decodeIfPresent(String.self, forKey: .op_id)
        op_invoice_number = try values.decodeIfPresent(String.self, forKey: .op_invoice_number)
        order_user_id = try values.decodeIfPresent(String.self, forKey: .order_user_id)
        op_product_type = try values.decodeIfPresent(String.self, forKey: .op_product_type)
        order_date_added = try values.decodeIfPresent(String.self, forKey: .order_date_added)
        op_qty = try values.decodeIfPresent(String.self, forKey: .op_qty)
        op_status_id = try values.decodeIfPresent(String.self, forKey: .op_status_id)
        op_selprod_max_download_times = try values.decodeIfPresent(String.self, forKey: .op_selprod_max_download_times)
        op_selprod_id = try values.decodeIfPresent(String.self, forKey: .op_selprod_id)
        product_updated_on = try values.decodeIfPresent(String.self, forKey: .product_updated_on)
        selprod_product_id = try values.decodeIfPresent(String.self, forKey: .selprod_product_id)
        op_selprod_download_validity_in_days = try values.decodeIfPresent(String.self, forKey: .op_selprod_download_validity_in_days)
        opddl_link_id = try values.decodeIfPresent(String.self, forKey: .opddl_link_id)
        opddl_op_id = try values.decodeIfPresent(String.self, forKey: .opddl_op_id)
        opddl_downloadable_link = try values.decodeIfPresent(String.self, forKey: .opddl_downloadable_link)
        opddl_downloaded_times = try values.decodeIfPresent(String.self, forKey: .opddl_downloaded_times)
        afile_id = try values.decodeIfPresent(String.self, forKey: .afile_id)
        afile_type = try values.decodeIfPresent(String.self, forKey: .afile_type)
        afile_record_id = try values.decodeIfPresent(String.self, forKey: .afile_record_id)
        afile_record_subid = try values.decodeIfPresent(String.self, forKey: .afile_record_subid)
        afile_lang_id = try values.decodeIfPresent(String.self, forKey: .afile_lang_id)
        afile_screen = try values.decodeIfPresent(String.self, forKey: .afile_screen)
        afile_physical_path = try values.decodeIfPresent(String.self, forKey: .afile_physical_path)
        afile_name = try values.decodeIfPresent(String.self, forKey: .afile_name)
        afile_attribute_title = try values.decodeIfPresent(String.self, forKey: .afile_attribute_title)
        afile_attribute_alt = try values.decodeIfPresent(String.self, forKey: .afile_attribute_alt)
        afile_aspect_ratio = try values.decodeIfPresent(String.self, forKey: .afile_aspect_ratio)
        afile_display_order = try values.decodeIfPresent(String.self, forKey: .afile_display_order)
        afile_downloaded_times = try values.decodeIfPresent(String.self, forKey: .afile_downloaded_times)
        afile_updated_at = try values.decodeIfPresent(String.self, forKey: .afile_updated_at)
        expiry_date = try values.decodeIfPresent(String.self, forKey: .expiry_date)
        downloadable = try values.decodeIfPresent(String.self, forKey: .downloadable)
        downloadable_count = try values.decodeIfPresent(String.self, forKey: .downloadable_count)
        product_image_url = try values.decodeIfPresent(String.self, forKey: .product_image_url)
        downloadUrl = try values.decodeIfPresent(String.self, forKey: .downloadUrl)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        op_order_id = try values.decodeIfPresent(String.self, forKey: .op_order_id)
        files = try values.decodeIfPresent([Downloads].self, forKey: .files)
        links = try values.decodeIfPresent([Downloads].self, forKey: .links)
    }

}
