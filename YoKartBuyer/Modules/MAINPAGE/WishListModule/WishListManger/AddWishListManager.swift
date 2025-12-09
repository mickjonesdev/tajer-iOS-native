//
//  AddWishListManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/23/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


typealias ResponseFavouriteCallBack = ((Bool, String?, YKApiError?) -> ())

struct WishItemModel {
    let wishListId: String?
    let productId: String
    let rowAction: Int
    
    init(wishListId: String?, productId: String, rowAction: Int) {
        self.wishListId = wishListId
        self.productId  = productId
        self.rowAction =  rowAction
    }
}

class AddWishListManager {
    
    func wishListToggleItem(item: WishItemModel,completion: @escaping (Bool)->()) {
        APIHelper.makeAPIRequest(forAPI: .addRemoveItemtoWishList(item: item), successCompletion: { (responseMsg) in
           completion(true)
        }) { (error) in
            completion(false)
        }
    }
    
    func FavouriteToggleItem(rowAction: Int,selproductId: String,completion: @escaping (Bool)->()) {
        APIHelper.makeAPIRequest(forAPI: .addRemoveItemtoFavourite(selproductId: selproductId, rowAction: rowAction), successCompletion: { (responseMsg) in
           completion(true)
        }) { (error) in
            completion(false)
        }
    }
    
    func createNewWishList(selproductId: String, title: String ,completion: @escaping (String?, Bool)->()) {
        APIHelper.makeAPIRequest(forAPI: .createWishList(selproductId: selproductId, title: title), responseType: JSONModel.self) {  (response) in
            switch response {
            
            case .error( _):
                completion("", false)
            case .success(let responseData, _):
                if let response = responseData {
                    let sucessData = response.dictionaryObject
                    let wishListId = sucessData?["wish_list_id"] as? String
                   completion(wishListId, true)
                }
            }
        }
    }
    
    func addtoCart(selprod_id: Int, quantity: Int, addons: String,response: @escaping ResponseCallBack) {
        APIManager.addtoCart(selprod_id: selprod_id, quantity: quantity, addons: addons, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if let cartItem = responseData["data"]["cartItemsCount"].string {
                 CARTITEMCOUNT = cartItem
            }
            if success == "1"{
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }

    
}
