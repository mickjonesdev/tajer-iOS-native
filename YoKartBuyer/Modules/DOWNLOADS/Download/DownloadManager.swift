//
//  DownloadManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/3/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


protocol DownloadManagerDelegate: AnyObject {
    func fetchDownloadProductsList(_manager:DownloadManager, didFetchDownloadItemSuccesfully message: String, downloadsList: [Downloads])
    func fetchDownloadProductList(_manager: DownloadManager, didGetError error: YKApiError)
}


class DownloadManager {
    
    //MARK:- Variables
    var page = 1
    var delegate: DownloadManagerDelegate?
    var downloadDetails: DownloadModel?
    var downloadList: [Downloads] = []
    
    
    //MARK:- INIT
    
    init(withDelegate delegate: DownloadManagerDelegate) {
        self.delegate = delegate
    }
    
    
    func fetchDowbnloadList(page: Int) {
        APIHelper.makeAPIRequest(forAPI: .fetchDownloadList(page: page), responseType: DownloadModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchDownloadProductList(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                guard let downloadModel = responseData else  { return }
                self.downloadDetails = downloadModel
                guard let downloads = downloadModel.downloads else {
                    self.delegate?.fetchDownloadProductsList(_manager: self, didFetchDownloadItemSuccesfully: responseMessage?.localizedDescription ?? "", downloadsList: [])
                    return
                }
                if self.page == 1 {
                    self.downloadList = []
                }
                if downloads.count > 0 {
                    self.downloadList.append(contentsOf: downloads)
                    self.page += 1
                }
                self.delegate?.fetchDownloadProductsList(_manager: self, didFetchDownloadItemSuccesfully: responseMessage?.localizedDescription ?? "", downloadsList: downloads)
            }
        }
    }
}


