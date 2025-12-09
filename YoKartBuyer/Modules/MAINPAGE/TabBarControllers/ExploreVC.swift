//
//  ExploreVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift
import CoreLocation


enum homePageSectionType: Int {
    case slideBanner = 0
    case topBanner
    case sponsoredProduct
    case singlebannerCategory
    case middleBanner
    case singleproduct
    case featurecategory
    case tableListingCategory
    case featureShop
    case pendingProductReview
    case tableListingProduct
    case bottomBanner
    case brands
    case blogCell
}

struct ExploreVCTableSectionVM {
    let sectionsType: homePageSectionType
    let cellsData: Any
}

class ExploreVC: BaseVC,UIGestureRecognizerDelegate,SkipOverlayDelegate {
    
    //MARK:- IBOUTLET
    @IBOutlet weak var MainTblView: UITableView!
    @IBOutlet weak var notifactionBtn: UIBarButtonItem!
    @IBOutlet weak var menuBtn: UIBarButtonItem!
    
    //MARK:- Private Variables
    lazy private var viewModel = { return UserVM() }()
    fileprivate var refreshControl: UIRefreshControl?
    
    
    //MARK:- Variables
    var homeSectionsVMs : [ExploreVCTableSectionVM] = []
    var homepageHeaderTitle : [String] = []
    var isGoingtoNoticationController = false
    var sectionTitles : [String] =  []
    var productData : [CollectionDataModel] = []
    var categoryData : [CollectionDataModel] = []
    var singleProductData : CollectionDataModel?
    var brandArray : [BrandsModel] = []
    var navCategoryItem: UIBarButtonItem!
    var navNotificationItem: UIBarButtonItem!
    var  overlayItem : GDOverlay!
    var a = 0
    var isCreateOverLay = false
    
    //var pullControl = UIRefreshControl()
    
   
    override func viewDidLoad() {
        super.viewDidLoad()
        //pullControl.addTarget(self, action: #selector(pulledRefreshControl), for: .valueChanged)
       // MainTblView.addSubview(pullControl)
        
        Getlocation.shared.delagate = self
        MainTblView?.refreshControl = UIRefreshControl()
        MainTblView!.refreshControl!.addTarget(self, action: #selector(refreshData), for: .valueChanged)
       
        //MARK:- Notification Observer
        NotificationCenter.default.addObserver(self, selector: #selector(goNotificationVC), name: Notification.Name("notification"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(homeBtnPreesed), name: Notification.Name(rawValue: "HomeButtonSelected"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(refershApi), name: Notification.Name("refersehApi"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(homePageScrolltoTop), name: Notification.Name("ScrolltoTop"), object: nil)
        
        //MARK:- API
        if Reachability.isConnectedToNetwork(){
            homePageApi()
        } else {
            self.showAlert(message: "app_internet_connection".localized)
        }
        setupCustomNavigation()
       
        //MARK: -Present Login Page
        if UserDeafultData.loginToken == nil {
            presentLoginPage()
        }
        _setNavigationUI()
        //_setupOverlay()
    }
    
    
    private func _setNavigationUI() {
        if UserDeafultData.isGeoLocationEnable == "1" {
            setupCustomNavigation()
        } else {
            _setupNavigationUI()
        }
    }
    
    
    private func _setupOverlay() {
        navNotificationItem = navigationItem.rightBarButtonItem
        navCategoryItem = navigationItem.leftBarButtonItem
        overlayItem = GDOverlay()
        //Create an instance of GDOverlay to setup help view
        overlayItem = GDOverlay()
        overlayItem.arrowColor = UIColor.white
        overlayItem.showBorder = false
        overlayItem.boxBackColor = UIColor.clear
        
        overlayItem.highlightView = true
        overlayItem.boxBackColor = UIColor.gray.withAlphaComponent(0.7)
        overlayItem.lineType = LineType.line_arrow
        
        //Always set the delegate for SkipOverlayDelegate
        //for onSkipSignal() function call
        overlayItem.delegate = self
        if UserDeafultData.isHomeNaigationItemOverlay == false || UserDeafultData.isHomeNaigationItemOverlay == nil {
          self.onSkipSignal()
        }
        
    }
    
  
    func onSkipSignal() {
       a += 1
        if a == 2{
            let attribStr = NSAttributedString(string: "app_category".localized, attributes: [
                NSAttributedString.Key.font: UIFont.boldSystemFont(ofSize: 13),
                NSAttributedString.Key.foregroundColor: UIColor.white
                ])
            if isCreateOverLay == true {
                UserDeafultData.isHomeNaigationItemOverlay = true
            }
            isCreateOverLay = true
            overlayItem.drawOverlay(to: navCategoryItem, desc: attribStr)

        } else if a == 1 {
            let attribStr = NSAttributedString(string: "app_notification".localized, attributes: [
                NSAttributedString.Key.font: UIFont.boldSystemFont(ofSize: 13),
                NSAttributedString.Key.foregroundColor: UIColor.white
                ])
             if isCreateOverLay == true {
               UserDeafultData.isHomeNaigationItemOverlay = true
             }
            isCreateOverLay = true
            overlayItem.drawOverlay(to: navNotificationItem, desc: attribStr)
        }
        
    }
    
    @objc func refreshData() {
        MainTblView?.refreshControl?.endRefreshing()
        homePageApi()
    }
    
//    @objc func pulledRefreshControl(sender:AnyObject) {
//        print("Hello dem0")
//        self.pullControl.endRefreshing()
//        homePageApi()
//
//    }
    
    @objc func homePageScrolltoTop(){
         self.MainTblView.setContentOffset(CGPoint.zero, animated: true)
    }
  
    
    private func _setupLoginView() {
        if UserDeafultData.loginToken == nil {
             self.openRegisterView(isNavigationBarHidden: true)
        }
    }
    
    @objc func goNotificationVC(){
          let storyboard = AppStoryboard.UserNotification.instance
          let notificationVC = storyboard.instantiateViewController(withIdentifier: "MainNotificationVC") as! MainNotificationVC
          notificationVC.hidesBottomBarWhenPushed = true
          self.navigationController?.pushViewController(notificationVC, animated: true)
       }
    
    @objc func homeBtnPreesed(){
      // homePageApi()
    }
    @objc func refershApi(){
       // homePageApi()
    }
    
    func updateGuestUserToken() {
        if UserDeafultData.isUpdateFirebaseTokenGuestUser == nil || UserDeafultData.isUpdateFirebaseTokenGuestUser == false {
            updateFirebaseToken()
        }
    }
    
    
    
    private func _setupNavigationUI(){
        let searchBar = UISearchBar()
        searchBar.sizeToFit()
        searchBar.placeholder = "app_i_am_looking_for".localized + "..."
        searchBar.delegate = self
        let textFieldInsideUISearchBar = searchBar.value(forKey: "searchField") as? UITextField
        textFieldInsideUISearchBar?.textColor = UIColor.black
        //searchBar.backgroundColor = UIColor.white
        textFieldInsideUISearchBar?.backgroundColor = .white
        textFieldInsideUISearchBar?.font = textFieldInsideUISearchBar?.font?.withSize(14)
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor]
        menuBtn.tintColor = UIColor.headerTextColor
        notifactionBtn.tintColor = UIColor.headerTextColor
        self.navigationController?.navigationBar.topItem?.titleView = searchBar
    }
    
    
    func setupCustomNavigation() {
        navigationController?.navigationBar.isTranslucent = false
        navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
        navigationController?.navigationBar.barStyle = .black
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.shadowImage = UIImage()

        // Create the label
        let label = UILabel()
        label.text = UserDeafultData.geoLocationData?.geoAddress
        label.sizeToFit()
        label.font = .systemFont(ofSize: 15)
        label.textAlignment = NSTextAlignment.center
        label.textColor = .white
        
        // Create the Image
        let imagge = UIImage(named: "heder_location")
        let imageView = UIImageView(image: imagge)
        imageView.tintColor = UIColor.white
        let titleView = UIStackView(arrangedSubviews: [label,imageView])
        titleView.axis = .horizontal
        titleView.spacing = 2.0
        navigationItem.titleView = titleView
        
        
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(selectAddress(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        titleView.isUserInteractionEnabled = true
        titleView.addGestureRecognizer(tapGesture)
        
        // Add the Search Bar in View
        let searchBar = UISearchBar()
        searchBar.placeholder = "app_i_am_looking_for".localized + "..."
        searchBar.frame = CGRect(x: 0, y: 0, width: (navigationController?.view.bounds.size.width)!, height: 60)
        searchBar.barStyle = .default
        searchBar.delegate = self
        searchBar.isTranslucent = false
        searchBar.barTintColor = UIColor.appThemeNavigationColor
        searchBar.tintColor = UIColor.white
        searchBar.backgroundImage = UIImage()
        let textFieldInsideUISearchBar = searchBar.value(forKey: "searchField") as? UITextField
        textFieldInsideUISearchBar?.textColor = UIColor.black
        textFieldInsideUISearchBar?.backgroundColor = .white
        textFieldInsideUISearchBar?.font = textFieldInsideUISearchBar?.font?.withSize(14)
        view.addSubview(searchBar)
        
    }
    
    @objc func selectAddress(tapGesture:UITapGestureRecognizer){
          let storyboard = AppStoryboard.Location.instance
          let locationSearchVC = storyboard.instantiateViewController(withIdentifier: "LocationSearchVC") as! LocationSearchVC
          locationSearchVC.modalPresentationStyle = .overCurrentContext
          locationSearchVC.hidesBottomBarWhenPushed = true
          locationSearchVC.delegate = self
          self.navigationController?.pushViewController(locationSearchVC, animated: true)
       }
    
   
    override func viewWillAppear(_ animated: Bool) {
       // Getlocation.shared.delagate = self
         //setupCustomNavigation()
        //_setNaviagtionSematic()
        //_setupNavigationUI()
    }
    
    private func _setNaviagtionSematic() {
           if UserDeafultData.currentLanguage?.language_code == "AR" {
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
         let langaugeCode: LocalLanguage = UserDeafultData.currentLanguage?.language_code == "AR" ? .arabic : .english
         LocalLanguage.language = langaugeCode
       }
    
    @IBAction func menuBtnAction(_ sender: Any) {
        let storyboard = AppStoryboard.CategorySearch.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "BaseBrowseController") as! BaseBrowseController
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
        
    }
    
   
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.view.setNeedsLayout() // force update layout
        navigationController?.view.layoutIfNeeded() // to fix height of the navigation bar
    }
    
    @IBAction func categoryDemo(_ sender: Any) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let CategoryVC = storyboard.instantiateViewController(withIdentifier: "PopularCategoriesVC") as! PopularCategoriesVC
        CategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(CategoryVC, animated: true)
    }
    
    @IBAction func notificationBtn(_ sender: Any) {
        let storyboard = AppStoryboard.UserNotification.instance
        let notificationVC = storyboard.instantiateViewController(withIdentifier: "MainNotificationVC") as! MainNotificationVC
        notificationVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(notificationVC, animated: true)
        
    }
    
    
 }

//MARK:- Serach View Delegate Method

extension ExploreVC : UISearchBarDelegate {
    func searchBarShouldBeginEditing(_ searchBar: UISearchBar) -> Bool {
        let storyboard = AppStoryboard.CategorySearch.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCategoryListVC") as! MainCategoryListVC
        mainCategoryVC.hidesBottomBarWhenPushed = true
        mainCategoryVC.isComingFromMenuScreen = false
        mainCategoryVC.isComingFromSearchScreen = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
        return false
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
        searchBar.text = ""
    }
    
}






//MARK:- TableView Methods
extension ExploreVC : UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return homeSectionsVMs.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
     func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let sectionVM = homeSectionsVMs[indexPath.section]
        switch sectionVM.sectionsType {
       
        case .slideBanner:
            let cell = tableView.dequeueReusableCell(withIdentifier: "slider", for: indexPath) as! sliderbannerCell
            cell.delegate = self
            cell.setupbannerView(slideList: sectionVM.cellsData as? [SliderModel] ?? [])
            cell.selectionStyle = .none
            return cell
            
        case .topBanner:
            let cell = tableView.dequeueReusableCell(withIdentifier: "topbanner", for: indexPath) as! topBannerCell
            cell.delegate = self
            cell.settopBanner(topBanner: (sectionVM.cellsData as? HomePageBannerModel))
            cell.selectionStyle = .none
            return cell
       
        case .sponsoredProduct:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SponsoredProductsCell", for: indexPath) as! SponsoredProductsCell
            let title = sectionTitles[indexPath.section]
            cell.title = title
            cell.setupSponsorProducts(sponsorProducts: sectionVM.cellsData as? [WishListProductsModel], currencySymbol: viewModel.homepageData?.currencySymbol ?? "")
            cell.delegate = self
            cell.selectionStyle = .none
            return cell
            
        case .singlebannerCategory:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SingleBannerCell", for: indexPath) as! SingleBannerCell
            cell.setupBannerData(categoryData: sectionVM.cellsData as? CollectionDataModel)
            cell.delegate = self
            cell.selectionStyle = .none
            return cell
            
        case .middleBanner:
            let cell = tableView.dequeueReusableCell(withIdentifier: "BottomBannerCell", for: indexPath) as! BottomBannerCell
             cell.delegate = self
            cell.setupMidelBannerCell(middleBannerData: sectionVM.cellsData as? HomePageBannerModel)
            cell.selectionStyle = .none
            return cell
            
        case .singleproduct:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SingleProductHomeCell", for: indexPath) as! SingleProductHomeCell
            // cell.delegate = self
            cell.setupCollectionProductData(productData: sectionVM.cellsData as? CollectionDataModel, currencySymbol: viewModel.homepageData?.currencySymbol ?? "")
            cell.selectionStyle = .none
            return cell
            
        case .featurecategory:
            let cell = tableView.dequeueReusableCell(withIdentifier: "featurecatCell", for: indexPath) as! featureCategoryCell
            cell.setFeatureCategory(categoies: sectionVM.cellsData as? [CategoriesModel] ?? [])
            cell.featurecategoryDelegate = self
            cell.selectionStyle = .none
            return cell
            
        case .tableListingCategory:
            let cell = tableView.dequeueReusableCell(withIdentifier: "MultipleCategoryCell", for: indexPath) as! MultipleCategoryCell
            cell.setCategoryListData(categoryListData: sectionVM.cellsData as? [CollectionDataModel] ?? [])
            cell.selectionStyle = .none
            return cell
            
        case .featureShop:
            let cell = tableView.dequeueReusableCell(withIdentifier: "featureShop", for: indexPath) as! featureShopcell
            cell.selectionStyle = .none
            cell.setupUI(ShopsModels: sectionVM.cellsData as? [ShopDatModel] ?? [])
            cell.shopDelegate = self
            return cell
            
        case .tableListingProduct:
            let cell = tableView.dequeueReusableCell(withIdentifier: "MultipleProductCell", for: indexPath) as! MultipleProductCell
            cell.selectionStyle = .none
            cell.setupProductListingData(productCollectionListing: sectionVM.cellsData as? [CollectionDataModel] ?? [], currencySymbol: viewModel.homepageData?.currencySymbol ?? "")
           // cell.shopDelegate = self
            return cell
        
        case .bottomBanner:
            let cell = tableView.dequeueReusableCell(withIdentifier: "bottombanner", for: indexPath) as! bottomBannerCell
            cell.selectionStyle = .none
            cell.delegate = self
            cell.setbottomBanner(bottomBanner: sectionVM.cellsData as? HomePageBannerModel)
            return cell
        
        case .brands:
            let cell = tableView.dequeueReusableCell(withIdentifier: "brandCell", for: indexPath) as! brandListcell
            cell.delegate = self
            cell.setBrandList(brands: sectionVM.cellsData as? [BrandsModel] ?? [])
            cell.selectionStyle = .none
            return cell
        
        case .pendingProductReview:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PendingReviewCell", for: indexPath) as! PendingReviewCell
            cell.setupPendingReviewData(review: sectionVM.cellsData as? [PendingForReviews] ?? [])
            cell.selectionStyle = .none
            return cell
       
        case .blogCell:
            let cell = tableView.dequeueReusableCell(withIdentifier: "UserBlogCell", for: indexPath) as! UserBlogCell
            cell.setupUI(blogModels: sectionVM.cellsData as? [BlogsModel] ?? [])
            cell.selectionStyle = .none
            return cell
        }
     }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
       let sectionVM = homeSectionsVMs[indexPath.section]
        switch sectionVM.sectionsType{
        case  .slideBanner:
            let screenWidth: CGFloat = UIScreen.main.bounds.width
            return screenWidth * (10/20)
            //return 210
        case .topBanner:
            //return 210
            let screenWidth: CGFloat = UIScreen.main.bounds.width
            return screenWidth * (10/20)
        case .sponsoredProduct:
            return 520
        case .singlebannerCategory:
            let screenWidth: CGFloat = UIScreen.main.bounds.width
            return (screenWidth * (10/20)) + 10
            //return 210
        case .middleBanner:
            let screenWidth: CGFloat = UIScreen.main.bounds.width
            return screenWidth * (10/20)
            //return 210
        case .singleproduct:
            return 240
        case .featurecategory:
            return 200
        case .tableListingCategory:
          let height = (categoryData.count * 200) + (categoryData.count * 45)
          return CGFloat(height)
        case .featureShop:
            return 150
        case .tableListingProduct:
            let height = (productData.count * 230) + (productData.count * 49)
            return CGFloat(height)
        
        case .bottomBanner:
          // return 200
           let screenWidth: CGFloat = UIScreen.main.bounds.width
           return screenWidth * (10/20)
       
        case .brands:
             var height = 0
            let brandCount = brandArray.count
            if  (brandCount % 3 == 0){
                height = brandCount / 3
            } else {
                height = brandCount / 3 + 1
            }
            height = (height * 65) + 5
           // let height = (brandArray.count * 65)
            return CGFloat(height)
        
        case .pendingProductReview:
            return 130
        
        case .blogCell:
            return 250
        }
     }
    
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if sectionTitles[section] == "" {
         return nil
        }
        else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "header") as! headerView
            cell.sectiontypeLbl.text! = sectionTitles[section]
          
            
            if homeSectionsVMs[section].sectionsType == .featurecategory {
                cell.viewAllBtn.addTarget(self, action: #selector(self.viewMoreButtonAction(_:)), for: .touchUpInside)
                cell.viewAllBtn.isHidden = false
                cell.contentView.backgroundColor = UIColor.baggroundColor
           
           } else if ( homeSectionsVMs[section].sectionsType == .singleproduct) {
                cell.viewAllBtn.addTarget(self, action: #selector(self.viewMoreProducts(_:)), for: .touchUpInside)
                cell.viewAllBtn.isHidden = false
           
           } else if (homeSectionsVMs[section].sectionsType == .sponsoredProduct) {
              cell.viewAllBtn.isHidden = true
              cell.contentView.backgroundColor = UIColor(red: 29/255, green: 161/255, blue: 242/255, alpha: 1.0)
              cell.contentView.backgroundColor = UIColor.baggroundColor 
            
            } else if (homeSectionsVMs[section].sectionsType == .blogCell) {
                cell.viewAllBtn.addTarget(self, action: #selector(self.seeBloglistAction(_:)), for: .touchUpInside)
                cell.viewAllBtn.isHidden = false
                cell.contentView.backgroundColor = .white
           
            } else if (homeSectionsVMs[section].sectionsType == .brands) {
                cell.viewAllBtn.addTarget(self, action: #selector(self.seeBrandslistAction(_:)), for: .touchUpInside)
                cell.viewAllBtn.isHidden = true
                cell.contentView.backgroundColor = .white} else {
                cell.viewAllBtn.isHidden = true
            }
             return cell
        }

    }
    
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if sectionTitles[section] == "" {
            return 0
        }else{
            return 45
        }
      }
    
    @objc func viewMoreButtonAction(_ sender : UIButton){
        let storyboard = AppStoryboard.ShowCategory.instance
        for featureCategory in viewModel.homepageData?.collections ?? [] {
            if featureCategory.totCategories != nil {
                let categoryVC = storyboard.instantiateViewController(withIdentifier: "PopularCategoriesVC") as! PopularCategoriesVC
                categoryVC.hidesBottomBarWhenPushed = true
                categoryVC.categoryname = featureCategory.collection_name ?? ""
                categoryVC.categoryId = featureCategory.collection_id
                self.navigationController?.pushViewController(categoryVC, animated: true)
            }
         }
     }
    
    @objc func viewMoreProducts(_ sender : UIButton){
        let storyboard = AppStoryboard.ShowCategory.instance
        let singleProductVC = storyboard.instantiateViewController(withIdentifier: "CollectionProductListingVC") as! CollectionProductListingVC
        singleProductVC.collectionId = singleProductData?.collection_id ?? ""
        singleProductVC.collectionType = singleProductData?.collection_name ?? ""
        singleProductVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(singleProductVC, animated: true)
    }
    
    @objc func seeBloglistAction(_ sender : UIButton) {
        let storyboard = AppStoryboard.Main.instance
        for blogCollection in viewModel.homepageData?.collections ?? [] {
            if blogCollection.blogs != nil {
               let blogListVC = storyboard.instantiateViewController(withIdentifier: "BlogListVC") as! BlogListVC
               blogListVC.hidesBottomBarWhenPushed = true
               blogListVC.collectionName = blogCollection.collection_name ?? ""
               self.navigationController?.pushViewController(blogListVC, animated: true)
            }
         }
     }
    
    @objc func seeBrandslistAction(_ sender : UIButton) {
        let storyboard = AppStoryboard.Main.instance
        let brandListVC = storyboard.instantiateViewController(withIdentifier: "BrandListVC") as! BrandListVC
        brandListVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(brandListVC, animated: true)
       
    }
           
}

// MARK:-TableView Scrolling Method For Hide Tabbar

extension ExploreVC:UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if scrollView.panGestureRecognizer.translation(in: scrollView).y <= 0{
            let tabbarHeight = tabBarController?.tabBar.frame.size.height
            changeTabBar(hidden: true, animated: true,tabBarHeight : tabbarHeight!)
        }
        else{
            changeTabBar(hidden: false, animated: true, tabBarHeight: 0)
        }
    }
    
    func changeTabBar(hidden:Bool, animated: Bool,tabBarHeight : CGFloat){
        let tabBar = self.tabBarController?.tabBar
        guard let tabHeight = tabBar?.frame.size.height else { return }
        let offset = (hidden ? UIScreen.main.bounds.size.height : UIScreen.main.bounds.size.height - (tabHeight) )
        if offset == tabBar?.frame.origin.y {return}
        let duration:TimeInterval = (animated ? 0.5 : 0.0)
        UIView.animate(withDuration: duration,
                       animations: {tabBar!.frame.origin.y = offset},
                       completion:nil)
    }
}


//MARK:- Protocol Delgate Method for View Shop

extension ExploreVC : viewshopDelegate {
    func viewShop(shopId: Int, shopname: String, shopBanner: String,shopLogo : String,rating : String) {
        let storyboard = AppStoryboard.ShopReview.instance
        let shoppageVC = storyboard.instantiateViewController(withIdentifier: "ShopDetailVC") as! ShopDetailVC
        shoppageVC.shopId = shopId
        shoppageVC.shopName = shopname
        shoppageVC.shopBannerImg = shopBanner
        shoppageVC.shoplogo = shopLogo
        shoppageVC.shopRating = rating
        shoppageVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(shoppageVC, animated: true)
    }
   
 }

//MARK:- Protocol Delgate Method for View Feature Category
extension ExploreVC : viewCategoryDelegate{
    func featureCategory(categoryID: String, categoryname: String) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let singleProductVC = storyboard.instantiateViewController(withIdentifier: "SingleCategoryDetailVC") as! SingleCategoryDetailVC
        singleProductVC.categoryId = categoryID
        singleProductVC.categoryName = categoryname
        singleProductVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(singleProductVC, animated: true)
    }
}

//MARK:- Protocol Delgate  for Sponsored Product
extension ExploreVC : sponsoredProductDelegate {
    func viewProduct(productId: String, productname: String) {
        let storyboard = AppStoryboard.Product.instance
        let productDetails = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        productDetails.productID = productId
        productDetails.productName = productname
        productDetails.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(productDetails, animated: true)
    }
    
}

//MARK:- Delegate for Collection Products

extension ExploreVC : collectionProductsDelegate {
    func viewProductDetails(productId: String, productname: String) {
        let storyboard = AppStoryboard.Product.instance
        let productDetails = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        productDetails.productID = productId
        productDetails.productName = productname
        productDetails.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(productDetails, animated: true)
    }
  
 }


//MARK:- Chnage View Controllers
extension ExploreVC {
    
    func gotoProductListing(id : String , typename : String) {
        let storyboard = AppStoryboard.Product.instance
        let singleProductVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        singleProductVC.productID = id
        singleProductVC.productName = typename
        singleProductVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(singleProductVC, animated: true)
    }
    
    func gotoShopDetailPage(id : Int , typename : String){
        let storyboard = AppStoryboard.ShopReview.instance
        let shoppageVC = storyboard.instantiateViewController(withIdentifier: "ShopDetailVC") as! ShopDetailVC
        shoppageVC.shopId = id
        shoppageVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(shoppageVC, animated: true)
    }
    
    func gotoCategoryPage(id : String , typename : String) {
         let storyboard = AppStoryboard.ShowCategory.instance
        let categoryVC = storyboard.instantiateViewController(withIdentifier: "PopularCategoriesVC") as! PopularCategoriesVC
        categoryVC.hidesBottomBarWhenPushed = true
        categoryVC.categoryname =  typename
        categoryVC.categoryId = id
        self.navigationController?.pushViewController(categoryVC, animated: true)
     }
    
    func gotoBrnadRelatedProductListing(id : String , typename : String) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let singleProductVC = storyboard.instantiateViewController(withIdentifier: "SingleCategoryDetailVC") as! SingleCategoryDetailVC
        // singleProductVC.categoryId = brandID
        singleProductVC.brandId = id
        singleProductVC.isBrandItemsSerach = true
        singleProductVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(singleProductVC, animated: true)
        
    }
}

//MARK:- Brands Products Protocol Delegate

extension ExploreVC : brandsProductsDelegate {
    func selectdbrandProduct(brandID: String, brandName: String?) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let singleProductVC = storyboard.instantiateViewController(withIdentifier: "SingleCategoryDetailVC") as! SingleCategoryDetailVC
        // singleProductVC.categoryId = brandID
        singleProductVC.brandId = brandID
        singleProductVC.categoryName = brandName ?? ""
        singleProductVC.isBrandItemsSerach = true
        singleProductVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(singleProductVC, animated: true)
    }
    
}


//MARK:- Protocol Delgate for Banners

extension ExploreVC : sliderBannerDelegate {
    func seletedsliderBannerData(_ cell: sliderbannerCell, didUpdateOptionRow urlString: String, slides: SliderModel?) {
        if slides?.slide_url_type == "1" {
            if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        } else if (slides?.slide_url_type == "2") {
            gotoShopDetailPage(id : slides?.slide_url?.toInt ?? 0 , typename : slides?.slide_url_title ?? "")
            
        } else if (slides?.slide_url_type == "3") {
            gotoProductListing(id: slides?.slide_url ?? "", typename: slides?.slide_url_title ?? "")
        
        } else if (slides?.slide_url_type == "4") {
           gotoCategoryPage(id: slides?.slide_url ?? "", typename: slides?.slide_url_title ?? "")
            
        } else if (slides?.slide_url_type == "5") {
           gotoBrnadRelatedProductListing(id: slides?.slide_url ?? "", typename: slides?.slide_url_title ?? "")
        }
    }
}

extension ExploreVC : topBannerDelegate {
    func topbannerData(_ cell: topBannerCell, didUpdateOptionRow urlString: String, topBanner: Banners?) {
        if topBanner?.banner_url_type == "1" {
            if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:])
            }
        } else if (topBanner?.banner_url_type == "2") {
            gotoShopDetailPage(id : topBanner?.banner_url?.toInt ?? 0 , typename : "")
            
        } else if (topBanner?.banner_url_type == "3") {
            gotoProductListing(id: topBanner?.banner_url ?? "", typename: "")
            
        } else if (topBanner?.banner_url_type == "4") {
            gotoCategoryPage(id: topBanner?.banner_url ?? "", typename: "")
            
        } else if (topBanner?.banner_url_type == "5") {
            gotoBrnadRelatedProductListing(id: topBanner?.banner_url ?? "", typename: "")
        }
    }
    
}

extension ExploreVC : middleBannerDelegate {
    func middleBannerData(_ cell: BottomBannerCell, didUpdateOptionRow urlString: String, middleBanner: Banners?) {
        if middleBanner?.banner_url_type == "1" {
            if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:])
            }
        } else if (middleBanner?.banner_url_type == "2") {
            gotoShopDetailPage(id : middleBanner?.banner_url?.toInt ?? 0 , typename : middleBanner?.banner_url_title ?? "")
            
        } else if (middleBanner?.banner_url_type == "3") {
            gotoProductListing(id: middleBanner?.banner_url ?? "", typename: middleBanner?.banner_url_title ?? "")
            
        } else if (middleBanner?.banner_url_type == "4") {
            gotoCategoryPage(id: middleBanner?.banner_url ?? "", typename: middleBanner?.banner_url_title ?? "")
            
        } else if (middleBanner?.banner_url_type == "5") {
            gotoBrnadRelatedProductListing(id: middleBanner?.banner_url ?? "", typename: middleBanner?.banner_url_title ?? "")
            
    }
    }
}
//Hint :- Top Category
extension ExploreVC : singlebannerTypeDelegate {
    func singleBannerData(_ cell: SingleBannerCell, didUpdateOptionRow categoryId: String, categoryData: CollectionDataModel?) {
        if categoryData?.collection_type == "1" {
           gotoProductListing(id: categoryData?.collection_id ?? "", typename: categoryData?.collection_name ?? "")
        
        } else if (categoryData?.collection_type == "2") {
            gotoCategoryPage(id : categoryData?.collection_id ?? "" , typename : categoryData?.collection_name ?? "")
            
        } else if (categoryData?.collection_type == "3") {
            gotoShopDetailPage(id : categoryData?.collection_id.toInt ?? 0 , typename : categoryData?.collection_name ?? "")
            
        } else if (categoryData?.collection_type == "4") {
           gotoBrnadRelatedProductListing(id: categoryData?.collection_id ?? "", typename: categoryData?.collection_name ?? "")
        }
    }
   
}



extension ExploreVC : bottombannerDelegate {
    func bottombannerData(_ cell: bottomBannerCell, didUpdateOptionRow urlString: String, bottomBanner: Banners?) {
        if bottomBanner?.banner_url_type == "1" {
            if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:])
            }
        } else if (bottomBanner?.banner_url_type == "2") {
            gotoShopDetailPage(id : bottomBanner?.banner_url?.toInt ?? 0 , typename : bottomBanner?.banner_url_title ?? "" )
            
        } else if (bottomBanner?.banner_url_type == "3") {
            gotoProductListing(id: bottomBanner?.banner_url ?? "", typename: bottomBanner?.banner_url_title ?? "")
            
        } else if (bottomBanner?.banner_url_type == "4") {
            gotoCategoryPage(id: bottomBanner?.banner_url ?? "", typename: bottomBanner?.banner_url_title ?? "")
            
        } else if (bottomBanner?.banner_url_type == "5") {
            gotoBrnadRelatedProductListing(id: bottomBanner?.banner_url ?? "", typename: bottomBanner?.banner_url_title ?? "")
        }
    }

}



//MARK:- API Method

extension ExploreVC {
    func homePageApi(){
        Utils.showLoading(forTargetVC: self)
     viewModel.homeDataApi{ [weak self] (success, message, error) in
        Utils.hideLoading(forTargetVC: self)
          guard let _self = self else {return}
            if error == nil{
                if success{
                    _self.updateGuestUserToken()
                    if UserDeafultData.loginToken != nil {
                        if self?.viewModel.homepageData?.totalUnreadNotificationCount != "0" {
                           _self.addBadge(itemvalue: "")
                        }
                    }
                    _self.fetchHomepageData()
                }else{
                    if message == "-1" {
                        self?.makeUserLogoutAndPushToLogin()
                    } else {
                      _self.showAlert(message: message)
                    }
                }
            }else{
                if error?.code == -1009{
                    self?.showAlert(message: message)
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    
    func updateFirebaseToken(){
           Utils.showLoading(forTargetVC: self)
           viewModel.updateFirebaseToken(deviceToken: UserDeafultData.firebaseToken ?? "", deviceOs: 2, userType: "1") { (success, message, error) in
               Utils.hideLoading(forTargetVC: self)
               if error == nil{
                   if success{
                    UserDeafultData.isUpdateFirebaseTokenGuestUser = true
                   } else {
                       //self.showAlert(message: message)
                   }
               } else {
                   //self.showAlert(message: message)
               }
           }
       }
    
    
}

//MARK:- Setup Homepage Data Model

extension ExploreVC {
    func fetchHomepageData() {
        let homeData = viewModel.homepageData
        var homeSectionsVMs : [ExploreVCTableSectionVM] = []
        var collectionBannerData : [CollectionDataModel] = []
        var collectionProductData : [CollectionDataModel] = []
        self.sectionTitles.removeAll()
        
        if let slides = homeData?.slides, slides.count > 0 {
            homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .slideBanner, cellsData: slides))
            self.sectionTitles.append("")
        }
        if let topBannerData = homeData?.Home_page_Top_Banner {
            homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .topBanner, cellsData: topBannerData))
            self.sectionTitles.append("")
        }
        if homeData?.sponsoredProds != nil {
            if let sponsorProd = homeData?.sponsoredProds?.products, sponsorProd.count > 0 {
                self.sectionTitles.append(homeData?.sponsoredProds?.title ?? "")
                homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .sponsoredProduct, cellsData: sponsorProd))
            }
        }
        if homeData?.collections != nil {
            var isFirstCategory = false
            let allcollectionData =  homeData?.collections
           
            allcollectionData?.forEach { (collection) in
                if collection.collection_image != nil && isFirstCategory == false {
                    isFirstCategory = true
                    homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .singlebannerCategory, cellsData: collection))
                    self.sectionTitles.append(collection.collection_name ?? "")
                }
                else if (isFirstCategory == true && collection.collection_image != nil ) {
                    collectionBannerData.append(collection)
                }
            }
        }
        
        if let middleBannerData = homeData?.Home_Page_Middle_Banner {
            homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType : .middleBanner, cellsData: middleBannerData))
            self.sectionTitles.append("")
        }
        
        
        if homeData?.collections != nil {
               var isFirstProduct = false
            let allcollectionData =  homeData?.collections
            allcollectionData?.forEach { (collection) in
                if collection.products?.count != 0 && isFirstProduct == false &&  collection.products?.count != nil {
                    homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .singleproduct, cellsData: collection))
                    isFirstProduct = true
                    singleProductData = collection
                    self.sectionTitles.append(collection.collection_name ?? "")
                }
                else if (isFirstProduct == true && collection.products?.count != 0 && collection.products?.count != nil ) {
                    collectionProductData.append(collection)
                 }
            }
        }
        
        if homeData?.collections?.count != 0 {
            for collectionData in homeData?.collections ?? [] {
                if let categories = collectionData.categories, categories.count > 0 {
                    homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .featurecategory, cellsData: categories))
                    self.sectionTitles.append(collectionData.collection_name ?? "")
                }
            }
        }
        
        if collectionBannerData.count != 0 {
           homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .tableListingCategory, cellsData: collectionBannerData))
            categoryData = collectionBannerData
            self.sectionTitles.append("")
        }
        
        if homeData?.pendingForReviews?.count != 0 {
            homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .pendingProductReview, cellsData: homeData?.pendingForReviews ?? []))
            self.sectionTitles.append("app_your_recent_purchase".localized)
        }
        
        if homeData?.collections != nil {
            for collectionData in homeData?.collections ?? [] {
                if let shops = collectionData.shops, shops.count != 0 {
                    homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .featureShop, cellsData: shops))
                    sectionTitles.append(collectionData.collection_name ?? "")
                }
            }
        }
        
        if collectionProductData.count != 0 {
           homeSectionsVMs.append(ExploreVCTableSectionVM.init(sectionsType: .tableListingProduct, cellsData: collectionProductData))
            productData = collectionProductData
            self.sectionTitles.append("")
        }
        
        if let bottomBannerData = homeData?.Home_Page_Bottom_Banner {
            homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType : .bottomBanner, cellsData: bottomBannerData))
            self.sectionTitles.append("")
        }
        if homeData?.collections != nil {
            for collectionData in homeData?.collections ?? [] {
                if let brands = collectionData.brands, brands.count != 0 {
                    homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .brands, cellsData: brands))
                    sectionTitles.append(collectionData.collection_name ?? "")
                    brandArray = brands
                }
            }
        }
        
        if homeData?.collections != nil {
            for collectionData in homeData?.collections ?? [] {
                if let blogs = collectionData.blogs, blogs.count != 0 {
                    homeSectionsVMs.append(ExploreVCTableSectionVM(sectionsType: .blogCell, cellsData: blogs))
                    sectionTitles.append(collectionData.collection_name ?? "")
                }
             }
        }
        self.homeSectionsVMs = homeSectionsVMs
        self.MainTblView.reloadData()
    }
}

extension ExploreVC  {
    func setGradientBackground(changeView : UIView) {
        let colorTop =  UIColor(red: 255.0/255.0, green: 149.0/255.0, blue: 0.0/255.0, alpha: 1.0).cgColor
        let colorBottom = UIColor(red: 255.0/255.0, green: 94.0/255.0, blue: 58.0/255.0, alpha: 1.0).cgColor
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [colorTop, colorBottom]
        gradientLayer.locations = [0.0, 1.0]
        gradientLayer.frame = changeView.bounds
        changeView.layer.insertSublayer(gradientLayer, at:0)
    }
}


extension ExploreVC {
    func addBadge(itemvalue: String) {
        let bagButton = BadgeButton()
        bagButton.frame = CGRect(x: 0, y: 0, width: 25, height: 25)
        bagButton.tintColor = UIColor.darkGray
        bagButton.setImage(UIImage(named: "notification"), for: .normal)
        bagButton.badgeEdgeInsets = UIEdgeInsets(top: 5, left: 8, bottom: 0, right: 10)
        bagButton.badge = itemvalue
        bagButton.tintColor = UIColor.headerTextColor
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(customView: bagButton)
        bagButton.addTarget(self, action: #selector(ExploreVC.notificationButtonTouched(_:)), for:.touchUpInside)
    }
    
    @objc func notificationButtonTouched(_ sender: UIButton) {
        let storyboard = AppStoryboard.UserNotification.instance
        let notificationVC = storyboard.instantiateViewController(withIdentifier: "MainNotificationVC") as! MainNotificationVC
        notificationVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(notificationVC, animated: true)
    }
  
}

//Language Change Support

extension ExploreVC {
    open override func awakeFromNib() {
        super.awakeFromNib()
        _setNaviagtionSematic()
    }
}

//MARK:- GetLocation Delegates
extension ExploreVC : locationsDelegate{
    func updatedLocation(userCurrentLocation: CLLocationCoordinate2D, userStartLocation: CLLocationCoordinate2D) {
        print(userStartLocation)
        fetchAddress(lat: userStartLocation.latitude, long: userStartLocation.longitude)
       
    }
    
    func locationError(errorNumber: Int, ErrorDiscription: String) {
        print(errorNumber)
    }
        
}

//MARK:- Convert Address

extension ExploreVC {
    private func fetchAddress(lat: CLLocationDegrees,long: CLLocationDegrees) {
       // navigationItem.rightBarButtonItem = nil
        Getlocation.getReverseGeocodeAddress(lat: lat, long: long) { [weak self] (address) in
            print(address)
            UserDeafultData.currentUserAddress = address
            self?.setupCustomNavigation()
             Getlocation.shared.stopUpdateLocations()
        }
    }
}

//MARK:- Update Location Delgate

extension ExploreVC: UpdateUserLocationDelegate {
    func updateUserLocation(_class: LocationSearchVC) {
        self.setupCustomNavigation()
    }
}

