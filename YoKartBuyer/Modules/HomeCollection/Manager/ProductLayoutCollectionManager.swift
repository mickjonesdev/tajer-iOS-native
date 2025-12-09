//
//  ProductLayoutCollectionManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/21/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


protocol ProductLayoutCollectionManagerDelegate: AnyObject {
    func fetchProductCollction(_manager: ProductLayoutCollectionManager, didfetchProductCollectionSucessfully message: String)
    func fetchProductListError(_manager: ProductLayoutCollectionManager, didGetError error: YKApiError)
    func fetchSponsoredProduct(_manager: ProductLayoutCollectionManager, didFetchSponsoredproductSucessfully message: String)
}



class ProductLayoutCollectionManager {
    
    //MARK:- Variable
    
    var collectionDetailsVm: FeatureCategoryModel?
    var sponsorCollectionListVm: FeatureCategoryModel?
    
    weak var delegate: ProductLayoutCollectionManagerDelegate?
    
    //MARK:- INIT
    
    init(withDelegate delegate: ProductLayoutCollectionManagerDelegate?) {
        self.delegate = delegate
    }
    
    //Call Manager Class
    
    func fetchCollectionProductList(collectionId: String) {
        APIHelper.makeAPIRequest(forAPI: .fetchCollectionList(collectionId: collectionId), responseType: FeatureCategoryModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchProductListError(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.collectionDetailsVm = response
                }
                self.delegate?.fetchProductCollction(_manager: self, didfetchProductCollectionSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func fetchSponsProductListing() {
        APIHelper.makeAPIRequest(forAPI: .fetchAllSponsoredProducts, responseType: FeatureCategoryModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchProductListError(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.sponsorCollectionListVm = response
                }
                self.delegate?.fetchSponsoredProduct(_manager: self, didFetchSponsoredproductSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
        
    }
    
    
    
    
    
    
}
 
