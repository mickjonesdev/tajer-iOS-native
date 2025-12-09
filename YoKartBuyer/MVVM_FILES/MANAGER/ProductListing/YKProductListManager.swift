//
//  YKProductListManager.swift
//  YoKartBuyer
//
//  Created by Mac on 9/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol ProductListingManagerDelgate: AnyObject {
    
    func productListing(_manager: YKProductListingManager, didGetError error: YKApiError)
    func productListing(_manager: YKProductListingManager, didGetSuccessProductListing product: [WishListProductsModel])
}

class YKProductListingManager {
    
    //MARK:- Variables
    
    var products: [WishListProductsModel] = []
    var productListingBaseModel: WishListModel?
    private weak var delegate: ProductListingManagerDelgate?
    
    
    lazy var productFilter: ProductListingFilterModel = { [unowned self] in
        let filterModel = ProductListingFilterModel()
        return filterModel
    }()
    
    var apiInProgress: Bool = false
    
    //MARK:- INIT
    
    init(withDelgate delegate : ProductListingManagerDelgate) {
        self.delegate = delegate
    }
    
    
    //MARK:- ProductListing API
    
    func fetchProductListing() {
        guard !apiInProgress else { return }
        apiInProgress = true
        APIHelper.makeAPIRequest(forAPI: .getFilterProducts(withFilter: productFilter), responseType: WishListModel.self) { [weak self] (result) in
            guard let `self` = self else { return }
            self.apiInProgress = false
            switch result {
                
            case .error(let error):
                self.delegate?.productListing(_manager: self, didGetError: error)
            case .success(let responseData, _):
                if let productsModel = responseData {
                    self.productListingBaseModel = productsModel
                    if let products = productsModel.products {
                        if self.productFilter.page == 1 {
                            self.products = []
                        }
                        if products.count > 0 {
                            self.productFilter.page += 1
                        }
                        self.products.append(contentsOf: products)
                        self.delegate?.productListing(_manager: self, didGetSuccessProductListing: products)
                        return
                    }
                }
                self.delegate?.productListing(_manager: self, didGetSuccessProductListing: [])
            }
        }
    }
}
