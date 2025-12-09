//
//  FavouriteItemsViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 9/9/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import NVActivityIndicatorView

class FavouriteItemsViewController: UIViewController,NVActivityIndicatorViewable {
    
    let FAV_CELL_IDENTIFIER = "WishlistItemCell"
    
    @IBOutlet weak var tableView: UITableView!
    
//    private lazy var viewModel: UserWishListViewModel = { [unowned self] in
//        return UserWishListViewModel(withDelegate: self)
//    }()
    
    var spinner = NVActivityIndicatorView(frame: .init(x: 0, y: 0, width: 35, height: 35), type: .circleStrokeSpin, color: .appThemeNavigationColor, padding: 30)
    
    override func viewDidLoad() {
        super.viewDidLoad()
       // _apiCalls()
        _registerTableViewCells()
        _setupNavigationView()

    }
    
    override func viewWillAppear(_ animated: Bool) {
        _apiCalls()
    }
    
    private func _setupNavigationView() {
        navigationItem.title = "app_wishlist".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
       // self.navigationController?.navigationBar.setValue(true, forKey: "hidesShadow")
        
    }
    
    private func _registerTableViewCells() {
        tableView.register(UINib(nibName: FAV_CELL_IDENTIFIER, bundle: nil), forCellReuseIdentifier: FAV_CELL_IDENTIFIER)
    }
    
    
    private func _apiCalls() {
        Utils.showLoading()
      //  viewModel.fetchProducts()
    }
    
    func removeWishListItem(index: Int) {
        //viewModel.productCollectionCellVMS.remove(at: index)
        let indexPath = IndexPath(item: 0, section: 0)
        tableView.deleteRows(at: [indexPath], with: .automatic)
    }
    
}

// MARK: - UITABLE_VIEW_DELEGATE
extension FavouriteItemsViewController : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
}

// MARK: - UITABLE_VIEW_DATA_SOURCE
extension FavouriteItemsViewController : UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
      //  return viewModel.productCollectionCellVMS.count
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: FAV_CELL_IDENTIFIER, for: indexPath) as? WishlistItemCell else { return UITableViewCell() }
        cell.btnDelete.addTarget(self, action: #selector(self.deleteButtonAction(_:)), for: .touchUpInside)
        cell.btnMoveToCart.addTarget(self, action: #selector(self.moveToCartButtonAction(_:)), for: .touchUpInside)
        
       // if viewModel.productCollectionCellVMS.count != 0 {
           // let cellVM = viewModel.productCollectionCellVMS[indexPath.row]
           // let currency = viewModel.controller.wishListBaseModel?.currencySymbol ?? ""
            //cell.setupCellUI(cellVM: cellVM, currency: currency)
            
            return cell
       // }
       return UITableViewCell()
    }
    
     func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let lastSectionIndex = tableView.numberOfSections - 1
        let lastRowIndex = tableView.numberOfRows(inSection: lastSectionIndex) - 1
        if !tableView.isEditing && indexPath.section == lastSectionIndex && indexPath.row == lastRowIndex {
            spinner.startAnimating()
            spinner.center = self.view.center
            tableView.tableFooterView?.backgroundColor = .baggroundColor
            tableView.tableFooterView = spinner
            //viewModel.nextPageProducts()
        }
    }
    
    func scrollViewWillBeginDecelerating(_ scrollView: UIScrollView) {
        if (tableView?.isEditing == false) && scrollView.isOnBottom && self.view.frame.size.height < self.tableView?.contentSize.height ?? 0 {
            (tableView?.tableFooterView as? NVActivityIndicatorView)?.startAnimating()
           // viewModel.nextPageProducts()
        } else {
        spinner.stopAnimating()
        }
    }
    
    
    //MARK:- TableView Button Actions:-
    
    @objc func deleteButtonAction(_ sender : UIButton){
       //guard let cell = sender.superview?.superview?.superview as? WishlistItemCell else { return }
       //guard let indexPath = tableView.indexPath(for: cell) else { return }
       //guard let selproductId = viewModel.productCollectionCellVMS[indexPath.row].product?.selprod_id else { return }
       //viewModel.removeItemfromFavouriteList(selproductId: selproductId, rowAction: 0, seletedIndex: indexPath.row)
        
    }
       
    @objc func moveToCartButtonAction(_ sender : UIButton){
        guard let cell = sender.superview?.superview?.superview as? WishlistItemCell else { return }
        guard let indexPath = tableView.indexPath(for: cell) else { return }
       //guard let selproductId = viewModel.productCollectionCellVMS[indexPath.row].product?.selprod_id else { return }
       //guard let minPurchaseQty = viewModel.productCollectionCellVMS[indexPath.row].product?.selprod_min_order_qty else { return }
       //viewModel.controller.addtoCartModel.selproductId = selproductId
       //viewModel.controller.addtoCartModel.quanity = minPurchaseQty.toInt
       //viewModel.controller.addtoCartModel.rowAction = 1
       //viewModel.movetocartWishListItem(seletedIndex: indexPath.row)
        
        
    }
    
    
    
}



//MARK:- UserWishListViewModelDelegate
/*
extension FavouriteItemsViewController: UserWishListViewModelDelegate {
    func userWishList(_ viewModel: UserWishListViewModel, movetoCartItemSucessfully message: String, removeIndex: Int) {
        Utils.hideLoading()
        self.showToast(withMessage: message)
        tableView.performUsingPresentationValues {
            removeWishListItem(index: removeIndex)
        }
    }
    
    func userWishList(_ viewModel: UserWishListViewModel, removeItemFromWishListSucessfully message: String, removeIndex: Int) {
        Utils.hideLoading()
        self.showToast(withMessage: message)
        tableView.performUsingPresentationValues {
            removeWishListItem(index: removeIndex)
        }
    }
    
    func wishListDidRefersh() {
        tableView.reloadData()
        spinner.stopAnimating()
        Utils.hideLoading()
    }
    
    
    func userWishList(_ viewModel: UserWishListViewModel, didFetchShopsSuccessfully message: String?, indexPaths: [IndexPath]) {
        tableView.performUsingPresentationValues {
            self.tableView.insertRows(at: indexPaths, with: .none)
        }
    }
    
    func userWishList(_ viewModel: UserWishListViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        spinner.stopAnimating()
       // handleApiError(error)
    }
    
}
*/
