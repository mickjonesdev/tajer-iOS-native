//
//  MainWishListViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol MainWishListViewModelDelegate: AnyObject {
    func fetchMainWishList(_viewModel: MainWishListViewModel, didFetchMainWishListSucessfully message: String)
    func fetchMainWishList(_viewModel: MainWishListViewModel, didgetError error: YKApiError)
    func addNewWishList(_viewModel: MainWishListViewModel, createNewListSucessfully message: String, wishListId: String)
    func removeList(_viewModel: MainWishListViewModel, removeListSucessfully message: String, indexPath: IndexPath)
    
}



class MainWishListViewModel {
    
    //MARK:- Variable
    
    weak var delegate: MainWishListViewModelDelegate?
    
    var mainWishListVm: [MainWishListCellViewModel] = []
    
    lazy var controller: MainWishListManager = {
        return MainWishListManager(withDelegate: self)
    }()
    
    //MARK:- INIT
    
    init(withDelegate delegate: MainWishListViewModelDelegate) {
        self.delegate = delegate
    }
    
    func fetchMainWishList() {
       // Utils.showLoading()
        controller.fetchMainWishList()
    }
    
    func createWishList(title: String, selproductId: String) {
        Utils.showLoading()
        controller.createNewWishList(selproductId: selproductId, title: title)
    }
    
    func deleteWishList(wishListId: String, indexPath: IndexPath) {
        Utils.showLoading()
        controller.removeWishList(wishListId: wishListId, indexPath: indexPath)
    }
    
    
}


//Cell View Models Classes


class MainWishListCellViewModel  {
    let wishListId: String?
    let wishListType: String?
    let addedProductCount: String?
    let wishListTitle: String?
    var wishListModel: WishLists?
    
    
    init(wishListModel: WishLists?) {
        self.wishListId = wishListModel?.uwlist_id
        self.wishListType = wishListModel?.uwlist_type
        self.addedProductCount = wishListModel?.wishlistItemsProductCnt
        self.wishListTitle = wishListModel?.uwlist_title
        self.wishListModel = wishListModel
    }
    
}



//MARK:- Manager Delegate Method

extension MainWishListViewModel: MainWishListManagerDelegate {
    func addNewWishList(_manager: MainWishListManager, createNewListSucessfully message: String, wishListId: String?) {
        self.delegate?.addNewWishList(_viewModel: self, createNewListSucessfully: message, wishListId: wishListId ?? "")
    }
    
    
    func removeList(_manager: MainWishListManager, removeListSucessfully message: String, indexPath: IndexPath) {
        self.delegate?.removeList(_viewModel: self, removeListSucessfully: message, indexPath: indexPath)
    }
    
    func fetchMainWishList(_manager: MainWishListManager, didFetchMainWishListSucessfully message: String) {
        let wishListCellVm = controller.mainWishListDetails?.wishLists?.map({ MainWishListCellViewModel(wishListModel: $0) })
        self.mainWishListVm = wishListCellVm ?? []
        self.delegate?.fetchMainWishList(_viewModel: self, didFetchMainWishListSucessfully: message)
    }
    
    func fetchMainWishList(_manager: MainWishListManager, didgetError error: YKApiError) {
        self.delegate?.fetchMainWishList(_viewModel: self, didgetError: error)
    }
    
    
}
