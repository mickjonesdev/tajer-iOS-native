//
//  FaQManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/4/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//


import Foundation

protocol FaQManagerDelegate: AnyObject {
    func fetchFaQList(_manager: FaQManager, didFetchFaQCategoryListSucessfully message: String)
    func fetchFaQList(_manager: FaQManager, didFetchCategoryDetailsListSucessfully message: String)
    func fetchFaQList(_manager: FaQManager, didGetError error: YKApiError)
    
}


class FaQManager {
    
    //MARK:- Variable
    
    weak var delegate: FaQManagerDelegate?
    
    var faQCategoryList: FaqCategoryDataModel?
    var faQCategoryDetailsList: FaqCategoryDetailsModel?
    
    //MARK:- INIT
    init(withDelegate delegate: FaQManagerDelegate ) {
        self.delegate = delegate
    }
    
    
    //MARK:- Call Network Manager Class
    
    func fetchFaqCategoryList() {
        APIHelper.makeAPIRequest(forAPI: .fetchFaQCategoryList, responseType: FaqCategoryDataModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            case .error(let error):
                self.delegate?.fetchFaQList(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.faQCategoryList = response
                }
                self.delegate?.fetchFaQList(_manager: self, didFetchFaQCategoryListSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func fetchfaQCategoryDetails(faqCatId: String) {
        APIHelper.makeAPIRequest(forAPI: .faQCategoryDetails(catgeoryId: faqCatId), responseType: FaqCategoryDetailsModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchFaQList(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.faQCategoryDetailsList = response
                }
                self.delegate?.fetchFaQList(_manager: self, didFetchCategoryDetailsListSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    
    
    
}
