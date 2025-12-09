//
//  HomePageViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import CoreLocation
import GoogleMaps
import GooglePlaces
import JXPageControl


class HomePageViewController: UIViewController,UIGestureRecognizerDelegate {
    
    @IBOutlet weak var searchBarNsLayoutTop: NSLayoutConstraint!
    @IBOutlet weak var lblCartCount: MSBLabel!
    @IBOutlet weak var btnCart: UIButton!
    @IBOutlet weak var notificationBtn: UIButton!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var serahcTxfield: UITextField!
    @IBOutlet private weak var micBtn: UIButton!
    @IBOutlet private weak var locationView: UIView!
    @IBOutlet private weak var headerLocationImage: UIImageView!
    @IBOutlet private weak var locationLbl: UILabel!
    @IBOutlet private weak var headerTopView: UIView!
    @IBOutlet private var headerViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var topView: GradientFadeView!
    @IBOutlet weak var locationViewHeightAnchor: NSLayoutConstraint!
    
    
    //MARK:- Variabeles
    private var isLoadingList : Bool = false
    private lazy var viewModel: HomePageViewModel = { [unowned self] in
        return HomePageViewModel(withDelegate: self)
        }()
    lazy private var firebaseTokenUpdateViewModel = { return UserVM() }()
    private var refreshControl: UIRefreshControl?
    private var isHomePageApiInProgress: Bool = false
    weak var timer : Timer?
    var page = 1
    var pageCount = 0
    var locationCallingTime:Date?
    var combineLocation =  NSMutableAttributedString()
    var lastColor: UIColor!

    var isInitialLocationUpdate = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNaviagtionView()
        updateLoadingView(showLoading: false)
        Getlocation.shared.clsre = { location in
            self.fetchAddress(lat: location?.latitude ?? 0.0, long: location?.longitude ?? 0.0)
        }
        _setupNavigationUI()
        
        //MARK: -Present Login Page
        if UserDeafultData.loginToken == nil { //  (UserDeafultData.isLoginSkipped == false || UserDeafultData.isLoginSkipped == nil) &&
            prsentUserAuthPage()
        }
        serahcTxfield.delegate = self
        tableView?.refreshControl = UIRefreshControl()
        tableView!.refreshControl!.addTarget(self, action: #selector(refreshData), for: .valueChanged)
       
         _registerTableViewCells()
        _addObserver()
        _apiCall()
        self.setupControllerUI()
        NotificationCenter.default.addObserver(self, selector: #selector(refershCartCount), name: Notification.Name("RefershcartCount"), object: nil)
    }
    
    @objc private func refershCartCount() {
        if CARTITEMCOUNT.toInt ?? 0 != 0 {
            lblCartCount.isHidden = false
            lblCartCount.backgroundColor = .redThemeColor
            lblCartCount.textColor = .homePageBackgroundColor
            lblCartCount.attributedText =  "\(CARTITEMCOUNT.toInt ?? 0)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 10.0)!)
        } else {
            lblCartCount.isHidden = true
        }
    }

    func isDeviceWithNotch() -> Bool {
        if let window = UIApplication.shared.windows.first {
            return window.safeAreaInsets.top > 20
        }
        return false
    }
    func setupControllerUI(){
        self.view.backgroundColor = .homePageBackgroundColor//.lightGrayColor
        self.tableView.backgroundColor = .clear
    }
    
    private func _setupNaviagtionView() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .appThemeNavigationColor
        appearance.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.headerTextColor]
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.tintColor = .headerTextColor
        navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
    }
    
    private func _addObserver() {
        NotificationCenter.default.addObserver(self, selector: #selector(self._refreshData), name: Notification.Name("refersehApi"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self._refreshData), name: .YKUserSucessLogin, object: nil)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(true)
        if !isHomePageApiInProgress {
          Utils.hideLoading(forTargetVC: self)
        }
        self.navigationController?.navigationBar.isHidden = true
        //_apiCall()
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .darkContent // or .darkContent for black text/icons
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(true)
        
    }

    private func _setupNavigationUI() {
        //Search for brands & Products
        serahcTxfield.attributedPlaceholder = NSAttributedString(
            string: "app_search_for_brands_products".localized,
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.black]
        )
        
        
        if CARTITEMCOUNT.toInt ?? 0 != 0 {
            lblCartCount.isHidden = false
            lblCartCount.backgroundColor = .redThemeColor
            lblCartCount.textColor = .homePageBackgroundColor
            lblCartCount.attributedText =  "\(CARTITEMCOUNT.toInt ?? 0)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 10.0)!)
        } else {
            lblCartCount.isHidden = true
        }
        
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(selectAddress(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        locationView.isUserInteractionEnabled = true
        locationView.addGestureRecognizer(tapGesture)
        locationView.backgroundColor = .lightGrayColor

        if UserDeafultData.isGeoLocationEnable != "1" {
            // Geolocation is disabled
            locationView.isHidden = true
            locationViewHeightAnchor.constant = 0
            locationView.isUserInteractionEnabled = false
//            headerViewHeightAnchor.constant = UIDevice.current.hasNotch ? 110 : 95
        } else {
            // Geolocation is enabled
            locationView.isHidden = false
            locationViewHeightAnchor.constant = 35
            locationView.isUserInteractionEnabled = true
//            headerViewHeightAnchor.constant = UIDevice.current.hasNotch ? 150 : 130
        }
        // Apply layout updates
        view.layoutIfNeeded()
        
    }
    
    private func _apiCall() {
        isHomePageApiInProgress = true
        Utils.showLoading(forTargetVC: self)
        self.timer?.invalidate()
        self.navigationController?.navigationBar.isHidden = true
        _setupNavigationUI()
        Utils.showLoading()
        viewModel.fetchHomePageDetails()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self, name: .YKUserSucessLogin, object: nil)
        NotificationCenter.default.removeObserver(self, name: Notification.Name("refersehApi"), object: nil)
    }
    
    @objc func _refreshData(){
        pageCount = 0
       _apiCall()
    }
    
    @objc func refreshData() {
        pageCount = 0
        tableView?.refreshControl?.endRefreshing()
        _apiCall()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        _setupNavigationUI()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    func updateGuestUserToken() {
        if UserDeafultData.isUpdateFirebaseTokenGuestUser == nil || UserDeafultData.isUpdateFirebaseTokenGuestUser == false {
            updateFirebaseToken()
        }
    }
    
    private func _setupCustomNavigation() {
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        navigationController?.navigationBar.isTranslucent = false
        navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
        navigationController?.navigationBar.barStyle = .default
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.shadowImage = UIImage()
        
        // Create the label
        let label = UILabel()
        label.text = UserDeafultData.geoLocationData?.geoAddress
        label.sizeToFit()
        label.numberOfLines = 1
        label.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        label.textAlignment = NSTextAlignment.center
        label.textColor = .homePageBackgroundColor
        
        // Create the Image
        let imagge = UIImage(named: "heder_location")
        let imageView = UIImageView(image: imagge)
        imageView.frame = CGRect(x: 0, y: 5, width: 24, height: 24)
        imageView.tintColor = .greemTranstationColor
        let titleView = UIStackView(arrangedSubviews: [imageView,label])
        titleView.axis = .horizontal
        titleView.spacing = 2.0
        titleView.distribution = .fill
        navigationItem.titleView = titleView
        
        
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(selectAddress(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        titleView.isUserInteractionEnabled = true
        titleView.addGestureRecognizer(tapGesture)
        
    }
    
    
    private func _setNaviagtionSematic() {
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
            navigationController?.view.semanticContentAttribute = .forceRightToLeft
            navigationController?.navigationBar.semanticContentAttribute = .forceRightToLeft
            UIView.appearance().semanticContentAttribute = .forceRightToLeft
            UISearchBar.appearance().semanticContentAttribute = .forceRightToLeft
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .right

        } else {
            navigationController?.view.semanticContentAttribute = .forceLeftToRight
            navigationController?.navigationBar.semanticContentAttribute = .forceLeftToRight
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
            UISearchBar.appearance().semanticContentAttribute = .forceLeftToRight
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .left

        }
        let langaugeCode: LocalLanguage = UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue ? .arabic : .english
        LocalLanguage.language = langaugeCode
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

    @IBAction func micBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.CategorySearch.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCategoryListVC") as! MainCategoryListVC
        mainCategoryVC.isComingFromMenuScreen = false
        mainCategoryVC.isComingFromSearchScreen = true
        mainCategoryVC.isComingFromHomeScreen = true
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
    }
   
    @IBAction func actionCartBtnPress(_ sender: Any) {
        self.tabBarController?.selectedIndex = 3
        NotificationCenter.default.post(name: .cartTabBarSeleted, object: nil)
    }
    
    @IBAction func actionNotificationBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.Main.instance
        let mainNotificationVC = storyboard.instantiateViewController(withIdentifier: "MainNotificationVC") as! MainNotificationVC
        self.navigationController?.pushViewController(mainNotificationVC, animated: true)
    }
   
    @objc func selectAddress(tapGesture:UITapGestureRecognizer){
        let storyboard = AppStoryboard.Location.instance
        let locationSearchVC = storyboard.instantiateViewController(withIdentifier: "LocationSearchVC") as! LocationSearchVC
        locationSearchVC.modalPresentationStyle = .overCurrentContext
        locationSearchVC.hidesBottomBarWhenPushed = true
        locationSearchVC.delegate = self
        self.navigationController?.pushViewController(locationSearchVC, animated: true)
    }
    
    
    private func _registerTableViewCells() {
        self.tableView.estimatedSectionFooterHeight = 0.0
        self.tableView.estimatedSectionHeaderHeight = 0.0
        self.tableView.sectionFooterHeight = 0.0
        self.tableView.sectionHeaderHeight = 0.0
        if #available(iOS 15.0, *) {
            self.tableView.sectionHeaderTopPadding = 0.0
        } else {
            // Fallback on earlier versions
        }
        //New Xib
        tableView.register(UINib(nibName: "HomeSliderNewTVC", bundle: nil), forCellReuseIdentifier: "HomeSliderNewTVC")
        tableView.register(UINib(nibName: "SliderBannerTVC", bundle: nil), forCellReuseIdentifier: "SliderBannerTVC")
        tableView.register(UINib(nibName: "NewBannerTVC", bundle: nil), forCellReuseIdentifier: "NewBannerTVC")
        tableView.register(UINib(nibName: "ParentCategoryTVC", bundle: nil), forCellReuseIdentifier: "ParentCategoryTVC")
        tableView.register(UINib(nibName: "SummerProductsTVC", bundle: nil), forCellReuseIdentifier: "SummerProductsTVC")
        tableView.register(UINib(nibName: "HomeSliderTableviewCell", bundle: nil), forCellReuseIdentifier: "HomeSliderTableviewCell")
        tableView.register(UINib(nibName: "PartyDressTVC", bundle: nil), forCellReuseIdentifier: "PartyDressTVC")
        tableView.register(UINib(nibName: "PopularShopTVC", bundle: nil), forCellReuseIdentifier: "PopularShopTVC")
        tableView.register(UINib(nibName: "MiddleBannerTVC", bundle: nil), forCellReuseIdentifier: "MiddleBannerTVC")
        tableView.register(UINib(nibName: "PopularProductsTVC", bundle: nil), forCellReuseIdentifier: "PopularProductsTVC")
        tableView.register(UINib(nibName: "TopBrandsTVC", bundle: nil), forCellReuseIdentifier: "TopBrandsTVC")
        tableView.register(UINib(nibName: "FeatureCategoryTVC", bundle: nil), forCellReuseIdentifier: "FeatureCategoryTVC")
        tableView.register(UINib(nibName: "NewBannerCVC", bundle: nil), forCellReuseIdentifier: "NewBannerCVC")
        tableView.register(UINib(nibName: "HomeMediaCollectionTableViewCell", bundle: nil), forCellReuseIdentifier: "HomeMediaCollectionTableViewCell")
        tableView.register(UINib(nibName: "TrendingProductsTableViewCell", bundle: nil), forCellReuseIdentifier: "TrendingProductsTableViewCell")
        tableView.register(UINib(nibName: "FeatureProductsTableViewCell", bundle: nil), forCellReuseIdentifier: "FeatureProductsTableViewCell")
        tableView.register(UINib(nibName: "FeatureCategoryTableViewCell", bundle: nil), forCellReuseIdentifier: "FeatureCategoryTableViewCell")
        tableView.register(UINib(nibName: "FeatureShopTableViewCell", bundle: nil), forCellReuseIdentifier: "FeatureShopTableViewCell")
        tableView.register(UINib(nibName: "BrandsTableViewCell", bundle: nil), forCellReuseIdentifier: "BrandsTableViewCell")
        tableView.register(UINib(nibName: "BlogTableViewCell", bundle: nil), forCellReuseIdentifier: "BlogTableViewCell")
        tableView.register(UINib(nibName: "HomeSponsoredTblViewCell", bundle: nil), forCellReuseIdentifier: "HomeSponsoredTblViewCell")
        tableView.register(UINib(nibName: "HomePageBannerTableViewCell", bundle: nil), forCellReuseIdentifier: "HomePageBannerTableViewCell")
        tableView.register(UINib(nibName: "TestimonialTableViewCell", bundle: nil), forCellReuseIdentifier: "TestimonialTableViewCell")
        tableView.register(UINib(nibName: "HomePageHeaderView", bundle: nil), forCellReuseIdentifier: "HomePageHeaderView")
        tableView.register(UINib(nibName: "PendingOrderReviewTableViewCell", bundle: nil), forCellReuseIdentifier: "PendingOrderReviewTableViewCell")
        tableView.register(UINib(nibName: "FaQTableViewCell", bundle: nil), forCellReuseIdentifier: "FaQTableViewCell")
        tableView.register(UINib(nibName: "NewFeaturedCategoryTVC", bundle: nil), forCellReuseIdentifier: "NewFeaturedCategoryTVC")
        tableView.register(UINib(nibName: "NewProductLayoutTVC", bundle: nil), forCellReuseIdentifier: "NewProductLayoutTVC")
        tableView.register(UINib(nibName: "ReelTableCell", bundle: nil), forCellReuseIdentifier: "ReelTableCell")
    }
    
}

extension HomePageViewController: MainNotificationVCDelegate {
    func refreshNotificationView() {
        if ((Utils.topViewController() as? HomePageViewController) != nil) {
            self._apiCall()
        }
    }
}

//
//MARK:- TableView Delegate Methods

extension HomePageViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        guard let sectionVM = viewModel.homepageCellVms?.collections?[indexPath.section] else { return 0 }
        
        switch sectionVM.collectionLayoutType {
            
        case .newCategory:
            var height = 0
            let brandCount = sectionVM.category?.count ?? 0
            
            if brandCount >= 4 {
                height = 2
            } else {
                height = 1
            }
            let width = (UIScreen.main.bounds.width/2)-20
            height = (height * Int(width)) + 40
            if sectionVM.isCollectionMediaType == "1"{
                return UITableView.automaticDimension
            }else{
                if brandCount == 0{
                    return 0
                }
                return CGFloat(height)
            }
        case .partyDress:
            if sectionVM.isCollectionMediaType == "1"{
                return UITableView.automaticDimension
            }else{
                let category = sectionVM.products?.count ?? 0
                if category == 0{
                    return 0
                }
//                let width = UIScreen.main.bounds.width - (UIScreen.main.bounds.width/3)
//                return width-20//260
                return 370
            }
          
        case .parentCategory:
            if sectionVM.isCollectionMediaType == "1"{
                return UITableView.automaticDimension
            }else{
                let category = sectionVM.category?.count ?? 0
                if category == 0{
                    return 0
                }
                return 140
           //     return 220
            }
            
            
        case .productLayout1,.productLayout3:
            
            if sectionVM.isCollectionMediaType == "1"{
                return UITableView.automaticDimension
            }else{
                let category = sectionVM.products?.count ?? 0
                if category == 0{
                    return 0
                }
                let width = UIScreen.main.bounds.width/2
                return width+60
            }
       
        case .productLayout2:
            if sectionVM.isCollectionMediaType == "1"{
                return UITableView.automaticDimension
            }else{
                let category = sectionVM.products?.count ?? 0
                if category == 0{
                    return 0
                }
                let width = UIScreen.main.bounds.width/3
                return width//width+60
            }
            
        case .categoryLayout1:
            if sectionVM.isCollectionMediaType == "1"{
                return UITableView.automaticDimension
            }else{
                let category = sectionVM.category?.count ?? 0
                if category == 0{
                    return 0
                }
                let width = UIScreen.main.bounds.width/2
                return width+105
            }
            
            
        case  .categoryLayout2 :   //.categoryLayout2
            if sectionVM.isCollectionMediaType == "1"{
                return UITableView.automaticDimension
            }else{
                let category = sectionVM.category?.count ?? 0
                if category == 0{
                    return 0
                }
                let width = UIScreen.main.bounds.width/2
                return width+60
            }
            
        case .shopLayout:
            let category = sectionVM.shop?.count ?? 0
            if category == 0{
                return 0
            }
            if category == 1 {
                return UIScreen.main.bounds.width/2 + 50
            }
            let width = UIScreen.main.bounds.width
//            return width+110
            return width
        case .brandLayout:
            let category = sectionVM.brand?.count ?? 0
            if category == 0{
                return 0
            }
            var height = 0
            let brandCount = sectionVM.brand?.count ?? 0
            if brandCount >= 4 {
                height = 2
            } else {
                height = 1
            }
            let width = UIScreen.main.bounds.width-30
            let newWidth = width/3
            //return width
            height = (height * Int(newWidth-5)) + (height*10)
            return CGFloat(height)
        case .blogLayout:
            return 0
            let category = sectionVM.blogList?.count ?? 0
            if category == 0{
                return 0
            }
            return 320
        case .sponsoredProductLayout,.trendingProduct:
            let category = sectionVM.products?.count ?? 0
            if category == 0{
                return 0
            }
            var height = 0
            var showProductCountInRow = 0
            var brandCount = sectionVM.products?.count ?? 0
            if brandCount > 4{
                brandCount = 4
            }
            if Device.IS_IPHONE {
                showProductCountInRow = 2
            } else {
                showProductCountInRow = 2
            }
            if  (brandCount % showProductCountInRow == 0){
                height = brandCount / showProductCountInRow
            } else {
                height = brandCount / showProductCountInRow + 1
            }
            let width = UIScreen.main.bounds.width/2
            height = (height * Int(width+65)) + 10
            return CGFloat(height)
        case .sponsoredshopLayout:
            let category = sectionVM.shop?.count ?? 0
            if category == 0{
                return 0
            }
           // return 150
            let width = UIScreen.main.bounds.width
//            return width+110
            return width
        case .topBanner,.bottomBanner:
            if (sectionVM.homebanner?.count ?? 0) != 0 {
                return UITableView.automaticDimension
            } else {
                return 0
            }
        case .middleBanner :
            let category = sectionVM.homebanner?.count ?? 0
            if category == 0{
                return 0
            }
            let width = (UIScreen.main.bounds.width/2)-20
            return width/1.778
            
        case .homeSlider:
            let category = sectionVM.homeslides?.count ?? 0
            if category == 0{
                return 0
            }
            if (sectionVM.homeslides?.count ?? 0) != 0 {
               return UITableView.automaticDimension
            } else {
                return 0
            }
        case .HomeSliderNew:
            let category = sectionVM.homeslides?.count ?? 0
            if category == 0{
                return 0
            }
            if (sectionVM.homeslides?.count ?? 0) != 0 {
               return UITableView.automaticDimension
            } else {
                return 0
            }
            
        case .faqLayout:
            return 0
            let category = sectionVM.faqList?.count ?? 0
            if category == 0{
                return 0
            }
            return UITableView.automaticDimension
        case .testmonialLayout:
            return 0
            let category = sectionVM.testmonials?.count ?? 0
            if category == 0{
                return 0
            }
            return 400
        case .pendingReviewlayout:
            
            if (sectionVM.pendingReview?.count ?? 0) > 0 {
                return 150
            } else {
                 return 0
            }
        case .newTopBrand:
            let category = sectionVM.brand?.count ?? 0
            if category == 0{
                return 0
            }
            return 270
        case .aboutUs,.newPredicition1:
           
            return 0
            
        case .silderBaner:
            let category = sectionVM.homebanner?.count ?? 0
            if category == 0{
                return 0
            }
            let width = (UIScreen.main.bounds.width/2)
            return width/3.111

        case .newBaner:
            if (sectionVM.homebanner?.count ?? 0) != 0 {
                return 130
            } else {
                return 0
            }
        case .newProductLayout:
            return 270
        case .newCategoryLayout:
            return 235
        case .dualSquareBanner:
            let category = sectionVM.homebanner?.count ?? 0
            if category == 0{
                return 0
            }
            let width = (UIScreen.main.bounds.width/2)-20
            return width
        case .reelCollectionLayout:
            return 210
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        guard let sectionVM = viewModel.homepageCellVms?.collections?[section] else { return .leastNonzeroMagnitude }
        
        switch sectionVM.collectionLayoutType {
        case .partyDress:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.products?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .trendingProduct:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.products?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .parentCategory:
            return 10
           
        case .productLayout1:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.products?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .productLayout2:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.products?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .productLayout3:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.products?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .categoryLayout1:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.category?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .categoryLayout2:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.category?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case.newCategory:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.category?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .shopLayout,.sponsoredshopLayout:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.shop?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .sponsoredProductLayout:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.products?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .brandLayout,.newTopBrand:
            if sectionVM.isCollectionMediaType == "1"{
                return .leastNonzeroMagnitude
            }else{
                let category = sectionVM.brand?.count ?? 0
                if category == 0{
                    return .leastNonzeroMagnitude
                }
                return 60
            }
        case .topBanner,.middleBanner,.bottomBanner,.silderBaner:
            let category = sectionVM.homebanner?.count ?? 0
            if category == 0{
                return .leastNonzeroMagnitude
            }
            return 10
            
        case .faqLayout,.testmonialLayout,.blogLayout:
            return .leastNonzeroMagnitude
        case .pendingReviewlayout:
            if (sectionVM.pendingReview?.count ?? 0) > 0 {
                return 60
            } else {
                 return .leastNonzeroMagnitude
            }
        case .aboutUs,.newPredicition1,.homeSlider,.HomeSliderNew:
            return .leastNonzeroMagnitude
        case .newBaner:
            return .leastNonzeroMagnitude
            
        case .newProductLayout:
            return 60
        case .newCategoryLayout:
            return 90
        case .dualSquareBanner:
            return 10
        case .reelCollectionLayout:
            return 60
        }
    }
    
}

//MARK:- TableView DataSource Method

extension HomePageViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.homepageCellVms?.collections?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard let sectionVM = viewModel.homepageCellVms?.collections?[section] else { return nil }
        let headerViewCell = tableView.dequeueReusableCell(withIdentifier: "HomePageHeaderView") as! HomePageHeaderView
        headerViewCell.headerLbl.text = sectionVM.collectionName
        headerViewCell.viewAllBtn.tag = section
        headerViewCell.viewAllBtn.addTarget(self,action:#selector(buttonClicked),for:.touchUpInside)
        headerViewCell.headerLbl.isHidden = false
        // Define a set of all invisible characters you want to treat as "empty"
        let invisibleCharacters: Set<Character> = [" ", "\t", "\n", "\r", "\u{00A0}", "\u{200B}", "\u{2800}", "\u{FEFF}"]
        headerViewCell.separatorView.isHidden = sectionVM.collectionName?.filter { !invisibleCharacters.contains($0) }.isEmpty ?? false
        headerViewCell.separatorView.layer.cornerRadius = 1
        headerViewCell.viewAllBtn.isHidden = true
        headerViewCell.featuredBG.isHidden = true
        switch sectionVM.collectionLayoutType {
            
        case .productLayout1, .productLayout2,.productLayout3, .categoryLayout1:
            headerViewCell.setupView(isCollectionMediaType: sectionVM.isCollectionMediaType ?? "0")
        case .blogLayout, .sponsoredProductLayout,.brandLayout, .faqLayout, .testmonialLayout,.partyDress,.newTopBrand,.newCategory,.trendingProduct:
            headerViewCell.viewAllBtn.isHidden = false
        case .categoryLayout2:
            headerViewCell.headerLbl.isHidden  = true
            headerViewCell.separatorView.isHidden = true
        case .newProductLayout:
            headerViewCell.headerLbl.isHidden  = false
            headerViewCell.separatorView.isHidden = false
            headerViewCell.viewAllBtn.isHidden = false
        case .newCategoryLayout:
            headerViewCell.headerLbl.isHidden  = false
            headerViewCell.separatorView.isHidden = false
            headerViewCell.viewAllBtn.isHidden = false
            headerViewCell.featuredBG.isHidden = false
        case .parentCategory:
            headerViewCell.headerLbl.isHidden  = true
            headerViewCell.separatorView.isHidden = true
        case .dualSquareBanner:
            headerViewCell.headerLbl.isHidden  = true
            headerViewCell.separatorView.isHidden = true
        case .shopLayout:
            headerViewCell.viewAllBtn.isHidden = false
            headerViewCell.viewBackground.backgroundColor = .appShopColor//hexStringToUIColor(hex: "E4F0F9")
        case .topBanner, .middleBanner, .bottomBanner,.silderBaner:
            return nil
        case .reelCollectionLayout:
            headerViewCell.viewAllBtn.isHidden = false
        default:
            headerViewCell.viewAllBtn.isHidden = true
        }
        
        switch sectionVM.collectionLayoutType {
        case .shopLayout,.sponsoredshopLayout:
            headerViewCell.viewAllBtn.backgroundColor = UIColor.white
            headerViewCell.topWhiteView.isHidden = false
        case .newCategoryLayout:
            headerViewCell.topWhiteView.isHidden = true
            headerViewCell.headerLbl.isHidden  = false
            headerViewCell.separatorView.isHidden = true
            headerViewCell.viewAllBtn.isHidden = false
            headerViewCell.featuredBG.isHidden = false
            headerViewCell.viewBackground.backgroundColor = .clear//.lightGrayColor
            headerViewCell.contentView.backgroundColor = .clear
        case .newProductLayout:
            headerViewCell.topWhiteView.isHidden = true
            headerViewCell.viewBackground.backgroundColor = .healthBeautyLightColor
            headerViewCell.contentView.backgroundColor = .healthBeautyLightColor
        default:
            headerViewCell.topWhiteView.isHidden = true
            headerViewCell.viewAllBtn.backgroundColor = UIColor.systemGray6
            headerViewCell.viewBackground.backgroundColor = .homePageBackgroundColor//.lightGrayColor
        }
        
        return headerViewCell.contentView
        
    }
    
    @objc func buttonClicked(sender:UIButton)
    {
        let sectionVM = viewModel.homepageCellVms?.collections?[sender.tag]
        guard let collectionLayoutType = sectionVM?.collectionLayoutType else { return }
        
        switch collectionLayoutType {
            
        case .productLayout1, .productLayout2,.productLayout3,.partyDress,.trendingProduct,.newProductLayout:
            if sectionVM?.isCollectionMediaType != "1" {
                if let sectionVMdata = sectionVM,
                   let collectionLinkURL = sectionVMdata.collections?.collection_link_url,
                   !collectionLinkURL.isEmpty
                {
                    if sectionVMdata.collections?.collection_url_type == "1" {
                        if let url = URL(string: collectionLinkURL), UIApplication.shared.canOpenURL(url) {
                            UIApplication.shared.open(url)
                        }
                    }
                    else if sectionVMdata.collections?.collection_url_type == "2" {
                        Utils.topViewController()?.handleShopDetailsPage(
                            shopId: collectionLinkURL,
                            shopName: sectionVMdata.collections?.collection_url_title ?? ""
                        )
                    }
                    else if sectionVMdata.collections?.collection_url_type == "3" {
                        Utils.topViewController()?.openProductDetailPage(
                            productId: collectionLinkURL,
                            productName: sectionVMdata.collections?.collection_url_title ?? "",
                            delegate: nil,
                            homeProductModel: nil
                        )
                    }
                    else if sectionVMdata.collections?.collection_url_type == "4" {
                        Utils.topViewController()?.openAllProductListPage(
                            type: .categoryList,
                            id: collectionLinkURL,
                            title: sectionVMdata.collections?.collection_url_title ?? ""
                        )
                    }
                    else if sectionVMdata.collections?.collection_url_type == "5" {
                        Utils.topViewController()?.openAllProductListPage(
                            type: .brandList,
                            id: collectionLinkURL,
                            title: sectionVMdata.collections?.collection_url_title ?? ""
                        )
                    }
                    return
                }
                else {
                    // ✅ Agar koi valid URL nahi mila toh direct ProductLayoutCollectionVC open hoga
                    let storyboard = AppStoryboard.HomeCollection.instance
                    let productCollectionVC = storyboard.instantiateViewController(withIdentifier: "ProductLayoutCollectionVC") as! ProductLayoutCollectionVC
                    productCollectionVC.homeSectionType = collectionLayoutType
                    productCollectionVC.homeSelectedSection = sender.tag
                    productCollectionVC.delegate = self
                    productCollectionVC.homeCollectionModel = sectionVM?.products
                    productCollectionVC.hidesBottomBarWhenPushed = true
                    productCollectionVC.collectionId = sectionVM?.collectionId ?? ""
                    productCollectionVC.collectionName = sectionVM?.collectionName ?? ""
                    self.navigationController?.pushViewController(productCollectionVC, animated: true)
                }
            }
                
        case .categoryLayout1, .categoryLayout2,.newCategory,.parentCategory,.newCategoryLayout:
            if let sectionVMdata = sectionVM,
               let collectionLinkURL = sectionVMdata.collections?.collection_link_url,
               !collectionLinkURL.isEmpty
            {
                
                if sectionVMdata.collections?.collection_url_type == "1" {
                    if let url = URL(string: collectionLinkURL), UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url)
                    }
                }
                else if sectionVMdata.collections?.collection_url_type == "2" {
                    Utils.topViewController()?.handleShopDetailsPage(
                        shopId: collectionLinkURL,
                        shopName: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "3" {
                    Utils.topViewController()?.openProductDetailPage(
                        productId: collectionLinkURL,
                        productName: sectionVMdata.collections?.collection_url_title ?? "",
                        delegate: nil,
                        homeProductModel: nil
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "4" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .categoryList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "5" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .brandList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                return
            }else{
                let storyboard = AppStoryboard.ShowCategory.instance
                let categoryVC = storyboard.instantiateViewController(withIdentifier: "PopularCategoriesVC") as! PopularCategoriesVC
                categoryVC.hidesBottomBarWhenPushed = true
                categoryVC.categoryname = sectionVM?.collectionName ?? ""
                categoryVC.categoryId = sectionVM?.collectionId ?? ""
                self.navigationController?.pushViewController(categoryVC, animated: true)
            }
            case .shopLayout:
            if let sectionVMdata = sectionVM,
               let collectionLinkURL = sectionVMdata.collections?.collection_link_url,
               !collectionLinkURL.isEmpty
            {
            
                if sectionVMdata.collections?.collection_url_type == "1" {
                    if let url = URL(string: collectionLinkURL), UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url)
                    }
                }
                else if sectionVMdata.collections?.collection_url_type == "2" {
                    Utils.topViewController()?.handleShopDetailsPage(
                        shopId: collectionLinkURL,
                        shopName: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "3" {
                    Utils.topViewController()?.openProductDetailPage(
                        productId: collectionLinkURL,
                        productName: sectionVMdata.collections?.collection_url_title ?? "",
                        delegate: nil,
                        homeProductModel: nil
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "4" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .categoryList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "5" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .brandList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                return
            }else {
                let storyboard = AppStoryboard.CategorySearch.instance
                let shopCollectionVC = storyboard.instantiateViewController(withIdentifier: "ShopCollectionVC") as! ShopCollectionVC
                shopCollectionVC.isCollectionTypeShop = true
                shopCollectionVC.isFromHome = true
                shopCollectionVC.headerText = sectionVM?.collectionName ?? ""
                shopCollectionVC.collectionID = sectionVM?.collectionId ?? ""
                self.navigationController?.pushViewController(shopCollectionVC, animated: true)
            }
        case .faqLayout:
            if let sectionVMdata = sectionVM,
               let collectionLinkURL = sectionVMdata.collections?.collection_link_url,
               !collectionLinkURL.isEmpty
            {
                
                if sectionVMdata.collections?.collection_url_type == "1" {
                    if let url = URL(string: collectionLinkURL), UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url)
                    }
                }
                else if sectionVMdata.collections?.collection_url_type == "2" {
                    Utils.topViewController()?.handleShopDetailsPage(
                        shopId: collectionLinkURL,
                        shopName: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "3" {
                    Utils.topViewController()?.openProductDetailPage(
                        productId: collectionLinkURL,
                        productName: sectionVMdata.collections?.collection_url_title ?? "",
                        delegate: nil,
                        homeProductModel: nil
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "4" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .categoryList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "5" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .brandList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                return
            }else {
                let storyboard = AppStoryboard.FaQModule.instance
                let faQVC = storyboard.instantiateViewController(withIdentifier: "FaQViewController") as! FaQViewController
                faQVC.hidesBottomBarWhenPushed = true
                self.navigationController?.pushViewController(faQVC, animated: true)
            }
            
        case .brandLayout,.newTopBrand:
            if let sectionVMdata = sectionVM,
                let collectionLinkURL = sectionVMdata.collections?.collection_link_url,
                !collectionLinkURL.isEmpty
            {
                
                if sectionVMdata.collections?.collection_url_type == "1" {
                    if let url = URL(string: collectionLinkURL), UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url)
                    }
                }
                else if sectionVMdata.collections?.collection_url_type == "2" {
                    Utils.topViewController()?.handleShopDetailsPage(
                        shopId: collectionLinkURL,
                        shopName: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "3" {
                    Utils.topViewController()?.openProductDetailPage(
                        productId: collectionLinkURL,
                        productName: sectionVMdata.collections?.collection_url_title ?? "",
                        delegate: nil,
                        homeProductModel: nil
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "4" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .categoryList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "5" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .brandList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                return
            }else {
                
                
                let storyboard = AppStoryboard.Main.instance
                let brandListVC = storyboard.instantiateViewController(withIdentifier: "BrandListVC") as! BrandListVC
                brandListVC.hidesBottomBarWhenPushed = true
                brandListVC.collectionID = sectionVM?.collectionId ?? ""
                brandListVC.comeTohomeBrandList = true
                brandListVC.isCollectionTypeBrands = true
                self.navigationController?.pushViewController(brandListVC, animated: true)
            }
        case .blogLayout:
            if let sectionVMdata = sectionVM,
                let collectionLinkURL = sectionVMdata.collections?.collection_link_url,
                !collectionLinkURL.isEmpty
            {
                
                if sectionVMdata.collections?.collection_url_type == "1" {
                    if let url = URL(string: collectionLinkURL), UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url)
                    }
                }
                else if sectionVMdata.collections?.collection_url_type == "2" {
                    Utils.topViewController()?.handleShopDetailsPage(
                        shopId: collectionLinkURL,
                        shopName: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "3" {
                    Utils.topViewController()?.openProductDetailPage(
                        productId: collectionLinkURL,
                        productName: sectionVMdata.collections?.collection_url_title ?? "",
                        delegate: nil,
                        homeProductModel: nil
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "4" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .categoryList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "5" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .brandList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                return
            }else {
                let storyboard = AppStoryboard.Main.instance
                let blogListVC = storyboard.instantiateViewController(withIdentifier: "BlogListVC") as! BlogListVC
                blogListVC.hidesBottomBarWhenPushed = true
                blogListVC.collectionName = sectionVM?.collectionName ?? ""
                self.navigationController?.pushViewController(blogListVC, animated: true)
            }
        case .sponsoredProductLayout:
            if let sectionVMdata = sectionVM,
               let collectionLinkURL = sectionVMdata.collections?.collection_link_url,
               !collectionLinkURL.isEmpty
            {
                
                if sectionVMdata.collections?.collection_url_type == "1" {
                    if let url = URL(string: collectionLinkURL), UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url)
                    }
                }
                else if sectionVMdata.collections?.collection_url_type == "2" {
                    Utils.topViewController()?.handleShopDetailsPage(
                        shopId: collectionLinkURL,
                        shopName: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "3" {
                    Utils.topViewController()?.openProductDetailPage(
                        productId: collectionLinkURL,
                        productName: sectionVMdata.collections?.collection_url_title ?? "",
                        delegate: nil,
                        homeProductModel: nil
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "4" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .categoryList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                else if sectionVMdata.collections?.collection_url_type == "5" {
                    Utils.topViewController()?.openAllProductListPage(
                        type: .brandList,
                        id: collectionLinkURL,
                        title: sectionVMdata.collections?.collection_url_title ?? ""
                    )
                }
                return
            }else {

                let storyboard = AppStoryboard.HomeCollection.instance
                let sponsProductVC = storyboard.instantiateViewController(withIdentifier: "SponsProductListViewController") as! SponsProductListViewController
                sponsProductVC.collectionName = sectionVM?.collectionName ?? ""
                sponsProductVC.hidesBottomBarWhenPushed = true
                sponsProductVC.isFromSponseredProduct = true
                self.navigationController?.pushViewController(sponsProductVC, animated: true)
            }
        case .sponsoredshopLayout:
            break
        case .topBanner, .middleBanner,.silderBaner,.bottomBanner:
            break
        case .testmonialLayout:
            break
        case .pendingReviewlayout,.aboutUs,.newPredicition1,.homeSlider,.HomeSliderNew:
            break
        case .newBaner:
            break
        case .dualSquareBanner:
            break
        
        case .reelCollectionLayout:
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let vc = storyboard.instantiateViewController(withIdentifier: "ReelViewcontroller") as? ReelViewcontroller {
                let collection = viewModel.homepageCellVms?.collections?[sender.tag]
                vc.headerName = collection?.collectionName ?? ""
                var productCellData = [ProductCellData]()
                var productIDs = [String]()
                collection?.products?.enumerated().forEach { (index,product) in
                    if index == 0 {
                        let productData = ProductCellData(productId: product.productModel?.selprod_id ?? "",productBrandName: product.productModel?.brand_name ?? "", productBrandId: product.productModel?.brand_id ?? "", productPrice: product.productModel?.selprod_price ?? "", productName: product.productModel?.product_name ?? "", productImageURL: product.productImage ?? "", shopId: product.productModel?.shop_id ?? "", shopName: product.productModel?.shop_name ?? "", shopImage: "", productVideoUrl: (product.productModel?.product_video_url!)!,shopLogoURL: product.productModel?.shop_logo_url,inStock: product.productModel?.in_stock ?? "0",selprod_id: product.productModel?.selprod_id ?? "0",selprod_min_order_qty: product.productModel?.selprod_min_order_qty ?? "0",selprod_user_id: product.productModel?.selprod_user_id ?? "0",product_seller_id: product.productModel?.product_seller_id ?? "0",productURL: product.productModel?.productUrl ?? "" )
                        productCellData.append(productData)
                    }
//                    else {
                        productIDs.append(product.productModel?.product_id ?? "")
//                    }
                }
                vc.finalProducts = productCellData
                let resultProductIds = productIDs.joined(separator: ",")
                vc.productIds = "[\(resultProductIds)]"
                Utils.topViewController()?.navigationController?.pushViewController(vc, animated: true)
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let sectionVM = viewModel.homepageCellVms?.collections?[indexPath.section] else { return UITableViewCell() }
        
        switch sectionVM.collectionLayoutType {
            
        case .productLayout1, .productLayout3:
            if sectionVM.isCollectionMediaType != "1" {
                let cell = tableView.dequeueReusableCell(withIdentifier: "TrendingProductsTableViewCell", for: indexPath) as! TrendingProductsTableViewCell
                cell.productDetailDelegate = self
                cell.setupView(model: sectionVM,_cartItemCount: viewModel.homeDetails?.cartItemsCount ?? "0")
                cell.selectionStyle = .none
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeMediaCollectionTableViewCell", for: indexPath) as! HomeMediaCollectionTableViewCell
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            }
        case .newProductLayout:
            if sectionVM.isCollectionMediaType != "1" {
                let cell = tableView.dequeueReusableCell(withIdentifier: "NewProductLayoutTVC", for: indexPath) as! NewProductLayoutTVC
//                cell.productDetailDelegate = self
                cell.setupView(model: sectionVM)
                cell.selectionStyle = .none
//                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeMediaCollectionTableViewCell", for: indexPath) as! HomeMediaCollectionTableViewCell
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            }

            
            
        case .partyDress:
            if sectionVM.isCollectionMediaType != "1" {
                let cell = tableView.dequeueReusableCell(withIdentifier: "PartyDressTVC", for: indexPath) as! PartyDressTVC
                cell.productDetailDelegate = self
                cell.setupView(model: sectionVM)
                cell.selectionStyle = .none
//                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeMediaCollectionTableViewCell", for: indexPath) as! HomeMediaCollectionTableViewCell
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            }
            
        case .productLayout2:
            if sectionVM.isCollectionMediaType != "1" {
                let cell = tableView.dequeueReusableCell(withIdentifier: "FeatureProductsTableViewCell", for: indexPath) as! FeatureProductsTableViewCell
                cell.productDetailDelegate = self
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeMediaCollectionTableViewCell", for: indexPath) as! HomeMediaCollectionTableViewCell
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            }

        case .newCategory :
            if sectionVM.isCollectionMediaType != "1" {
                let cell = tableView.dequeueReusableCell(withIdentifier: "FeatureCategoryTVC", for: indexPath) as! FeatureCategoryTVC
                cell.selectionStyle = .none
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeMediaCollectionTableViewCell", for: indexPath) as! HomeMediaCollectionTableViewCell
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            }
        case .newTopBrand :
               let cell = tableView.dequeueReusableCell(withIdentifier: "TopBrandsTVC", for: indexPath) as! TopBrandsTVC
            cell.setupView(model: sectionVM)
            cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
            return cell
        case .categoryLayout2, .categoryLayout1: //.categoryLayout2
                if sectionVM.isCollectionMediaType != "1" {
                    let cell = tableView.dequeueReusableCell(withIdentifier: "PopularProductsTVC", for: indexPath) as! PopularProductsTVC
                    cell.setupView(model: sectionVM)
                    cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                    return cell
                } else {
                    let cell = tableView.dequeueReusableCell(withIdentifier: "HomeMediaCollectionTableViewCell", for: indexPath) as! HomeMediaCollectionTableViewCell
                    cell.setupView(model: sectionVM)
                    cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                    return cell
            }
        case .newCategoryLayout:
            if sectionVM.isCollectionMediaType != "1" {
                let cell = tableView.dequeueReusableCell(withIdentifier: "NewFeaturedCategoryTVC", for: indexPath) as! NewFeaturedCategoryTVC
                cell.selectionStyle = .none
                cell.setupView(model: sectionVM)
                return cell
                
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeMediaCollectionTableViewCell", for: indexPath) as! HomeMediaCollectionTableViewCell
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            }

        case .parentCategory :
            if sectionVM.isCollectionMediaType != "1" {
                let cell = tableView.dequeueReusableCell(withIdentifier: "ParentCategoryTVC", for: indexPath) as! ParentCategoryTVC
                cell.selectionStyle = .none
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
                
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeMediaCollectionTableViewCell", for: indexPath) as! HomeMediaCollectionTableViewCell
                cell.setupView(model: sectionVM)
                cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
                return cell
            }
        case .shopLayout:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PopularShopTVC", for: indexPath) as! PopularShopTVC
            cell.setupView(model: sectionVM, type: .shopLayout)
             cell.selectionStyle = .none
            cell.contentView.backgroundColor = .appShopColor//hexStringToUIColor(hex: "E4F0F9")
            return cell
        
        case .brandLayout:
            let cell = tableView.dequeueReusableCell(withIdentifier: "BrandsTableViewCell", for: indexPath) as! BrandsTableViewCell
            cell.setupView(model: sectionVM)
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
            return cell
       
        case .blogLayout:
            let cell = tableView.dequeueReusableCell(withIdentifier: "BlogTableViewCell", for: indexPath) as! BlogTableViewCell
            cell.setupView(model: sectionVM)
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
            return cell
       
        case .sponsoredProductLayout:
           
            let cell = tableView.dequeueReusableCell(withIdentifier: "SummerProductsTVC", for: indexPath) as! SummerProductsTVC
            cell.productDetailDelegate = self
            cell.selectionStyle = .none
            cell.setupView(model: sectionVM, type: .sponsoredProductLayout)
            cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
            return cell
        
        case .sponsoredshopLayout:
             let cell = tableView.dequeueReusableCell(withIdentifier: "PopularShopTVC", for: indexPath) as! PopularShopTVC
            cell.setupView(model: sectionVM, type: .sponsoredshopLayout)
             cell.selectionStyle = .none
            cell.contentView.backgroundColor = .appBaggroundColor//hexStringToUIColor(hex: "E4F0F9")
            return cell
       
        case .topBanner, .bottomBanner:
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomePageBannerTableViewCell", for: indexPath) as! HomePageBannerTableViewCell
            cell.setupView(model: sectionVM)
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
            return cell
            
        case  .middleBanner:
            let cell = tableView.dequeueReusableCell(withIdentifier: "MiddleBannerTVC", for: indexPath) as! MiddleBannerTVC

            cell.setupView(model: sectionVM)
            cell.aspectFill = true
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
            return cell
            
        case  .newBaner:
            let cell = tableView.dequeueReusableCell(withIdentifier: "NewBannerTVC", for: indexPath) as! NewBannerTVC

            cell.setupView(model: sectionVM)
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
            return cell
        case  .silderBaner:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SliderBannerTVC", for: indexPath) as! SliderBannerTVC
             cell.setupView(model: sectionVM)
             cell.selectionStyle = .none
             cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
             return cell
            
        case .homeSlider:
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomeSliderTableviewCell", for: indexPath) as! HomeSliderTableviewCell
            cell.setupView(model: sectionVM,section: indexPath.section)
            cell.passColor = { color in
                DispatchQueue.main.async {
                    if !(tableView.frame.size.height + tableView.contentOffset.y > 1000) && indexPath.section == 0 {
                        if let topCell = tableView.cellForRow(at: IndexPath(row: 0, section: 0)) as? HomeSliderTableviewCell {
                            let imageIndex = topCell.getCurrentVisibleIndex()
                            if let cell = topCell.sliderCollectionView.cellForItem(at: IndexPath(item: imageIndex, section: 0)) as? HomeSliderCollectionViewCell {
                                
                                if let dominant = cell.bannerImageView.image?.extractDominantColor() {
                                    self.topView.topColor = dominant
                                }
                            }
                        }
                    }
                }
            }
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .clear
            return cell
        case .HomeSliderNew:
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomeSliderNewTVC", for: indexPath) as! HomeSliderNewTVC
            cell.setupView(model: sectionVM)
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .homePageBackgroundColor
            return cell
        case .faqLayout:
            let cell = tableView.dequeueReusableCell(withIdentifier: "FaQTableViewCell", for: indexPath) as! FaQTableViewCell
            cell.frame = tableView.bounds
            cell.layoutIfNeeded()
            cell.setupView(model: sectionVM)
            cell.selectionStyle = .none
            cell.collectionView.reloadData()
            cell.collectionViewHeightAnchor.constant = cell.collectionView.collectionViewLayout.collectionViewContentSize.height
            cell.contentView.backgroundColor = .homePageBackgroundColor
            return cell
        
        case .testmonialLayout:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TestimonialTableViewCell", for: indexPath) as! TestimonialTableViewCell
            cell.setupView(model: sectionVM)
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .homePageBackgroundColor
            return cell
       
        case .pendingReviewlayout:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PendingOrderReviewTableViewCell", for: indexPath) as! PendingOrderReviewTableViewCell
            cell.setupView(model: sectionVM)
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .homePageBackgroundColor
            return cell
        case .trendingProduct:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SummerProductsTVC", for: indexPath) as! SummerProductsTVC
            cell.productDetailDelegate = self
            cell.selectionStyle = .none
            cell.setupView(model: sectionVM, type: .trendingProduct)
            cell.contentView.backgroundColor = .homePageBackgroundColor
            if let layout = cell.collectionVw.collectionViewLayout as? UICollectionViewFlowLayout{
                layout.scrollDirection = .vertical
            }
            return cell
        case .dualSquareBanner:
            let cell = tableView.dequeueReusableCell(withIdentifier: "MiddleBannerTVC", for: indexPath) as! MiddleBannerTVC

            cell.setupView(model: sectionVM)
            cell.aspectFill = false
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .homePageBackgroundColor//.lightGrayColor
            return cell
        case .reelCollectionLayout:
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "ReelTableCell", for: indexPath) as! ReelTableCell
            cell.setupCell(sectionVM: sectionVM)
            return cell
        default:
            return UITableViewCell()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
          guard let sectionVM = viewModel.homepageCellVms?.collections?[indexPath.section] else { return }
        
        switch sectionVM.collectionLayoutType {
            
        case .productLayout1,.productLayout2, .productLayout3,.partyDress,.newProductLayout:
           let storyboard = AppStoryboard.HomeCollection.instance
            let productCollectionVC = storyboard.instantiateViewController(withIdentifier: "ProductLayoutCollectionVC") as! ProductLayoutCollectionVC
            productCollectionVC.homeSectionType = sectionVM.collectionLayoutType
            productCollectionVC.homeSelectedSection = indexPath.section
            productCollectionVC.delegate = self
            productCollectionVC.hidesBottomBarWhenPushed = true
           productCollectionVC.collectionId = sectionVM.collectionId ?? ""
           productCollectionVC.collectionName = sectionVM.collectionName ?? ""
            self.navigationController?.pushViewController(productCollectionVC, animated: true)
       
        case .categoryLayout1, .categoryLayout2,.newCategory,.parentCategory,.newCategoryLayout:
            if sectionVM.isCollectionMediaType == "1" {
                let storyboard = AppStoryboard.ShowCategory.instance
                let categoryVC = storyboard.instantiateViewController(withIdentifier: "PopularCategoriesVC") as! PopularCategoriesVC
                categoryVC.hidesBottomBarWhenPushed = true
                categoryVC.categoryname = sectionVM.collectionName ?? ""
                categoryVC.categoryId = sectionVM.collectionId ?? ""
                self.navigationController?.pushViewController(categoryVC, animated: true)
               
            }
            
        default:
            break
        }
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let scrollThreshold: CGFloat = 1000
        let currentOffset = scrollView.contentOffset.y + scrollView.frame.size.height
        if ((currentOffset > scrollView.contentSize.height) && !isLoadingList){
            
            if self.viewModel.homeDetails?.collections?.count ?? 0 <= 1{
                return
            }
            if self.viewModel.controller.page > pageCount  {
                return
            } else {
                isLoadingList = true
                self.view.isUserInteractionEnabled = false
                self.updateLoadingView(showLoading: true)
              
                viewModel.fetchNextPageFavouriteProducts()
               
            }
        }

        if currentOffset > scrollThreshold {
            if self.topView.topColor != .white {
                self.lastColor = self.topView.topColor
                self.topView.topColor = .white
            }
        } else {
            if let lastColor = self.lastColor, self.topView.topColor == .white {
                self.topView.topColor = lastColor
            }
            if let topCell = tableView.cellForRow(at: IndexPath(row: 0, section: 0)) as? HomeSliderTableviewCell {
                let imageIndex = topCell.getCurrentVisibleIndex()
                topCell.pageControlView.currentPage = imageIndex
                if let cell = topCell.sliderCollectionView.cellForItem(at: IndexPath(item: imageIndex, section: 0)) as? HomeSliderCollectionViewCell {
                    if let dominant = cell.bannerImageView.image?.extractDominantColor() {
                        self.topView.topColor = dominant
                    }
                }
            }
        }
    }
    
//    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
//        if (scrollView.contentOffset.y + scrollView.frame.size.height) > 1000 {
//           NotificationCenter.default.post(name: NSNotification.Name("DisableScroll"), object: nil)
//       }
//       else if (scrollView.contentOffset.y + scrollView.frame.size.height) < 1000 {
//           NotificationCenter.default.post(name: NSNotification.Name("EnableScroll"), object: nil)
//       }
//    }
}

extension HomePageViewController : NewProductDetailPageVCDelegate {
   
    func refreshWishlistView() {
        self.tableView.reloadData()
    }
}

extension HomePageViewController : ProductLayoutCollectionVCDelegate {
    func refreshHomeView(sectionType: CollectionType, selectedSection: Int, productId: String, isAddedInWishlist: String, favId: String?) {
        let sectionVM = viewModel.homepageCellVms?.collections?[selectedSection]
        switch sectionVM?.collectionLayoutType {
        case .productLayout1, .productLayout2, .productLayout3:
            if let index = viewModel.homepageCellVms?.collections?[selectedSection].products?.firstIndex(where: {$0.productModel?.selprod_id == productId}) {
                if favId != nil {
                    viewModel.homepageCellVms?.collections?[selectedSection].products?[index].favouriteId = favId
                }else {
                    viewModel.homepageCellVms?.collections?[selectedSection].products?[index].isWishList = isAddedInWishlist
                }
                self.tableView.reloadSections(IndexSet.init(integer: selectedSection), with: .automatic)
            }
        default:
            break
        }
    }
}

//MARK:- Manager Delegate Method

extension HomePageViewController: HomePageViewModelDelegate {
    func fetchHomePageDetails(_viewModel: HomePageViewModel, didFetchHomePageDetailsSucessfully message: String) {
        
        self.view.isUserInteractionEnabled = true
        print(message)
        print(_viewModel.homepageCellVms?.collections?.count ?? 0)
        isHomePageApiInProgress = false
        UserDeafultData.isupdatingLocation = false
        Utils.hideLoading(forTargetVC: self)
        Utils.hideLoading()
     //   pageControl.isHidden = false
       // setupbannerView(slideList :viewModel.homepageCellVms?.homeslides ?? [])
        self._setupNavigationUI()
        //combineLocation = NSMutableAttributedString()
        if pageCount == 0 {
            combineLocation = NSMutableAttributedString()
            pageCount = self.viewModel.homeDetails?.pageCount?.toInt ?? 0
            
            if UserDeafultData.loginToken != nil {
                let userName = "Deliver to \( UserDeafultData.Username ?? "") ".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.gray)
                combineLocation.append(userName)
                let location =  (UserDeafultData.geoLocationData?.geoAddress ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 13.0)!).addForgroundColor(.black)
                combineLocation.append(location)
                locationLbl.attributedText = self.combineLocation
            } else {
                let userName = "Deliver to ".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.gray)
                combineLocation.append(userName)
                let location =  (UserDeafultData.geoLocationData?.geoAddress ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 13.0)!).addForgroundColor(.black)
                combineLocation.append(location)
                locationLbl.attributedText = self.combineLocation
            }
            
            
        }
        self.updateLoadingView(showLoading: false)
        self.tableView.reloadData()
        self.tableView.layoutIfNeeded()
        updateGuestUserToken()
    }
    
    func fetchHomePageDetails(_viewModel: HomePageViewModel, didGetError error: YKApiError) {
        DispatchQueue.main.async {
            self.isHomePageApiInProgress = false
            self.view.isUserInteractionEnabled = true
            Utils.hideLoading(forTargetVC: self)
            Utils.hideLoading()
            self.updateLoadingView(showLoading: false)
            switch error {
            case .unauthorized:
                UserDeafultData.loginToken = nil
                self.prsentUserLoginPage()
            default:
                self.showToast(withMessage: error.localizedDescription)
            }
        }
    }
}


extension HomePageViewController: UITextFieldDelegate {
   
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        let storyboard = AppStoryboard.CategorySearch.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCategoryListVC") as! MainCategoryListVC
        mainCategoryVC.isComingFromMenuScreen = false
        mainCategoryVC.isComingFromSearchScreen = true
        mainCategoryVC.isComingFromHomeScreen = false
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
        
        return false
    }
}

//MARK:- Location Delegate Methods

extension HomePageViewController: locationsDelegate {
    func locationError(errorNumber: Int, ErrorDiscription: String) {
       print(errorNumber)
    }
    
    func updatedLocation(userCurrentLocation: CLLocationCoordinate2D, userStartLocation: CLLocationCoordinate2D) {
        fetchAddress(lat: userStartLocation.latitude, long: userStartLocation.longitude)
    }
    
    
}

extension HomePageViewController {
    private func fetchAddress(lat: CLLocationDegrees,long: CLLocationDegrees) {
        // navigationItem.rightBarButtonItem = nil
        Getlocation.shared.stopUpdateLocations()
        if !isHomePageApiInProgress{
            isHomePageApiInProgress = true
            Getlocation.getReverseGeocodeAddress(lat: lat, long: long) { [weak self] (address) in
                print(address)
                self?.pageCount = 0
                 self?._apiCall()
            }
        }
    }
}

extension HomePageViewController: UpdateUserLocationDelegate {
    func updateUserLocation(_class: LocationSearchVC) {
        self.pageCount = 0
        _apiCall()
    }
}

extension HomePageViewController {
    open override func awakeFromNib() {
        super.awakeFromNib()
        _setNaviagtionSematic()
    }
}

//MARK:- API Call Update fireBase Token
extension HomePageViewController {
    func updateFirebaseToken(){
        Utils.showLoading(forTargetVC: self)
        firebaseTokenUpdateViewModel.updateFirebaseToken(deviceToken: UserDeafultData.firebaseToken ?? "", deviceOs: 2, userType: "1") { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            Utils.hideLoading()

            if error == nil{
                if success{
                    UserDeafultData.isUpdateFirebaseTokenGuestUser = true
                } else {
                  
                }
            } else {
            }
        }
    }
}
