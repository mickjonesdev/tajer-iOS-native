//
//  UserWishListManager.swift
//  YoKartBuyer
//
//  Created by Mac on 8/18/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON


 

protocol UserWishlistManagerDelegate: AnyObject {
    func userWishlist(_ manager: UserWishListManager, didGetError error: YKApiError)
    func userWishlist(_ manager: UserWishListManager, didSuccessProductListingDataWithMsg products: [WishListProductsModel])
    func userWishList(_manager:UserWishListManager, movetoCartItemSucessfully message: String, removeIndex: Int)
    func userWishList(_manager:UserWishListManager, removeItemFromWishListSucessfully message: String,removeIndex: Int)
}

class UserWishListManager {
    
    //MARK:- Variables
    
    var page = 1
    
    var products: [WishListProductsModel] = []
    
    var wishListBaseModel: WishListModel?
    
    private weak var delegate: UserWishlistManagerDelegate?
    
    lazy var addtoCartModel: AddCartModel = { [unowned self] in
        let model = AddCartModel()
        return model
        }()
    var apiInProgress: Bool = false
    
    //MARK:- Initializer
    
    init(withDelegate delegate: UserWishlistManagerDelegate) {
        self.delegate = delegate
    }
    
    
    func movetoCartItem(index: Int) {
        YKNetworkHelper().makeAPIRequest(forAPI: .addtoCartItem(model: addtoCartModel), successCompletion: { [weak self](response) in
            guard let `self` = self else { return }
            self.delegate?.userWishList(_manager: self, movetoCartItemSucessfully: response?.localizedDescription ?? "", removeIndex: index)
        }) { [weak self](error) in
            guard let `self` = self else { return }
            self.delegate?.userWishlist(self, didGetError: error)
        }
    }
    func addRemoveItemFromFavourite(selproductId: String, rowAction: Int,index: Int) {
        YKNetworkHelper().makeAPIRequest(forAPI: .addRemoveFavouriteItems(selproductId: selproductId, rowAction: rowAction), successCompletion: { [weak self](response) in
            guard let `self` = self else { return }
            self.delegate?.userWishList(_manager: self, removeItemFromWishListSucessfully: response?.localizedDescription ?? "", removeIndex: index)
        }) { [weak self](error) in
            guard let `self` = self else { return }
            self.delegate?.userWishlist(self, didGetError: error)
        }
    }
    
    
    func fetchWishListProducts(wishListId: String) {
        APIHelper.makeAPIRequest(forAPI: .getWishListProducts(page: page, wishListId: wishListId), responseType: WishListModel.self) { [weak self] (result) in
            guard let `self` = self else { return }
            
            switch result {
                
            case .error(let error):
                self.delegate?.userWishlist(self, didGetError: error)
            case .success(let responseData, _):
                print("Success")
                guard let wishlistProducts = responseData else { return }
                self.wishListBaseModel = wishlistProducts
                guard let products = wishlistProducts.products else {
                     self.delegate?.userWishlist(self, didSuccessProductListingDataWithMsg: [])
                    return
                }
                if self.page == 1 {
                    self.products = []
                }
                if products.count > 0 {
                    self.products.append(contentsOf: products)
                    self.page += 1
                }
                self.delegate?.userWishlist(self, didSuccessProductListingDataWithMsg: products)
            }
            
        }
    }
    
    
    func fetchFavouriteProducts() {
        APIHelper.makeAPIRequest(forAPI: .fetchFavouriteList(page: page), responseType: WishListModel.self) { [weak self] (result) in
            guard let `self` = self else { return }
            
            switch result {
                
            case .error(let error):
                self.delegate?.userWishlist(self, didGetError: error)
            case .success(let responseData, _):
                print("Success")
                guard let wishlistProducts = responseData else { return }
                self.wishListBaseModel = wishlistProducts
                guard let products = wishlistProducts.products else {
                    self.delegate?.userWishlist(self, didSuccessProductListingDataWithMsg: [])
                    return
                }
                if self.page == 1 {
                    self.products = []
                }
                if products.count > 0 {
                    self.products.append(contentsOf: products)
                    self.page += 1
                }
                self.delegate?.userWishlist(self, didSuccessProductListingDataWithMsg: products)
            }
            
        }
    }
}
