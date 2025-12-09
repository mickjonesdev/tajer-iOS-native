//
//  MainWishListViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 11/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class MainWishListViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var addBtn: UIButton!
    @IBOutlet weak var emptyView: UIView!
    @IBOutlet weak var wishListEmptylbl: UILabel!
    @IBOutlet weak var shopNowBtn: MSBButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- Variables
    
    private lazy var viewModel: MainWishListViewModel = { [unowned self] in
        return MainWishListViewModel(withDelegate: self)
    }()
   
    override func viewDidLoad() {
        super.viewDidLoad()
        _addObservers()
        _registerTableviewCells()
        addBtn.clipsToBounds = true
        addBtn.layer.cornerRadius = addBtn.frame.size.width / 2
        addBtn.tintColor = .buttonbagroundColor
        addBtn.backgroundColor = .buttonbagroundColor
        self.setupHeaderView()
       // _setupNavigationView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        if UserDeafultData.loginToken != nil {
            emptyView.isHidden = true
            _apiCalls()
        } else {
            setUpviewWithoutLogin()
            emptyView.isHidden = false
        }
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    func setupHeaderView(){
        headerView.viewBackButton.isHidden = true
        headerView.setTitleHeader(title: "app_wishlist")
    }
    private func _addObservers() {
        wishListEmptylbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        shopNowBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        NotificationCenter.default.addObserver(self, selector: #selector(self.fetchWishListDetails), name: .wishListTabBarSeleted, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self._refreshData), name: .YKUserSucessLogin, object: nil)
        
    }
    
    @objc func _refreshData(notificationData: NSNotification) {
         emptyView.isHidden = true
        _apiCalls()
    }
    
    
    @objc func fetchWishListDetails(notificationData: NSNotification) {
        if UserDeafultData.loginToken != nil {
            if UserDeafultData.isWishlistEnable == "1" {
                emptyView.isHidden = true
                _apiCalls()
            }
            
        } else {
            setUpviewWithoutLogin()
            emptyView.isHidden = false
        }
    }
    
    private func _apiCalls() {
        Utils.showLoading(forTargetVC: self)
        viewModel.fetchMainWishList()
        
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
    
    //MARK:- WishList Empty View Without Login
    func setUpviewWithoutLogin() {
        
        var title = "app_login_required".localized
        if UserDeafultData.isWishlistEnable != "1" {
            title = "app_login_required".localized
        }
        self.emptyView.isHidden = false
        wishListEmptylbl.text = title
        shopNowBtn.setTitle("app_login".localized, for: .normal)
        shopNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        shopNowBtn.backgroundColor = UIColor.buttonbagroundColor
    }
    
    //MARK:-  WishLIst is Empty
    func setUpviewWithLogin(){
        
        var title = "app_you_have_no_items_wishlist".localized
        if UserDeafultData.isWishlistEnable != "1" {
            title = "app_you_have_no_items_favorite_list".localized
        }
        self.emptyView.isHidden = false
        wishListEmptylbl.text = title
        shopNowBtn.setTitle("app_shop_now".localized, for: .normal)
        shopNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        shopNowBtn.backgroundColor = UIColor.buttonbagroundColor
    }
    
    
    private func _setupNavigationView() {
        navigationItem.title = "app_wishlist".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        tableView.backgroundColor = .lightGrayColor//UIColor.appBaggroundColor
        view.backgroundColor = .lightGrayColor
        
    }
    
    private func _registerTableviewCells() {
        tableView.register(UINib(nibName: "MainWishListTableViewCell", bundle: nil), forCellReuseIdentifier: "MainWishListTableViewCell")
    }
    
    @IBAction func addNewWishListBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.WishList.instance
        let presentVC = storyboard.instantiateViewController(withIdentifier: "AddNewWishListViewController") as! AddNewWishListViewController
        presentVC.delegate = self
        presentVC.modalTransitionStyle = .crossDissolve
        presentVC.modalPresentationStyle = .overFullScreen
        self.navigationController?.present(presentVC, animated: true, completion: nil)
    }
    

}

//MARK:- TableView Delegate method

extension MainWishListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 65
    }
    
}

extension MainWishListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.mainWishListVm.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MainWishListTableViewCell", for: indexPath) as! MainWishListTableViewCell
        cell.deleteBtn.tag = indexPath.row
        cell.setupView(cellVm: viewModel.mainWishListVm[indexPath.row], isAddItemtoWishList: false)
        cell.deleteWishList = { index in
            
            let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_remove_cart_item_label".localized, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
                guard let wishListId = self.viewModel.mainWishListVm[index].wishListId else { return }
                let indexpath = IndexPath(row: index, section: 0)
                self.viewModel.deleteWishList(wishListId: wishListId, indexPath: indexpath)
            }))
            alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
            self.present(alert, animated: true)
        }
        
        cell.selectionStyle = .none
        cell.contentView.backgroundColor = .lightGrayColor
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let productCount = (viewModel.mainWishListVm[indexPath.row].addedProductCount ?? "0").toInt{
            if productCount > 0{
                let storyBoard = AppStoryboard.Main.instance
                let vc = storyBoard.instantiateViewController(withIdentifier: "WishListViewController") as! WishListViewController
                vc.hidesBottomBarWhenPushed = true
                vc.wishListId = viewModel.mainWishListVm[indexPath.row].wishListId ?? ""
                vc.productListingType = .wishListItems
                vc.wishListName = viewModel.mainWishListVm[indexPath.row].wishListTitle ?? ""
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
    }
    
    
    
}



//MARK:- View Model Delegate Methods

extension MainWishListViewController: MainWishListViewModelDelegate {
    func addNewWishList(_viewModel: MainWishListViewModel, createNewListSucessfully message: String, wishListId: String) {
        viewModel.fetchMainWishList()
    }
   
    func removeList(_viewModel: MainWishListViewModel, removeListSucessfully message: String, indexPath: IndexPath) {
        Utils.hideLoading(forTargetVC: self)
         Utils.hideLoading()
        self.showToast(withMessage: message)
        self.viewModel.mainWishListVm.remove(at: indexPath.row)
        tableView.reloadData()
    }
    
    func fetchMainWishList(_viewModel: MainWishListViewModel, didFetchMainWishListSucessfully message: String) {
       Utils.hideLoading(forTargetVC: self)
        Utils.hideLoading()
        if viewModel.mainWishListVm.count == 0 {
            emptyView.isHidden = true
            setUpviewWithLogin()
        } else {
            tableView.reloadData()
        }
        
    }
    
    func fetchMainWishList(_viewModel: MainWishListViewModel, didgetError error: YKApiError) {
        Utils.hideLoading(forTargetVC: self)
         Utils.hideLoading()
        switch error {
            
        case .unauthorized:
            UserDeafultData.loginToken = nil
            prsentUserLoginPage()
        default:
            if viewModel.mainWishListVm.count == 0 {
                emptyView.isHidden = true
                setUpviewWithLogin()
            }
        }
        
    }
    
    
}

//Delegate

extension MainWishListViewController: AddNewWishListViewControllerDelegate {
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        viewModel.createWishList(title: wishListName, selproductId: "")
    }
}

