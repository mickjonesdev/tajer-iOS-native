//
//  HomeDetailManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//



import Foundation

protocol HomeDetailManagerDelegate: AnyObject {
    func fetchHomePageDetails(_manager: HomeDetailManager, didFetchHomePageDetailsSucessfully message: String)
    func fetchHomePageDetails(_manager: HomeDetailManager, didGetError error: YKApiError)
}
class HomeDetailManager {
    //MARK:- Variables
    weak var delegate: HomeDetailManagerDelegate?
    var homePageDetails: HomePageDetailModel?
    var collections = [HomePageCollections]()
    var page = 1
    //MARK:- INIT
    
    init(withDelegate delegate: HomeDetailManagerDelegate?) {
        self.delegate = delegate
    }
    
    func fetchHomePageDetails() {
        APIHelper.makeAPIRequest(forAPI: .fetchHomePageDetails(page: page), responseType: HomePageDetailModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchHomePageDetails(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.homePageDetails = nil
                    self.homePageDetails = response
                    
                    guard let products = self.homePageDetails?.collections else {
                        self.delegate?.fetchHomePageDetails(_manager: self, didFetchHomePageDetailsSucessfully: responseMessage?.localizedDescription ?? "")
                        return
                    }
                    if self.page == 1 {
                        self.collections = []
                    }
                    if products.count > 0 {
                        self.page += 1
                        self.collections.append(contentsOf: products)
                    }
                }
                self.delegate?.fetchHomePageDetails(_manager: self, didFetchHomePageDetailsSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
}
