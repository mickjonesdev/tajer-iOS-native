//
//  FavouriteVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import KRPullLoader
import FirebaseAnalytics

class FavouriteVC: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    //MARK:- IBOutlets
    @IBOutlet weak var favouriteTblView: UITableView!
    @IBOutlet weak var sortByBtn: UIButton!
    @IBOutlet weak var filterBtn: UIButton!
    @IBOutlet weak var notificationBtn: UIBarButtonItem!
    @IBOutlet weak var searchBtn: UIBarButtonItem!
    
    //MARK:- wishlist empty View Outlet
    @IBOutlet weak var emptywishListView: UIView!
    @IBOutlet weak var wishlistemptyHeaderTxt: UILabel!
    @IBOutlet weak var wishlistLblTxt: UILabel!
    @IBOutlet weak var shopNowBtn: MSBButton!
    
    //MARK:- Variables
    var wishListProducts : [WishListProductsModel] = []
    var isIndicatorActive = false
    let refreshView = KRPullLoadView()
    var page = 1
    
    
    
    //MARK:- WishList Empty View Without Login
    func setUpviewWithoutLogin(){
        self.emptywishListView.isHidden = false
        wishlistemptyHeaderTxt.attributedText = "app_you_have_no_items_favorite_list".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
        shopNowBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        shopNowBtn.setTitle("app_login".localized, for: .normal)
        shopNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        shopNowBtn.backgroundColor = UIColor.buttonbagroundColor
    }
    
    //MARK:-  WishLIst is Empty
    func setUpviewWithLogin(){
        self.emptywishListView.isHidden = false
        wishlistemptyHeaderTxt.attributedText = "app_you_have_no_items_favorite_list".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
        shopNowBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        shopNowBtn.setTitle("app_shop_now".localized, for: .normal)
        shopNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        shopNowBtn.backgroundColor = UIColor.buttonbagroundColor
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNaigationView()
       // refreshView.delegate = self
       // refreshView.activityIndicator.color = UIColor.appThemeNavigationColor
       // favouriteTblView.addPullLoadableView(refreshView, type: .loadMore)
        
    }
    
    
    func _setupNaigationView() {
        self.navigationItem.title = "app_favorite".localized
       // notificationBtn.tintColor = UIColor.headerTextColor
        //searchBtn.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.buttonTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor]
    }
    
   
    override func viewWillDisappear(_ animated: Bool) {
       Utils.removeOverlayView(inView: self.view)
    }
    
    
    @IBAction func shopNowBtnActn(_ sender: Any) {
        if UserDeafultData.loginToken != nil {
            tabBarController?.selectedIndex = 0
        }
        else {
            setUpviewWithLogin()
            prsentUserLoginPage()
        }
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refreshView.delegate = self
        refreshView.activityIndicator.color = UIColor.appThemeNavigationColor
        favouriteTblView.addPullLoadableView(refreshView, type: .loadMore)
        Utils.removeOverlayView(inView: self.view)
        navigationController?.navigationBar.isHidden = false
        if UserDeafultData.loginToken != nil && UserDeafultData.loginToken != "" {
            wishListProducts.removeAll()
            if UserDeafultData.isWishlistEnable == "1" {
                getwishListApi(isIndicatorActive: true, page: 1)
            } else {
                getFavouriteListApi(isIndicatorActive: true, page: 1)
            }
        } else {
            setUpviewWithoutLogin()
        }
        
    }
    
    private func _setNaviagtionSematic() {
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
            navigationController?.view.semanticContentAttribute = .forceRightToLeft
            navigationController?.navigationBar.semanticContentAttribute = .forceRightToLeft
            UISearchBar.appearance().semanticContentAttribute = .forceRightToLeft
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .right
        } else {
            navigationController?.view.semanticContentAttribute = .forceLeftToRight
            navigationController?.navigationBar.semanticContentAttribute = .forceLeftToRight
            UISearchBar.appearance().semanticContentAttribute = .forceLeftToRight
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .left
        }
        let langaugeCode: LocalLanguage = UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue ? .arabic : .english
        LocalLanguage.language = langaugeCode
    }
    
    
    
    @IBAction func filterBtnActn(_ sender: Any) {
        let storyboard = AppStoryboard.Filter.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: "FilterVC") as!  FilterVC
        filterVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(filterVC, animated: true)
    }
    
}

//MARK:- Pagination Method
extension FavouriteVC : KRPullLoadViewDelegate{
    
    func pullLoadView(_ pullLoadView: KRPullLoadView, didChangeState state: KRPullLoaderState, viewType type: KRPullLoaderType) {
        if type == .loadMore{
            switch state {
            case let .loading(completionHandler):
                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now()+1) {
                    if self.viewModel.wishListResponse?.products?.count ?? 0 <= 1{
                        return
                    }
                    if self.page >= self.viewModel.wishListResponse?.pageCount?.toInt ?? 0 {
                        return
                    } else {
                        self.page = self.page + 1
                        if UserDeafultData.isWishlistEnable == "1" {
                            self.getwishListApi(isIndicatorActive: true, page: self.page)
                        } else {
                            self.getFavouriteListApi(isIndicatorActive: true, page: self.page)
                        }
                       // self.getwishListApi(isIndicatorActive : false, page: self.page)
                    }
                    
                    completionHandler()
                }
            default: break
            }
            return
        }
    }
}

//MARK:- Tableview Methods
extension FavouriteVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if wishListProducts.count == 0 {
            return 0
        } else {
          return wishListProducts.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView.register(UINib.init(nibName: "favouriteCellxib", bundle: nil), forCellReuseIdentifier: "favouriteCellxib")
        let cell = tableView.dequeueReusableCell(withIdentifier: "favouriteCellxib") as! favouriteCellxib
        if wishListProducts.count == 0 {
            return UITableViewCell()
        }
         let wishListData = wishListProducts[indexPath.row]
        
        let currencyCode =  viewModel.wishListResponse?.currencySymbol
        cell.productname.text = wishListData.selprod_title
//        cell.priceLbl.text = "\(wishListData.theprice ?? "")"
//        cell.originalPriceLbl.attributedText = "\(wishListData.selprod_price ?? "")".toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
        if let url = URL(string: wishListData.product_image_url ?? "") {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        if wishListData.optionsTitle == "" {
            cell.detailsLblTxt.isHidden = true
        } else {
            cell.detailsLblTxt.isHidden = false
            cell.detailsLblTxt.text = wishListData.optionsTitle
        }
    
        let space = " ".toAttributedString()
        let productCombinedPrice = (wishListData.theprice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!)
        productCombinedPrice.append(space)
        if let discount = wishListData.discount?.emptyIsNIL {
            let originalPrice  = (wishListData.selprod_price ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.redThemeColor)
            productCombinedPrice.append(discount)
        }
        cell.priceLbl.attributedText = productCombinedPrice
        
        
//        if let discount = wishListData.discount?.emptyIsNIL {
//            cell.originalPriceLbl.isHidden = false
//            cell.discountLbl.isHidden = false
//            cell.discountLbl.text = discount
//        }
//        else {
//            cell.originalPriceLbl.isHidden = true
//            cell.discountLbl.isHidden = true
//        }
        
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 125
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
         let wishListData = wishListProducts[indexPath.row]
        detailVC.productID = wishListData.selprod_id
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.productName = wishListData.selprod_title ?? ""
        self.navigationController?.pushViewController(detailVC, animated: true)
    }
    
    
    @available(iOS 11.0, *)
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "\("app_remove".localized)\n\("app_item".localized)") { (_, _, _) in
          let id = self.wishListProducts[indexPath.row].selprod_id
            if UserDeafultData.isWishlistEnable == "1" {
               self.addRemoveWishListApi(productID : id,index : indexPath.row, action: "0")
            } else {
                self.addRemoveFavouriteApi(productID: id, action: "0", index: indexPath.row)
            }
            
        }
        let movecartAction = UIContextualAction(style: .destructive, title: "app_move_to_cart".localized) { (_, _, _) in
            let id = self.wishListProducts[indexPath.row].selprod_id.toInt
            let productName = self.wishListProducts[indexPath.row].selprod_title
            let quantity = self.wishListProducts[indexPath.row].selprod_min_order_qty?.toInt
            self.addCartApi(productID: id!, seletedIndex: indexPath.row, productQuantity: quantity ?? 0, sellProductName: productName ?? "")
        }
        
        movecartAction.accessibilityFrame = CGRect(x: 100, y: 120, width: 140, height: 90)
        movecartAction.image = UIImage(named: "cart_grey")
        movecartAction.backgroundColor = UIColor.userAunteticationPageColor
        
        deleteAction.accessibilityFrame = CGRect(x: 100, y: 120, width: 140, height: 90)
        deleteAction.image = UIImage(named: "grey_del")
        if #available(iOS 13.0, *) {
            deleteAction.image?.withTintColor(UIColor.white)
        } else {
            // Fallback on earlier versions
        }
        deleteAction.backgroundColor = UIColor.userAunteticationPageColor
        
        return UISwipeActionsConfiguration(actions: [deleteAction,movecartAction])
    }
    
    //MARK- Tableview Button Actions
    @objc func addCartButtonAction(_ sender : UIButton){
        
        
    }
}

//MARK:- Api Methods

extension FavouriteVC {
    //MARK:- Get Wish List Api
    func getwishListApi(isIndicatorActive : Bool,page : Int){
        if isIndicatorActive == true {
            Utils.showLoading(forTargetVC: self)
        }
          viewModel.getWishList(uwlist_id: 0, page: page){[weak self] (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            guard let _self = self else {return}
            if error == nil{
                if success{
                    _self.emptywishListView.isHidden = true
                    guard let wishListObjs = _self.viewModel.wishListResponse?.products else{return}
                    _self.wishListProducts.append(contentsOf: wishListObjs)
                    _self.favouriteTblView.reloadData()
                    if UserDeafultData.loginToken != nil {
                        if UserDeafultData.isSeeFavouriteOverlayTutorial == false || UserDeafultData.isSeeFavouriteOverlayTutorial == nil {
                            for view in _self.view.subviews {
                                if let subView = view as? OverLayView {
                                    subView.removeFromSuperview()
                                }
                            }
                           Utils.addOverLayView(inView: _self.view, overlayType: "1")
                        }
                        //  _self.addBadge(itemvalue: "")
                      }
                } else {
                    if _self.viewModel.wishListResponse?.totalUnreadNotificationCount != "0" {
                       // _self.addBadge(itemvalue: "")
                    }
                    _self.setUpviewWithLogin()
                    //self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                    self?.showAlert(message: message)
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    //MARK:- Get Favourite List API
    
    
    func getFavouriteListApi(isIndicatorActive : Bool,page : Int){
        if isIndicatorActive == true {
            Utils.showLoading(forTargetVC: self)
        }
          viewModel.getFavouriteList(page: page){[weak self] (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            guard let _self = self else {return}
            if error == nil{
                if success{
                    _self.emptywishListView.isHidden = true
                    guard let wishListObjs = _self.viewModel.wishListResponse?.products else{return}
                    _self.wishListProducts.append(contentsOf: wishListObjs)
                    _self.favouriteTblView.reloadData()
                    if UserDeafultData.loginToken != nil {
                        if UserDeafultData.isSeeFavouriteOverlayTutorial == false || UserDeafultData.isSeeFavouriteOverlayTutorial == nil {
                            for view in _self.view.subviews {
                                if let subView = view as? OverLayView {
                                    subView.removeFromSuperview()
                                }
                            }
                           Utils.addOverLayView(inView: _self.view, overlayType: "1")
                        }
                          //_self.addBadge(itemvalue: "")
                      }
                } else {
                    if _self.viewModel.wishListResponse?.totalUnreadNotificationCount != "0" {
                       // _self.addBadge(itemvalue: "")
                    }
                    _self.setUpviewWithLogin()
                    //self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                    self?.showAlert(message: message)
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    
    
    //MARK:- Add to Cart Api
    
    func addCartApi(productID : Int,seletedIndex : Int,productQuantity : Int,sellProductName : String){
        Utils.showLoading(forTargetVC: self)
        viewModel.addtoCart(selprod_id: productID, quantity: productQuantity,addons: ""){ (success, message, error) in
            if error == nil{
                if success{
                    Utils.hideLoading(forTargetVC: self)
                    Analytics.logEvent("AnalyticsEventAddToCart", parameters: [
                        "AnalyticsParameterItemID": productID.toString as String ,
                        "AnalyticsParameterItemName": sellProductName as String ,
                        "AnalyticsParameterQuantity": productQuantity
                        ])
                    if UserDeafultData.isWishlistEnable == "1" {
                       self.addRemoveWishListApi(productID : productID.toString,index : seletedIndex,action : "0")
                    } else {
                        self.addRemoveFavouriteApi(productID: productID.toString, action: "0", index: seletedIndex)
                    }
                    
                    
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    
    //MARK:- Add Remove to WishList
    
    func addRemoveWishListApi(productID : String,index : Int,action : String){
        viewModel.addRemoveWishList(productId: productID, rowAction: action){ (success, message, error) in
            if error == nil{
                if success{
                    self.wishListProducts.remove(at: index)
                     self.favouriteTblView.reloadData()
                    if self.wishListProducts.count == 0 {
                        self.setUpviewWithLogin()
                      self.emptywishListView.isHidden = false
                    } else {
                      self.emptywishListView.isHidden = true
                    }
                    // self.productsCollectionView.reloadData()
                }else{
                    self.showAlert(message: message)
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    //
    
    //MARK:- Add Remove to Favourite
    
    func addRemoveFavouriteApi(productID : String,action : String,index : Int){
        Utils.showLoading(forTargetVC: self)
        viewModel.addRemoveFavourite(ProductId: productID, rowAction: action){ (success, message, error) in
            if error == nil{
                Utils.hideLoading(forTargetVC: self)
                if success{
                     self.wishListProducts.remove(at: index)
                    self.favouriteTblView.reloadData()
                     if self.wishListProducts.count == 0 {
                        self.setUpviewWithLogin()
                      self.emptywishListView.isHidden = false
                    } else {
                      self.emptywishListView.isHidden = true
                    }
                } else {
                    self.showAlert(message: message)
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
}


extension FavouriteVC {
    open override func awakeFromNib() {
        super.awakeFromNib()
        _setNaviagtionSematic()
    }
}
