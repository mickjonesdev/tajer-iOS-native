//
//  MainWishListManager.swift
//  YoKartBuyer
//
//  Created by Mac on 11/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//




import Foundation

protocol MainWishListManagerDelegate: AnyObject {
    func fetchMainWishList(_manager: MainWishListManager, didFetchMainWishListSucessfully message: String)
    func fetchMainWishList(_manager: MainWishListManager, didgetError error: YKApiError)
    func addNewWishList(_manager: MainWishListManager, createNewListSucessfully message: String, wishListId: String?)
    func removeList(_manager: MainWishListManager, removeListSucessfully message: String, indexPath: IndexPath)
    
}



class MainWishListManager {
    
    //MARK:- Variable
    
    weak var delegate: MainWishListManagerDelegate?
    var mainWishListDetails:MainWishListModel?
    
    var wishListId = ""
    
    //MARK:- INIT
    
    init(withDelegate delegate: MainWishListManagerDelegate) {
        self.delegate = delegate
    }
    
    
    //MARK:- Call Network Class
    
    func fetchMainWishList() {
        APIHelper.makeAPIRequest(forAPI: .fetchMainWishList, responseType: MainWishListModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchMainWishList(_manager: self, didgetError: error)
            case .success(let responseData, let responseMessage):
                
                if let response = responseData {
                    self.mainWishListDetails = response
                }
                self.delegate?.fetchMainWishList(_manager: self, didFetchMainWishListSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    /*
    func createNewWishList(selproductId: String, title: String) {
        APIHelper.makeAPIRequest(forAPI: .createWishList(selproductId: selproductId, title: title), successCompletion: { [weak self] (responseMessage) in
            guard let `self` = self else { return }
            self.delegate?.addNewWishList(_manager: self, createNewListSucessfully: responseMessage?.localizedDescription ?? "")
        }) { [weak self] (error) in
            guard let `self` = self else { return }
            self.delegate?.fetchMainWishList(_manager: self, didgetError: error)
        }
    }
 */
    
    func createNewWishList(selproductId: String, title: String) {
        APIHelper.makeAPIRequest(forAPI: .createWishList(selproductId: selproductId, title: title), responseType: JSONModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchMainWishList(_manager: self, didgetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    let sucessData = response.dictionaryObject
                    let wishListId = sucessData?["wish_list_id"] as? String
                    self.wishListId = wishListId ?? ""
                }
                self.delegate?.addNewWishList(_manager: self, createNewListSucessfully: responseMessage?.localizedDescription ?? "", wishListId: self.wishListId)
            }
        }
    }
    
    func removeWishList(wishListId: String, indexPath: IndexPath) {
        APIHelper.makeAPIRequest(forAPI: .deleteWishList(wishListId: wishListId), successCompletion: { [weak self] (message) in
            guard let `self` = self else { return }
            self.delegate?.removeList(_manager: self, removeListSucessfully: message?.localizedDescription ?? "", indexPath: indexPath)
        }) { [weak self] (error) in
            guard let `self` = self else { return }
            self.delegate?.fetchMainWishList(_manager: self, didgetError: error)
        }
        
    }

}
