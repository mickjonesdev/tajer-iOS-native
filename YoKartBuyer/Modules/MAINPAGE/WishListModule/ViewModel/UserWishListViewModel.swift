//
//  UserWishListViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 8/18/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol UserWishListViewModelDelegate: AnyObject {
    func userWishList(_ viewModel: UserWishListViewModel, didFetchShopsSuccessfully message: String?, indexPaths: [IndexPath])
    func userWishList(_ viewModel: UserWishListViewModel, didGetErrorWithMessage error: YKApiError)
    func userWishList(_ viewModel: UserWishListViewModel, movetoCartItemSucessfully message: String,removeIndex: Int)
    func userWishList(_ viewModel: UserWishListViewModel, removeItemFromWishListSucessfully message: String,removeIndex: Int)
    func wishListDidRefersh()
}



class UserWishListViewModel {
    
    //MARK:- Variables
    
    lazy var controller: UserWishListManager = {
        return UserWishListManager(withDelegate: self)
    }()
    
    private weak var delegate: UserWishListViewModelDelegate?
    
    var products: [WishListProductsModel] = []
    
    var productCollectionCellVMS: [ProductCellViewModel] = []
    
    //MARK:- Initializer
    
    init(withDelegate: UserWishListViewModelDelegate) {
        delegate = withDelegate
    }
    
    //MARK:- Private Functions

    private func createIndexPaths() {
        if self.productCollectionCellVMS.count < controller.products.count {
            productCollectionCellVMS = controller.products.map({ProductCellViewModel(product: $0, currency: controller.wishListBaseModel?.currencySymbol ?? "$")})
            self.delegate?.wishListDidRefersh()
        } else {
            let newProducts = controller.products[productCollectionCellVMS.count...]
            let newProductsCellVMs = newProducts.map({ProductCellViewModel(product: $0, currency: controller.wishListBaseModel?.currencySymbol ?? "$")})
            let newIndexPaths = newProductsCellVMs.enumerated().map {
                IndexPath(item: self.productCollectionCellVMS.count + $0.offset, section: 0)
            }
            self.productCollectionCellVMS.append(contentsOf: newProductsCellVMs)
            self.delegate?.userWishList(self, didFetchShopsSuccessfully: nil, indexPaths: newIndexPaths)
        }
        
    }
    
    func fetchProducts(wishListId: String) {
        Utils.showLoading()
        productCollectionCellVMS.removeAll()
        controller.page = 1
        controller.fetchWishListProducts(wishListId: wishListId)
        
    }
    
    func nextPageProducts(wishListId: String) {
        controller.fetchWishListProducts(wishListId: wishListId)
    }
    
    
    func fetchFavouriteProducts() {
       // Utils.showLoading()
        productCollectionCellVMS.removeAll()
        controller.page = 1
        controller.fetchFavouriteProducts()
    }
    
    func fetchNextPageFavouriteProducts() {
        controller.fetchFavouriteProducts()
    }
    
    
    func movetocartWishListItem(seletedIndex: Int) {
        Utils.showLoading()
        controller.movetoCartItem(index: seletedIndex)
    }
    
    func removeItemfromFavouriteList(selproductId: String, rowAction: Int,seletedIndex: Int) {
        Utils.showLoading()
        controller.addRemoveItemFromFavourite(selproductId: selproductId, rowAction: rowAction, index: seletedIndex)
    }
    
    
    
}


//MARK:- UserWishList Manager Delefate

extension UserWishListViewModel: UserWishlistManagerDelegate {
    func userWishList(_manager: UserWishListManager, movetoCartItemSucessfully message: String, removeIndex: Int) {
        self.delegate?.userWishList(self, movetoCartItemSucessfully: message, removeIndex: removeIndex)
    }
    
    func userWishList(_manager: UserWishListManager, removeItemFromWishListSucessfully message: String, removeIndex: Int) {
        self.delegate?.userWishList(self, removeItemFromWishListSucessfully: message, removeIndex: removeIndex)
    }
    
  
    func userWishlist(_ manager: UserWishListManager, didGetError error: YKApiError) {
        self.delegate?.userWishList(self, didGetErrorWithMessage: error)
    }
    
    func userWishlist(_ manager: UserWishListManager, didSuccessProductListingDataWithMsg products: [WishListProductsModel]) {
        self.products = products
        createIndexPaths()
    }
    
    
}
