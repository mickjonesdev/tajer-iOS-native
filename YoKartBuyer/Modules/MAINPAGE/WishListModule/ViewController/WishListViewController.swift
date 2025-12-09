//
//  WishListViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 8/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

enum SavedProductListingType {
    case wishListItems
    case favouriteItems
}

enum SaveProdouctType {
    case wishList
    case favorite
    
    var rowAction: Int {
        switch self {
            
        case .wishList:
            return 1
        case .favorite:
            return 0
        }
    }
    
}


class WishListViewController: UIViewController {
    
    //MARK:- IBoulets
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var emptyView: UIView!
    @IBOutlet weak var wishListLbl: UILabel!
    @IBOutlet weak var shopNowBtn: MSBButton!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var headerView: NavigationHeaderView!
    var productListingType: SavedProductListingType? = .favouriteItems
    
    //MARK:- Variables
    private lazy var viewModel: UserWishListViewModel = { [unowned self] in
        return UserWishListViewModel(withDelegate: self)
        }()

    private lazy var wishListManagr: AddWishListManager = {
        return AddWishListManager()
    }()
    
    var wishListId = ""
    var wishListName = ""
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.updateLoadingView(showLoading: false)
        notificationObservers()
        _setupView()
         _apiCall()
        //_setupNavigationView()
        self.setupHeaderView()
        _registerCollectionViewCell()

        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    func setupHeaderView(){
        headerView.delegate = self
        
        if UserDeafultData.isWishlistEnable == "1" {
            headerView.setTitleHeader(title: "app_wishlist")
            headerView.viewBackButton.isHidden = false
        } else {
            headerView.setTitleHeader(title: "app_favorite")
            headerView.viewBackButton.isHidden = true
        }
        
    }
    
    // NewProductDetailPageVCDelegate
    
    private func _apiCall() {
        if UserDeafultData.loginToken != nil {
            emptyView.isHidden = true
            if productListingType! == .wishListItems {
                Utils.showLoading(forTargetVC: self)
                viewModel.fetchProducts(wishListId: wishListId)
                viewModel.productCollectionCellVMS.removeAll()
            } else {
                Utils.showLoading(forTargetVC: self)
                viewModel.fetchFavouriteProducts()
            }
        } else {
            setUpviewWithoutLogin()
            emptyView.isHidden = false
        }
    }
    
    func notificationObservers() {
        NotificationCenter.default.addObserver(self, selector: #selector(self.fetchfavDetails), name: .wishListTabBarSeleted, object: nil)
    }
    
    private func updateLoadingView(showLoading: Bool) {
        if showLoading {
            self.paginationLoadingView.isHidden = false
            self.paginationLoadingViewHeightAnchor.constant = 80
            self.paginationLoadingView.activityindicator?.startAnimating()
            
        }else {
            self.paginationLoadingView.isHidden = true
            self.paginationLoadingViewHeightAnchor.constant = 0
            self.paginationLoadingView.activityindicator?.stopAnimating()
        }
    }
    
    @objc func fetchfavDetails(notificationData: NSNotification) {
        if UserDeafultData.isWishlistEnable != "1" {
           _apiCall()
        }
         
    }
    
    
    @IBAction func shopNowBtnPress(_ sender: Any) {
        if UserDeafultData.loginToken != nil {
            tabBarController?.selectedIndex = 0
        }
        else {
            setUpviewWithLogin()
            prsentUserLoginPage()
            
        }
    }
    
    private func _setupView() {
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 35, right: 0)
        bottomView.isHidden = true
        self.view.backgroundColor = .lightGrayColor//UIColor.baggroundColor
        collectionView.backgroundColor = .lightGrayColor//.baggroundColor
        wishListLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        shopNowBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
    }
    
    
    //MARK:- WishList Empty View Without Login
    func setUpviewWithoutLogin(){
        self.emptyView.isHidden = false
        if productListingType! == .wishListItems {
        wishListLbl.text = "app_you_have_no_items_wishlist".localized
        }else {
            wishListLbl.text = "app_you_have_no_items_favorite_list".localized
        }
        shopNowBtn.setTitle("app_login".localized, for: .normal)
        shopNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        shopNowBtn.backgroundColor = UIColor.buttonbagroundColor
    }
    
    //MARK:-  WishLIst is Empty
    func setUpviewWithLogin(){
        self.emptyView.isHidden = false
        if productListingType! == .wishListItems {
        wishListLbl.text = "app_you_have_no_items_wishlist".localized
        }else {
            wishListLbl.text = "app_you_have_no_items_favorite_list".localized
        }
        shopNowBtn.setTitle("app_shop_now".localized, for: .normal)
        shopNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        shopNowBtn.backgroundColor = UIColor.buttonbagroundColor
    }
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "ProductWishListCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductWishListCollectionViewCell")
    }
    
    private func _setupNavigationView() {
        navigationItem.title = wishListName
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    func removeWishListItem(index: Int) {
        viewModel.productCollectionCellVMS.remove(at: index)
       // collectionView.reloadData()
       // let indexPath = IndexPath(item: index, section: 0)
       // collectionView.deleteItems(at: [indexPath])
        self.collectionView.reloadData()
        collectionView.layoutIfNeeded()
        
        if viewModel.productCollectionCellVMS.count == 0 {
             setUpviewWithLogin()
        }
    }
}

extension WishListViewController : NewProductDetailPageVCDelegate {
    func refreshWishlistView() {
        _apiCall()
    }
}

//MARK:- CollectionView Delegate Methods

extension WishListViewController: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let screenWidth = collectionView.frame.size.width
        let miniumWidth = CGFloat(180)
        let createMiniumCell = screenWidth / miniumWidth
        let createMiniumCellCount = Int(createMiniumCell)
        let widthAfterpadding = (screenWidth - CGFloat(15 * createMiniumCellCount))
        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
        return CGSize(width: cellWidth, height: 285)
           //let width = (collectionView.frame.size.width-30)/2
          // return CGSize(width: width, height: 280)
    }
    
}

//MARK:- CollectionView Data Source

extension WishListViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.productCollectionCellVMS.count
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductWishListCollectionViewCell", for: indexPath) as! ProductWishListCollectionViewCell
        let currency = viewModel.controller.wishListBaseModel?.currencySymbol ?? ""
        let cellVM = viewModel.productCollectionCellVMS[indexPath.item]
        cell.addTowishListBtn.tag = indexPath.item
        cell.movetoCartBtn.tag = indexPath.item
        cell.setupView(cellVM: cellVM, currency: currency)
        cell.movetoCart = { index in
            guard let indexPath = collectionView.indexPath(for: cell) else { return }
            guard let productId =  cellVM.product?.selprod_id else { return }
            guard let minPurchaseQty = cellVM.product?.selprod_min_order_qty else { return }
            
            let wishListID = cellVM.product?.uwlp_uwlist_id
            let favouriteId =  cellVM.product?.ufp_id
            self.viewModel.controller.addtoCartModel.quanity = minPurchaseQty.toInt
            self.viewModel.controller.addtoCartModel.rowAction = 1
            self.viewModel.controller.addtoCartModel.selproductId = productId
            
            if UserDeafultData.isWishlistEnable == "1" {
                 self.viewModel.controller.addtoCartModel.wishListId = wishListID
            } else {
                self.viewModel.controller.addtoCartModel.favouriteId = favouriteId
            }
            self.viewModel.movetocartWishListItem(seletedIndex: indexPath.item)
        }
        
        cell.itemRemovetoWishList = { index in
            Utils.showLoading()
            guard let selproductId = cellVM.product?.selprod_id else { return }
           
            if UserDeafultData.isWishlistEnable == "1" {
                let wishListId = cellVM.wishListId
                let rowAction = 0
                let wishListModel = WishItemModel(wishListId: wishListId, productId: selproductId , rowAction: rowAction)
                self.wishListManagr.wishListToggleItem(item: wishListModel) { (sucess) in
                    Utils.hideLoading()
                    if sucess {
                        self.removeWishListItem(index: indexPath.item)
                    }
                }
            } else {
                self.wishListManagr.FavouriteToggleItem(rowAction: 0, selproductId: selproductId) { (sucess) in
                    Utils.hideLoading()
                    if sucess {
                        self.removeWishListItem(index: indexPath.item)
                    }
                }
            }
        }
        cell.notAvliableView.isHidden = true
        cell.btnSoldOut.isHidden = true
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productId = viewModel.productCollectionCellVMS[indexPath.item].product?.selprod_id else { return }
        let productName  = viewModel.productCollectionCellVMS[indexPath.item].product?.selprod_title ?? ""
        openProductDetailPage(productId: productId, productName: productName, delegate: self, homeProductModel: nil)
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        let lastSectionIndex = collectionView.numberOfSections - 1
        let lastRowIndex = collectionView.numberOfItems(inSection: lastSectionIndex) - 1
        if indexPath.section ==  lastSectionIndex && indexPath.row == lastRowIndex  {
            self.updateLoadingView(showLoading: true)
            if UserDeafultData.isWishlistEnable == "1" {
                 self.viewModel.nextPageProducts(wishListId: wishListId)
            } else {
                self.viewModel.fetchNextPageFavouriteProducts()
            }
        }
    }
}


//MARK:- UserWishListViewModelDelegate

extension WishListViewController: UserWishListViewModelDelegate {
    func userWishList(_ viewModel: UserWishListViewModel, movetoCartItemSucessfully message: String, removeIndex: Int) {
        Utils.hideLoading()
         Utils.hideLoading(forTargetVC: self)
        self.showToast(withMessage: message)
        collectionView.performUsingPresentationValues {
            removeWishListItem(index: removeIndex)
        }
       
    }
    
    func userWishList(_ viewModel: UserWishListViewModel, removeItemFromWishListSucessfully message: String, removeIndex: Int) {
        Utils.hideLoading()
         Utils.hideLoading(forTargetVC: self)
        self.showToast(withMessage: message)
        collectionView.performUsingPresentationValues {
            removeWishListItem(index: removeIndex)
        }
        
        
    }
    
    func wishListDidRefersh() {
        self.collectionView.reloadData()
        self.updateLoadingView(showLoading: false)

        Utils.hideLoading()
        Utils.hideLoading(forTargetVC: self)
    }
    
    
    func userWishList(_ viewModel: UserWishListViewModel, didFetchShopsSuccessfully message: String?, indexPaths: [IndexPath]) { //WishList Indexs
        collectionView.performBatchUpdates({
            self.collectionView.insertItems(at: indexPaths)
        }) { _ in
            self.updateLoadingView(showLoading: false)
            Utils.hideLoading()
        }
    }
    
    func userWishList(_ viewModel: UserWishListViewModel, didGetErrorWithMessage error: YKApiError) {
        DispatchQueue.main.async {
            self.updateLoadingView(showLoading: false)
            Utils.hideLoading()
            Utils.hideLoading(forTargetVC: self)
        }
        switch error {
            
        case .unauthorized:
            UserDeafultData.loginToken = nil
            prsentUserLoginPage()
        default:
            if viewModel.productCollectionCellVMS.count == 0 {
                setUpviewWithLogin()
             
            }
            
        }
    }
    
}

extension WishListViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
