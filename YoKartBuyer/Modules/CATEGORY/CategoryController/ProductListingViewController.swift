import UIKit

enum ProductListingType {
    case brandList
    case categoryList
    case All
    case searchBykeyword
}

class ProductListingViewController: BaseVC {
    
    @IBOutlet weak var vwHeader2: UIView!
    @IBOutlet weak var vwHeader1: UIView!
    
    @IBOutlet weak var vwFilterNew: UIStackView!
    
    @IBOutlet weak var btnMap: UIButton!
    @IBOutlet weak var warningVw: UIView!
    @IBOutlet weak var lblproductCount: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var sortByBtn: UIButton!
    @IBOutlet weak var filterBtn: UIButton!
    @IBOutlet weak var productCountView: MSBView!
    
    @IBOutlet weak var lblTitleName: UILabel!
    @IBOutlet weak var sortByAppliedView: MSBView!
    @IBOutlet weak var filterAppliedView: MSBView!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    
    @IBOutlet weak var lblCartCount: MSBLabel!
    
    let PRODUCT_ITEM_CEll = "ProductCollectionViewCell"
    
    private lazy var appliedFilter: ProductListingFilterModel = {
        return self.viewModel.controller.productFilter
       }()
    
    var listingId = ""
    var navigationTitle = ""
    var productListingType: ProductListingType?
    var seletedSorting = 0
    var isApplyProductFilter: Bool = false
    var comeTo = ""
    
    private lazy var viewModel: ProductListingVM = { [unowned self] in
        return ProductListingVM(withDelegate: self)
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        vwFilterNew.setHalfCorner()
        self.appliedFilter.procat_id = listingId
        lblproductCount?.attributedText = "\("0") \("app_items".localized)".toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!)
        _registerCollectionViewCell()
         NotificationCenter.default.addObserver(self, selector: #selector(self._refreshData), name: .YKUserSucessLogin, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(refershCartCount), name: Notification.Name("RefershcartCount"), object: nil)
        _apiCalls()
        
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .darkContent // or .darkContent for black text/icons
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        //navigationController?.setNavigationBarHidden(true, animated: animated)
        _setupNavigationView()
//        self.navigationController?.navigationBar.isHidden = true
        if CARTITEMCOUNT.toInt ?? 0 != 0 {
            lblCartCount.isHidden = false
            lblCartCount.backgroundColor = .redThemeColor
            lblCartCount.textColor = .white
            lblCartCount.attributedText =  "\(CARTITEMCOUNT.toInt ?? 0)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 10.0)!)
        } else {
            lblCartCount.isHidden = true
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
//        Utils.hideLoading(forTargetVC: self)
//        Utils.hideLoading()
    }
   
    @objc func _refreshData(notificationData: NSNotification) {
        if productListingType != nil {
            _apiCalls()
        }
    }
    
    @objc private func refershCartCount() {
        if let cartCount = CARTITEMCOUNT.emptyIsNIL, cartCount != "0" {
            lblCartCount.attributedText =  "\(CARTITEMCOUNT.toInt ?? 0)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 10.0)!)
        }
    }

    
    private func _setupNavigationView() {
        self.updateLoadingView(showLoading: false)
       // self.navigationItem.title = navigationTitle
        
        vwHeader1.backgroundColor = .white
        vwHeader2.backgroundColor = UIColor.white
        lblTitleName?.attributedText = navigationTitle.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!)
        
        //lblproductCount?.attributedText = "\(0) \("app_items".localized)".toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!)
//        self.navigationItem.backBarButtonItem?.title = ""
//        self.navigationController?.navigationBar.isHidden = true
//        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
//        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
//
        //if UserDeafultData.isGeoLocationEnable == "1" {
            btnMap.isHidden = UserDeafultData.isGeoLocationEnable == "1" ? false : true
           // let mapBarButton = UIBarButtonItem(image: UIImage(named: "map_icon"), style: .plain, target: self, action: #selector(self.mapSelected))
          // navigationItem.rightBarButtonItem = mapBarButton
       // }
        _setupHeaderUI()
         _setupView()
    }
    
    
    private func _setupNaviagtionView() {
        
    }
    
    private func _apiCalls() {
        guard  let type = productListingType else { return }
        switch type {
            
        case .brandList:
            viewModel.controller.productFilter.brandID = listingId.toInt
           // viewModel.controller.brandFilter.brandID = listingId.toInt
        case .categoryList:
            viewModel.controller.productFilter.categoryID = listingId.toInt
        case .All:
            break
        case .searchBykeyword:
            viewModel.controller.productFilter.keyword = navigationTitle
        }
        viewModel.fetchProductsListing()
    }
    
    private func _setupHeaderUI(){
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        filterBtn.setTitle("  " + "app_filter".localized, for: .normal)
        filterBtn.setImage(UIImage(named: "filter_icon"), for: .normal)
        sortByBtn.setTitle("  " + "app_sort_by".localized, for: .normal)
        sortByBtn.tintColor = UIColor.white
        filterBtn.tintColor = UIColor.white
        sortByBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        filterBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
    }
    
    private func updateFiltersView() {
        self.sortByAppliedView.isHidden = seletedSorting != 0 ? false : true
        self.filterAppliedView.isHidden = self.isApplyProductFilter == true ? false : true
        if appliedFilter.categoryID == 0 {
            self.filterAppliedView.isHidden = false
        }
        self.view.layoutIfNeeded()
    }
    
    private func _setupView() {
        updateFiltersView()
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 35, right: 0)
        self.updateLoadingView(showLoading: false)
    }
    
    @objc func mapSelected() {
        
    }
    
    
    @IBAction func actionMap(_ sender: Any) {
        
        // self.appliedFilter.setSelectedBrands(brands: nil)
        //      self.appliedFilter.maxPriceRange = nil
        let storyboard = AppStoryboard.ShowCategory.instance
        let vc = storyboard.instantiateViewController(withIdentifier: String.init(describing:ProductMapViewController.self)) as!  ProductMapViewController
        vc.isAppearFortheFirstTime = true
        vc.filtersModel = self.appliedFilter.copy()
        vc.isApplyProductFilter = isApplyProductFilter
        vc.seletedSorting = seletedSorting
        //        vc.filtersModel.seletedbrands =
    
        vc.filtersModel.page = 1
        vc.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionCart(_ sender: Any) {
        let storyboard = AppStoryboard.Main.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
    }
    
    @IBAction func actionSearch(_ sender: Any) {
        let storyboard = AppStoryboard.CategorySearch.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCategoryListVC") as! MainCategoryListVC
        mainCategoryVC.isComingFromMenuScreen = false
        mainCategoryVC.isComingFromSearchScreen = true
        mainCategoryVC.isComingFromHomeScreen = false
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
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
    
    @IBAction func sortByBtnPress(_ sender: Any) {
        let alert:UIAlertController = UIAlertController(title: "app_sort_by".localized, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
        let poplular = UIAlertAction(title: "app_popular".localized, style: .default){ UIAlertAction in
            self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 1
            self.viewModel.controller.productFilter.sortByKey = "popularity_desc"
            self.viewModel.fetchProductsListing()
            self.updateFiltersView()
        }
        
        let rating = UIAlertAction(title: "app_rating".localized, style: .default){ UIAlertAction in
            self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 2
            self.viewModel.controller.productFilter.sortByKey = "rating_desc"
            self.viewModel.fetchProductsListing()
            self.updateFiltersView()
        }
        let lowTohigh = UIAlertAction(title: "app_price_low_to_high".localized, style: .default) { UIAlertAction in
            self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 3
            self.viewModel.controller.productFilter.sortByKey = "price_asc"
            self.viewModel.fetchProductsListing()
            self.updateFiltersView()
        }
        
        let hightolow = UIAlertAction(title: "app_price_high_to_low".localized, style: .default){ UIAlertAction in
            self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 4
            self.viewModel.controller.productFilter.sortByKey = "price_desc"
            self.viewModel.fetchProductsListing()
            self.updateFiltersView()
        }
        
        let reset = UIAlertAction(title: "app_reset".localized, style: .default){ UIAlertAction in
            self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 0
            self.viewModel.controller.productFilter.sortByKey = ""
            self.viewModel.fetchProductsListing()
            self.updateFiltersView()
        }
       
        let cancel = UIAlertAction(title: "app_cancel".localized, style: .cancel){ UIAlertAction in
        }
        let image = UIImage(named: "check")
        if seletedSorting == 1 {
           poplular.setValue(image?.withRenderingMode(.alwaysOriginal), forKey: "image")
        } else if (seletedSorting == 2) {
                rating.setValue(image?.withRenderingMode(.alwaysOriginal), forKey: "image")
        } else if (seletedSorting == 3) {
                lowTohigh.setValue(image?.withRenderingMode(.alwaysOriginal), forKey: "image")
        } else if (seletedSorting == 4){
                hightolow.setValue(image?.withRenderingMode(.alwaysOriginal), forKey: "image")
        }
        self.updateFiltersView()
        // Add the actions
       
        alert.addAction(poplular)
      //  alert.addAction(rating)
        alert.addAction(lowTohigh)
        alert.addAction(hightolow)
        alert.addAction(reset)
        alert.addAction(cancel)
        
        alert.popoverPresentationController?.sourceRect = CGRect(x: 0.0, y: 0.0, width: 1.0, height: 1.0)
        alert.popoverPresentationController?.sourceView = self.view
        self.present(alert, animated: true, completion: nil)
        alert.view.tintColor = UIColor.black
        
    }
    
    @IBAction func filterBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.Filter.instance
       let filterVC = storyboard.instantiateViewController(withIdentifier: "NewFilterVC") as!  NewFilterVC
           filterVC.filtersModel = self.viewModel.controller.productFilter
        //let filterVC = storyboard.instantiateViewController(withIdentifier: "FilterVC") as!  FilterVC
         //  filterVC.resetFilters = self.viewModel.controller.productFilter
        
        
       filterVC.appliedFilters = self.appliedFilter
//        filterVC.comeTo = comeTo
        filterVC.delegate = self
        filterVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(filterVC, animated: true)
    }
  
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: PRODUCT_ITEM_CEll, bundle: nil), forCellWithReuseIdentifier: PRODUCT_ITEM_CEll)
    }
    @IBAction func actionBack(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
}

//MARK:- Collection View Delgate Methods

extension ProductListingViewController: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let screenWidth = collectionView.frame.size.width
        let miniumWidth = CGFloat(180)
        let createMiniumCell = screenWidth / miniumWidth
        let createMiniumCellCount = Int(createMiniumCell)
        let widthAfterpadding = (screenWidth - CGFloat(12 * createMiniumCellCount))
        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
        return CGSize(width: cellWidth, height: 270)
//
//         if(Device.IS_IPHONE) {
//             let width = collectionView.frame.size.width/2 - 12
//             return CGSize(width: width, height: 285)
//         } else {
//            let width = collectionView.frame.size.width/3 - 12
//             return CGSize(width: width, height: 300)
//         }
    }
    
}

//MARK:- Collection View DataSource Method

extension ProductListingViewController : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.productListingCellVMs.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PRODUCT_ITEM_CEll, for: indexPath) as! ProductCollectionViewCell
        if viewModel.productListingCellVMs.count > 0 {
            let currency = viewModel.controller.productListingBaseModel?.currencySymbol ?? ""
            let cellVM = viewModel.productListingCellVMs[indexPath.row]
            cell.setupView(cellVM: cellVM, currency: currency, _cartItemCount: viewModel.controller.productListingBaseModel?.cartItemsCount ?? "0")
        }
        cell.refreshCartCount = {
            self.refershCartCount()
        }
        cell.soldOutContainerView.isHidden = true
        cell.btnSoldOut.isHidden = true
        cell.notAvliableView.isHidden = true
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
       let countProduct =  indexPath.row + 1
        if countProduct > 6 {
           // productCountView.isHidden = false
            
            lblproductCount?.attributedText = "\(countProduct)/\(viewModel.controller.productListingBaseModel?.recordCount?.toInt ?? 0) \("app_items".localized)".toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!)
           // lblproductCount.text = "\(countProduct)/\(viewModel.controller.productListingBaseModel?.recordCount?.toInt ?? 0)"
        } else {
            lblproductCount.isHidden = viewModel.controller.productListingBaseModel?.recordCount?.toInt ?? 0 == 0 ? true : false
            //productCountView.isHidden = true
            lblproductCount?.attributedText = "\(viewModel.controller.productListingBaseModel?.recordCount?.toInt ?? 0) \("app_items".localized)".toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!)
           
        }
        
        
        if  (viewModel.productListingCellVMs.count - 1) == indexPath.item, viewModel.canRequestNextPage {
            print(viewModel.productListingCellVMs.count)
            self.updateLoadingView(showLoading: true)
            self.viewModel.nextPageProducts()
        }
        
        
       
        /*
        let lastSectionIndex = collectionView.numberOfSections - 1
        let lastRowIndex = collectionView.numberOfItems(inSection: lastSectionIndex) - 1
        if indexPath.section ==  lastSectionIndex && indexPath.row == lastRowIndex  {
            self.bottomView.isHidden = false
            self.bottomViewHeightAnchor.constant = 80
            self.spinner.startAnimating()
            self.bottomView.addSubview(self.spinner)
            self.spinner.autoCenterInSuperview()
            self.viewModel.nextPageProducts()
        }
        */
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productId = viewModel.productListingCellVMs[indexPath.item].product?.selprod_id else { return }
        let productName  = viewModel.productListingCellVMs[indexPath.item].product?.selprod_title ?? ""
        openProductDetailPage(productId: productId, productName: productName, delegate: nil, homeProductModel: nil)
    }
}

//MARK:- Apply Filter Delegate Method

extension ProductListingViewController: seltedFilterDelegate {
    func shopSeltedFiltersOptions(_ filterVC: NewFilterVC, didUpdateOptionRow seletedFilter: ShopDetailListingFilterModel, isFilterUpdated: Bool, isApplied: Bool) {
        
    }
    
    func seltedFiltersOptions(_ filterVC: NewFilterVC, didUpdateOptionRow seletedFilter: ProductListingFilterModel, isFilterUpdated: Bool, isApplied: Bool) {
        self.isApplyProductFilter = isApplied
        if isFilterUpdated == true {
            Utils.showLoading(forTargetVC: self)
            self.viewModel.controller.productFilter = seletedFilter
            self.appliedFilter = seletedFilter
            self.appliedFilter.procat_id = listingId
            self.viewModel.productListingCellVMs.removeAll()
            Utils.showLoading()
            self.viewModel.fetchProductsListing()
        }
        updateFiltersView()
    }
}

//MARK:- ProductListingVM Delegate Methods

extension ProductListingViewController: ProductListingViewModelDelegate {
    func productListingDidRefreshed() {
        self.updateLoadingView(showLoading: false)
        Utils.hideLoading(forTargetVC: self)
        self.updateLoadingView(showLoading: false)
        Utils.hideLoading()
        if viewModel.productListingCellVMs.count > 0 {
            self.navigationItem.rightBarButtonItem?.isEnabled = true
            warningVw.isHidden = true
            vwFilterNew.isHidden =    false
            Utils.removeEmptyIndicationView(inView: self.view)
            self.collectionView.reloadData()
        } else {
            lblproductCount?.attributedText = "\("0") \("app_items".localized)".toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!)
            self.navigationItem.rightBarButtonItem?.isEnabled = false
            warningVw.isHidden = false
            productCountView.isHidden = true
            vwFilterNew.isHidden = isApplyProductFilter == true ? false : true
            Utils.addEmptyIndicationView(inView: self.warningVw, emptyMsgText: "app_no_data_found".localized)
        }
    }
    
    func productListing(_viewModel: ProductListingVM, didFetchProductsSuceesfuly message: String?, indexPaths: [IndexPath]) {
        Utils.hideLoading(forTargetVC: self)
        self.updateLoadingView(showLoading: false)
        Utils.hideLoading()
        
        if viewModel.productListingCellVMs.count > 0 {
            self.navigationItem.rightBarButtonItem?.isEnabled = true
            warningVw.isHidden = true
            vwFilterNew.isHidden = false
            Utils.removeEmptyIndicationView(inView: self.view)
            collectionView.performBatchUpdates({
                self.collectionView.insertItems(at: indexPaths)
            }) { _ in
            }
        } else {
            self.navigationItem.rightBarButtonItem?.isEnabled = false
            productCountView.isHidden = true
            self.warningVw.isHidden = false
            vwFilterNew.isHidden = isApplyProductFilter == true ? false : true
            Utils.addEmptyIndicationView(inView: self.warningVw, emptyMsgText: "app_no_data_found".localized)
            lblproductCount?.attributedText = "\("0") \("app_items".localized)".toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!)
        }
    }
    
    func productListing(_viewModel: ProductListingVM, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading(forTargetVC: self)
        self.updateLoadingView(showLoading: false)
        Utils.hideLoading()
        if viewModel.productListingCellVMs.count > 0 {
            self.navigationItem.rightBarButtonItem?.isEnabled = true
            self.warningVw.isHidden = true
            self.vwFilterNew.isHidden = false
            Utils.removeEmptyIndicationView(inView: self.view)
            self.collectionView.reloadData()
        } else {
            self.navigationItem.rightBarButtonItem?.isEnabled = false
            self.warningVw.isHidden = false
            vwFilterNew.isHidden = isApplyProductFilter == true ? false : true
            productCountView.isHidden = true
            lblproductCount?.attributedText = "\("0") \("app_items".localized)".toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!)
            Utils.addEmptyIndicationView(inView: self.warningVw, emptyMsgText: "app_no_data_found".localized)
        }
    }    
}
