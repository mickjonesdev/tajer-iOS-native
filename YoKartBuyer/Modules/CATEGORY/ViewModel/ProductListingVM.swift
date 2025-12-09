//
//  ProductListingVM.swift
//  YoKartBuyer
//
//  Created by Mac on 9/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


enum SortingType: String {
    case popularity_desc
    case rating_desc
    case price_asc
    case price_desc
    case none
    
    var value: String {
        switch self {
            
        case .popularity_desc:
            return "popularity_desc"
        case .rating_desc:
            return "rating_desc"
        case .price_asc:
            return "price_asc"
        case .price_desc:
            return "price_desc"
        case .none:
            return ""
        }
    }
    
    
}


protocol ProductListingViewModelDelegate: AnyObject {
    
    func productListing(_viewModel: ProductListingVM, didFetchProductsSuceesfuly message: String?, indexPaths: [IndexPath])
    func productListing(_viewModel: ProductListingVM, didGetErrorWithMessage error: YKApiError)
    func productListingDidRefreshed()
}


class ProductListingVM {
    
    //MARK:- Variables
    lazy var controller: YKProductListingManager = {
        return YKProductListingManager(withDelgate: self)
    }()
    
    private weak var delegate: ProductListingViewModelDelegate?
    
    //var products: [WishListProductsModel] = []
    
    init(withDelegate: ProductListingViewModelDelegate) {
        delegate = withDelegate
    }
    
    var productListingCellVMs: [ProductCellViewModel] = []
    var canRequestNextPage: Bool {
        return controller.apiInProgress == false
    }
    
    
    //MARK:- Private Functions
    
    private func createCellVMS() {
        
    }
    
    private func createIndexPaths() {
        if self.productListingCellVMs.count < controller.products.count {
            productListingCellVMs = controller.products.map({ProductCellViewModel(product: $0, currency: controller.productListingBaseModel?.currencySymbol ?? "$")})
            self.delegate?.productListingDidRefreshed()
        } else {
            let newProducts = controller.products[productListingCellVMs.count...]
            let newProductsCellVMs = newProducts.map({ProductCellViewModel(product: $0, currency: controller.productListingBaseModel?.currencySymbol ?? "$")})
            let newIndexPaths = newProductsCellVMs.enumerated().map {
                IndexPath(item: self.productListingCellVMs.count + $0.offset, section: 0)
            }
            self.productListingCellVMs.append(contentsOf: newProductsCellVMs)
            self.delegate?.productListing(_viewModel: self, didFetchProductsSuceesfuly: nil, indexPaths: newIndexPaths)
        }
        
    }
    
    func fetchProductsListing() {
        Utils.showLoading()
        controller.productFilter.page = 1
        controller.fetchProductListing()
       
    }
    
    func nextPageProducts() {
        controller.fetchProductListing()
      
    }
    
    func refershPage(sortBy: SortingType) {
        controller.productFilter.sortByKey = sortBy.value
        controller.fetchProductListing()
        
    }
}

//MARK:- Product Listing Delgate Methods

extension ProductListingVM: ProductListingManagerDelgate {
    func productListing(_manager: YKProductListingManager, didGetError error: YKApiError) {
        self.delegate?.productListing(_viewModel: self, didGetErrorWithMessage: error)
    }
    
    func productListing(_manager: YKProductListingManager, didGetSuccessProductListing product: [WishListProductsModel]) {
        createIndexPaths()
    }
    
    
}
