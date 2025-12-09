//
//  DownloadViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/3/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol DownloadViewModelDelegate: AnyObject {
    func fetchDownloadProductsList(_viewModel:DownloadViewModel, didFetchDownloadItemSuccesfully message: String, indexPaths: [IndexPath])
    func fetchDownloadProductList(_viewModel: DownloadViewModel, didGetError error: YKApiError)
    func refershDownloadList()
}


class DownloadViewModel {
    
    //MARK:- Variables
    
    var delegate: DownloadViewModelDelegate?
    
    var digitalsProductsDownloadsCellVm: [DownloadCellViewModel] = []
    var downloadDetails: DownloadModel?
    lazy var controller: DownloadManager = {
        return DownloadManager(withDelegate: self)
    }()
    
    //MARK:- INIT
    
    init(withDelegate delegate: DownloadViewModelDelegate) {
        self.delegate = delegate
    }
    
    //MARK:- Call Manager Class
    
    
    private func createIndexPaths() {
        self.downloadDetails = controller.downloadDetails
        if self.digitalsProductsDownloadsCellVm.count < controller.downloadList.count {
            digitalsProductsDownloadsCellVm = controller.downloadList.map({DownloadCellViewModel(model: $0)})
            self.delegate?.refershDownloadList()
        } else {
            let newProducts = controller.downloadList[digitalsProductsDownloadsCellVm.count...]
            let newProductsCellVMs = newProducts.map({DownloadCellViewModel(model: $0)})
            let newIndexPaths = newProductsCellVMs.enumerated().map {
                IndexPath(item: self.digitalsProductsDownloadsCellVm.count + $0.offset, section: 0)
            }
            self.digitalsProductsDownloadsCellVm.append(contentsOf: newProductsCellVMs)
            self.delegate?.fetchDownloadProductsList(_viewModel: self, didFetchDownloadItemSuccesfully: "", indexPaths: newIndexPaths)
        }
    }
    
    func fetchDownloadList(page: Int,isApiHitFirstTime: Bool) {
        if isApiHitFirstTime {
            Utils.showLoading()
        }
        controller.fetchDowbnloadList(page: page)
    }
}


//MARK:- Manager Delegate Methods

extension DownloadViewModel: DownloadManagerDelegate {
    func fetchDownloadProductsList(_manager: DownloadManager, didFetchDownloadItemSuccesfully message: String, downloadsList: [Downloads]) {
        createIndexPaths()
    }
    
    
    func fetchDownloadProductList(_manager: DownloadManager, didGetError error: YKApiError) {
        self.delegate?.fetchDownloadProductList(_viewModel: self, didGetError: error)
    }
    
    
}
