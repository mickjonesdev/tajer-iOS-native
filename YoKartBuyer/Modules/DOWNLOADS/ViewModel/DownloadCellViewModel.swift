//
//  DownloadCellViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/3/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


class DownloadCellViewModel {
    
    var downloads: Downloads?
    var fileName: String?
    var invoiceNumber: String?
    var downloadableCount: String?
    var productImage: URL?
    var expireDate: String?
    var downloadUrl: String?
    var fileId: String?
    var op_id: String?
    var linkId: String?
    var orderId: String?
    var links: [DownloadCellViewModel]
    var files: [DownloadCellViewModel]
    var opLinkUrl: String?
    var isLinksAvailable: Bool = false
    var isFilesAvailable: Bool = false
    var downloadTimes: String?
    var downloadableFileCount : String?
    var fileDownloadTimes : String?
    
    init(model: Downloads) {
        self.downloads = model
        self.fileName = model.afile_name
        self.invoiceNumber = model.op_invoice_number
        if model.op_selprod_max_download_times != nil{
            self.downloadableCount = model.op_selprod_max_download_times
        }else{
            self.downloadableCount = model.downloadable_count
        }
        
//        self.filedownloadedtimes = model.afile_downloaded_times
//        self.linkdownloadedtimes = model.opddl_downloaded_times
        self.productImage = URL(string: model.product_image_url ?? "")
        self.expireDate = model.expiry_date
        self.downloadUrl = model.downloadUrl
        self.fileId = model.afile_id
        self.op_id = model.op_id
        self.linkId = model.opddl_link_id
        self.orderId = model.op_order_id
        self.opLinkUrl = model.opddl_downloadable_link
       
        self.downloadableFileCount = model.downloadable_count
        
        self.links = model.links?.map({ DownloadCellViewModel(model: $0) }) ?? []
        self.files = model.files?.map({ DownloadCellViewModel(model: $0) }) ?? []
        if self.links.count > 0 {
            self.isLinksAvailable = true
        }
        if self.files.count > 0 {
            self.isFilesAvailable = true
        }
        
        fileDownloadTimes = model.afile_downloaded_times ?? "0"
        let linkCount = model.opddl_downloaded_times ?? "0"
        let count = (fileDownloadTimes?.toInt ?? 0) + (linkCount.toInt ?? 0)
        self.downloadTimes = count.toString
    }

}
