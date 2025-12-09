import Foundation
import UIKit
import GoogleMaps
import FittedSheets

class ProductMapViewController: BaseVC {
    
    // Mark:- IBOulet's
    @IBOutlet private weak var mapView: GMSMapView!
    //@IBOutlet private weak var filtersCollectionView: UICollectionView!
    @IBOutlet private weak var productListingCollectionView: UICollectionView!
    @IBOutlet private weak var filtersContainerView: UIView!
    @IBOutlet private weak var mapViewBottomAnchor: NSLayoutConstraint!
    @IBOutlet private weak var btnSelectLocation: UIButton!
    @IBOutlet private weak var lblLocation: UILabel!
    
    @IBOutlet weak var sortByAppliedView: MSBView!
    @IBOutlet weak var filterAppliedView: MSBView!
    
    @IBOutlet weak var sortByBtn: UIButton!
    @IBOutlet weak var filterBtn: UIButton!
    // Mark:- Variable's
    private weak var productListVC: ProductsListViewController?
    private var selectedIndex = IndexPath()
    var filtersModel = ProductListingFilterModel()
    var isAppearFortheFirstTime: Bool = true
    
    var seletedSorting = 0
    var isApplyProductFilter: Bool = false
    
    private var horizontalScrollPgeNo  = 1
    lazy var viewModel : ProductMapViewModel = {
        return ProductMapViewModel(withDelegate: self, delegate: self, model: filtersModel)
    }()
    
    // Mark: ViewLifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        _setupHeaderUI()
        updateFiltersView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        if isAppearFortheFirstTime {
            isAppearFortheFirstTime.toggle()
            DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: {
                self.viewModel.getFiltersData() // APi call for get fitlers data
            })
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(true)
        self.navigationController?.navigationBar.isHidden = false
        self.navigationController?.setNavigationBarHidden(false, animated: true)
    }
    
    // Mark:- Geneal Methods
    private func setupUI() {
        
        mapView.delegate = self
        self.productListVC?.tableView.translatesAutoresizingMaskIntoConstraints = false
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        if UserDeafultData.loginToken != nil {
            self.lblLocation.text =  "\("app_deliver_to".localized) \( UserDeafultData.Username ?? "") \( UserDeafultData.geoLocationData?.geoAddress ?? "")"
        } else {
            self.lblLocation.text =  "\("app_deliver_to".localized) \(UserDeafultData.geoLocationData?.geoAddress ?? "")"
        }
      
        filtersContainerView.backgroundColor = .headerBlackColor
        setupCollectionView()
        
        // Present Product lsiting view as sheet
        if let productListVC = AppStoryboard.ShowCategory.instance.instantiateViewController(withIdentifier: String.init(describing: ProductsListViewController.self)) as? ProductsListViewController {
            productListVC.viewModel = self.viewModel
            self.productListVC = productListVC
            productListVC.updateHorizontalListing = {
                (slotListingModel) -> Void in
             //   if self.horizontalScrollPgeNo != slotListingModel.selectedPageNo {
                    self.viewModel.updateSlotProductListing(slotModel: slotListingModel)
                    self.productListingCollectionView.scrollToItem(at: IndexPath(item: 0, section: 0), at: .centeredHorizontally, animated: true)
             //   }
            }
            self.openBottomSheet(from: self, in: self.view, inlineViewConctoller: productListVC)
        }
    }
    
    private func setupCollectionView() {
      //  filtersCollectionView.showsHorizontalScrollIndicator = false
       // filtersCollectionView.register(FiltersCollectionCell.nib, forCellWithReuseIdentifier: FiltersCollectionCell.identifier)
        productListingCollectionView.register(MapProductListCollectionCell.nib, forCellWithReuseIdentifier: MapProductListCollectionCell.identifier)
       // filtersCollectionView.delegate = self
      //  filtersCollectionView.dataSource = self
        productListingCollectionView.delegate = self
        productListingCollectionView.dataSource = self
        productListingCollectionView.backgroundColor = .clear
    }
    
    private func _setupHeaderUI(){
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        filterBtn.setTitle("  " + "app_filter".localized, for: .normal)
        filterBtn.setImage(UIImage(named: "filter_icon"), for: .normal)
        sortByBtn.setTitle("  " + "app_sort_by".localized, for: .normal)
        sortByBtn.tintColor = UIColor.black
        filterBtn.tintColor = UIColor.black
        sortByBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        filterBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
    }
    
    private func updateFiltersView() {
        self.sortByAppliedView.isHidden = seletedSorting != 0 ? false : true
        self.filterAppliedView.isHidden = self.isApplyProductFilter == true ? false : true
        self.view.layoutIfNeeded()
    }
    
    @IBAction func filterBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.Filter.instance
       let filterVC = storyboard.instantiateViewController(withIdentifier: "NewFilterVC") as!  NewFilterVC
           filterVC.filtersModel = filtersModel
        //let filterVC = storyboard.instantiateViewController(withIdentifier: "FilterVC") as!  FilterVC
         //  filterVC.resetFilters = self.viewModel.controller.productFilter
        
        
      // filterVC.appliedFilters = self.appliedFilter
//        filterVC.comeTo = comeTo
       filterVC.delegate = self
        filterVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(filterVC, animated: true)
    }
    
    @IBAction func sortBtnPress(_ sender: Any) {
        
        let alert:UIAlertController = UIAlertController(title: "app_sort_by".localized, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
        let poplular = UIAlertAction(title: "app_popular".localized, style: .default){ UIAlertAction in
//            self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 1
            self.filtersModel.sortByKey = "popularity_desc"
           // self.viewModel.controller.productFilter.sortByKey =
            self.viewModel.getFilteredProduct(showLoding: true, page: 1)
            self.updateFiltersView()
        }
        
        let rating = UIAlertAction(title: "app_rating".localized, style: .default){ UIAlertAction in
           // self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 2
            self.filtersModel.sortByKey = "rating_desc"
            self.viewModel.getFilteredProduct(showLoding: true, page: 1)
            self.updateFiltersView()
        }
        let lowTohigh = UIAlertAction(title: "app_price_low_to_high".localized, style: .default) { UIAlertAction in
          //  self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 3
            self.filtersModel.sortByKey = "price_asc"
            self.viewModel.getFilteredProduct(showLoding: true, page: 1)
            self.updateFiltersView()
        }
        
        let hightolow = UIAlertAction(title: "app_price_high_to_low".localized, style: .default){ UIAlertAction in
          //  self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 4
            self.filtersModel.sortByKey = "price_desc"
            self.viewModel.getFilteredProduct(showLoding: true, page: 1)
            self.updateFiltersView()
        }
        
        let reset = UIAlertAction(title: "app_reset".localized, style: .default){ UIAlertAction in
           // self.viewModel.productListingCellVMs.removeAll()
            self.seletedSorting = 0
            self.filtersModel.sortByKey  = ""
            self.viewModel.getFilteredProduct(showLoding: true, page: 1)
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
    
    
    
    
    private func focusMapToShowAllMarkers() {
        let path = GMSMutablePath()
        if (viewModel.slotProductListingVM?.count ?? 0) > 0 {
            viewModel.slotProductListingVM?.forEach({
                path.add($0.mapMarkersData?.marker.position ?? CLLocationCoordinate2D())
            })
            let bounds = GMSCoordinateBounds(path: path)
            self.mapView!.animate(with: GMSCameraUpdate.fit(bounds, withPadding: 50.0))
        }
    }
    
    private func addMapMarkers() {
        self.mapView.clear()
        guard let slotProductVM = viewModel.slotProductListingVM, slotProductVM.count > 0 else { return }
        for (indx, slotData) in slotProductVM.enumerated() {
            let marker = GMSMarker()
            marker.position = slotData.mapMarkersData?.location ?? CLLocationCoordinate2D()
            //if let icon = UIImage(named: "cluster_marker_icon") {
                marker.userData = indx
                let markerView = MapMarkerView()
            
            
//                        var rect: CGRect =
//                        markerView.lblTitle.frame //get frame of label
//                        rect.size = ( markerView.lblTitle.text?.size(withAttributes: [NSAttributedString.Key.font: UIFont(name:  markerView.lblTitle.font.fontName , size:  markerView.lblTitle.font.pointSize)!]))! //Calculate as per label font
//            markerView.viewWidth.constant = rect.width // set width to Constraint outlet
            
            
            markerView.setTitle(title: slotData.mapMarkersData?.price ?? "0.0")
            let size = markerView.getSizeOFText(text: slotData.mapMarkersData?.price ?? "0.0")
            markerView.frame = CGRect(x: 0, y: 0,   width: size?.width ?? 0, height: size?.height ?? 0)
                marker.iconView =  markerView//UIImageView(image: drawTextT(text: (slotData.mapMarkersData?.price ?? "0.0") as NSString, inImage: icon)).image
           // }
            marker.map = self.mapView
            viewModel.slotProductListingVM?[indx].mapMarkersData?.marker = marker
        }
        
        // Check for show single marker for the first time only
        self.updateMarker(for: 0)
        if let _ = productListingCollectionView.cellForItem(at: IndexPath(row: 0, section: 0)) {
            productListingCollectionView.scrollToItem(at: IndexPath.init(item: 0, section: 0), at: .centeredVertically, animated: true)
        }
    }
    private func addNewMapMarkers() {
        self.mapView.clear()
        guard let slotProductVM = viewModel.slotProductListingVM, slotProductVM.count > 0 else { return }
        for (indx, slotData) in slotProductVM.enumerated() {
            let marker = GMSMarker()
            marker.position = slotData.mapMarkersData?.location ?? CLLocationCoordinate2D()
           // if let icon = UIImage(named: "cluster_marker_icon") {
                marker.userData = indx
                
                let markerView = MapMarkerView()
//            var rect: CGRect =
//            markerView.lblTitle.frame //get frame of label
//            rect.size = ( markerView.lblTitle.text?.size(withAttributes: [NSAttributedString.Key.font: UIFont(name:  markerView.lblTitle.font.fontName , size:  markerView.lblTitle.font.pointSize)!]))! //Calculate as per label font
//            markerView.viewWidth.constant = rect.width // set width to Constraint outlet
            
            markerView.setTitle(title: slotData.mapMarkersData?.price ?? "0.0")
            let size = markerView.getSizeOFText(text: slotData.mapMarkersData?.price ?? "0.0")
            markerView.frame = CGRect(x: 0, y: 0,   width: size?.width ?? 0, height: size?.height ?? 0)
            marker.iconView =  markerView
                
                
               // marker.icon =  UIImageView(image: drawTextT(text: (slotData.mapMarkersData?.price ?? "0.0") as NSString, inImage: icon)).image
           // }
            marker.map = self.mapView
            
            viewModel.slotProductListingVM?[indx].mapMarkersData?.marker = marker
        }
        
//        // Check for show single marker for the first time only
//        self.updateMarker(for: 0)
//        if let _ = productListingCollectionView.cellForItem(at: IndexPath(row: 0, section: 0)) {
//            productListingCollectionView.scrollToItem(at: IndexPath.init(item: 0, section: 0), at: .centeredVertically, animated: true)
//        }
    }
    
    private func updateMarker(for index: Int) {
        
        // CHANGE COLOR OF ALL MARKER TO BLACK
        self.addNewMapMarkers()
        DispatchQueue.main.async {
           
        
            guard let slotProductVM = self.viewModel.slotProductListingVM, slotProductVM.count > 0 else { return }
        for (inddx, _) in slotProductVM.enumerated() {
            self.viewModel.slotProductListingVM?[inddx].mapMarkersData?.marker.map = nil
           // if let icon = UIImage(named: "cluster_marker_icon") {
                
                let markerView = MapMarkerView()
            
//            var rect: CGRect =
//            markerView.lblTitle.frame //get frame of label
//            rect.size = ( markerView.lblTitle.text?.size(withAttributes: [NSAttributedString.Key.font: UIFont(name:  markerView.lblTitle.font.fontName , size:  markerView.lblTitle.font.pointSize)!]))! //Calculate as per label font
//            markerView.viewWidth.constant = rect.width // set width to Constraint outlet

            markerView.setTitle(title: self.viewModel.slotProductListingVM?[inddx].mapMarkersData?.price ?? "0.0")
            let size = markerView.getSizeOFText(text: self.viewModel.slotProductListingVM?[inddx].mapMarkersData?.price ?? "0.0")
            markerView.frame = CGRect(x: 0, y: 0,   width: size?.width ?? 0, height: size?.height ?? 0)
            self.viewModel.slotProductListingVM?[inddx].mapMarkersData?.marker.iconView =  markerView
                
                
                
                //self.viewModel.slotProductListingVM?[inddx].mapMarkersData?.marker.icon = UIImageView(image: self.drawTextT(text: (self.viewModel.slotProductListingVM?[inddx].mapMarkersData?.price ?? "0.0") as NSString, inImage: icon)).image
          //  }
            self.viewModel.slotProductListingVM?[inddx].mapMarkersData?.marker.zIndex = Int32 ("0.\(inddx)") ?? 0
            self.viewModel.slotProductListingVM?[inddx].mapMarkersData?.marker.map = self.mapView
        }
        
        // UPDATE CURRENTLY SELECTED MARKER COLOR
        CATransaction.begin()
        CATransaction.setValue(5, forKey: kCATransactionAnimationDuration)
            self.viewModel.slotProductListingVM?[index].mapMarkersData?.marker.map = nil
       // if let icon = UIImage(named: "cluster_marker_icon") {
           // self.viewModel.slotProductListingVM?[index].mapMarkersData?.marker.icon = UIImageView(image: self.drawTextT(text: (self.viewModel.slotProductListingVM?[index].mapMarkersData?.price ?? "0.0") as NSString, inImage: icon.withTintColor(.appThemeNavigationColor))).image
            
            
            let markerView = MapMarkerView()
            
//            var rect: CGRect =
//            markerView.lblTitle.frame //get frame of label
//            rect.size = ( markerView.lblTitle.text?.size(withAttributes: [NSAttributedString.Key.font: UIFont(name:  markerView.lblTitle.font.fontName , size:  markerView.lblTitle.font.pointSize)!]))! //Calculate as per label font
//            markerView.viewWidth.constant = rect.width // set width to Constraint outlet
            markerView.setTitle(title: self.viewModel.slotProductListingVM?[index].mapMarkersData?.price ?? "0.0")
            let size = markerView.getSizeOFText(text: self.viewModel.slotProductListingVM?[index].mapMarkersData?.price ?? "0.0")
            markerView.frame = CGRect(x: 0, y: 0,   width: size?.width ?? 0, height: size?.height ?? 0)
           
            self.viewModel.slotProductListingVM?[index].mapMarkersData?.marker.iconView  =  markerView
            
            
            
            
            self.viewModel.slotProductListingVM?[index].mapMarkersData?.marker.zIndex = 1
            self.viewModel.slotProductListingVM?[index].mapMarkersData?.marker.map = self.mapView
            self.mapView.animate(toLocation: self.viewModel.slotProductListingVM?[index].mapMarkersData?.marker.position ?? CLLocationCoordinate2D())
            CATransaction.commit()
       // }
        }
    }
    
    private func getFilteredProducts() {
        self.viewModel.getFilteredProduct()
    }
    
    // Mark:- IBAction's
    private func openSotrByFilterView() {
        let storyboard = AppStoryboard.Filter.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: FilterSortByVC.self)) as!  FilterSortByVC
        if let sortBy = viewModel.filterVms[selectedIndex.row].sortByOptions, let model = sortBy.map({$0.model}) as? [ConditionsArr] {
            filterVC.sortByArray = model
        }
        filterVC.delegate = self
        self.navigationController?.present(filterVC, animated: true, completion: nil)
    }
    
    private func openBrandsFilterView() {
        let storyboard = AppStoryboard.Filter.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: FilterBrandsVC.self)) as!  FilterBrandsVC
        if let brands = viewModel.filterVms[selectedIndex.row].brands, let model = brands.map({$0.model}) as? [BrandsModel] {
            filterVC.brandArray = model
        }
        filterVC.delegate = self
        self.navigationController?.present(filterVC, animated: true, completion: nil)
    }
    
    private func openLocationView() {
        let storyboard = AppStoryboard.Location.instance
        let locationSearchVC = storyboard.instantiateViewController(withIdentifier: "LocationSearchVC") as! LocationSearchVC
        locationSearchVC.isComingFromMapView = true
        locationSearchVC.modalPresentationStyle = .overCurrentContext
        locationSearchVC.hidesBottomBarWhenPushed = true
        locationSearchVC.delegate = self
        self.navigationController?.pushViewController(locationSearchVC, animated: true)
    }
    
    private func openPriceFilterScreen() {
        let storyboard = AppStoryboard.Filter.instance
        if let filterVC = storyboard.instantiateViewController(withIdentifier: String(describing: PriceFilterViewController.self)) as?  PriceFilterViewController {
            filterVC.delegate = self
            filterVC.appliedFilters = self.filtersModel
            filterVC.filterResponseData = self.viewModel.manager.filtersDataModel
            self.navigationController?.present(filterVC, animated: true, completion: nil)
        }
    }
    
    private func openCategoryFilterScreen() {
        let storyboard = AppStoryboard.ShowCategory.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: CategoryFilterVC.self)) as! CategoryFilterVC
        filterVC.isComingfromFilterScreen = true
        filterVC.categoryDelegate = self
        if let category = viewModel.filterVms[selectedIndex.row].category, let model = category.map({$0.model}) as? [CategoryModel] {
            filterVC.categoryArray = model
        }
        self.present(filterVC, animated: true, completion: nil)
    }
    
    private func openOptionsFilterScreen() {
        let storyboard = AppStoryboard.Filter.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: FilterOptionsVC.self)) as! FilterOptionsVC
        filterVC.delegate = self
        if let seletedFilter = viewModel.filterVms[selectedIndex.row].options, let model = seletedFilter.map({$0.model}) as? [Values] {
            filterVC.options = model
            filterVC.appliedFilters.otherSelectedFilters = filtersModel.otherSelectedFilters
        }
        self.present(filterVC, animated: true, completion: nil)
    }
    
    @IBAction func btnSelectLocation(_ sender: UIButton) {
        openLocationView()
    }
    
    @IBAction func btnBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
}

extension ProductMapViewController {
    // Present Bottom Sheet
    private func openBottomSheet(from parent: UIViewController, in view: UIView?, inlineViewConctoller: UIViewController) {
        let useInlineMode = view != nil
        
        func addSheetEventLogging(to sheet: SheetViewController) {
            let previousDidDismiss = sheet.didDismiss
            sheet.didDismiss = {
                print("did dismiss")
                previousDidDismiss?($0)
            }
            
            let previousShouldDismiss = sheet.shouldDismiss
            sheet.shouldDismiss = {
                print("should dismiss")
                return previousShouldDismiss?($0) ?? true
            }
            
            let previousSizeChanged = sheet.sizeChanged
            sheet.sizeChanged = { sheet, size, height in
                // self.mapView.layoutIfNeeded()
                self.focusMapToShowAllMarkers()

                print("Changed to \(size) with a height of \(height)")
                previousSizeChanged?(sheet, size, height)
                
                if sheet.currentSize == .fixed(120) {
                    self.productListingCollectionView.isHidden = false
                    self.view.layoutSubviews()
                    self.mapViewBottomAnchor.constant = 60
                    if self.horizontalScrollPgeNo != self.productListVC?.slotModel.selectedPageNo {
                        self.viewModel.updateSlotProductListing(slotModel: self.productListVC?.slotModel ?? SlotListingModel())
                    }
                    
                    //                    UIView.animate(withDuration: 0.2) {
                    //                        self.view.layoutIfNeeded()
                    //                     //   let zoomOut = GMSCameraUpdate.zoom(to: 8)
                    //                    //    self.mapView.animate(with: zoomOut)
                    //                    }
                    
                }  
                
                else {
                    self.productListingCollectionView.isHidden = true
                    self.mapViewBottomAnchor.constant = self.view.frame.size.height / 2.5
                    self.mapView.animate(toZoom: 5)
                    //                    UIView.animate(withDuration: 0.2) {
                    //                    //    let zoomIn = GMSCameraUpdate.zoom(to: 10.0)
                    //                     //   self.mapView.animate(with: zoomIn)
                    //                    }
                    //                    self.view.layoutIfNeeded()
                }
            }
        }
        
        let sheet = SheetViewController(
            controller: inlineViewConctoller,
            sizes: [.fixed(120), .percent(0.5), .fixed(self.view.frame.size.height - filtersContainerView.frame.size.height - 10)],
            options: SheetOptions(useInlineMode: useInlineMode))
        sheet.allowPullingPastMaxHeight = false
        sheet.allowPullingPastMinHeight = false
        sheet.overlayColor = .clear
        sheet.allowGestureThroughOverlay = true
        sheet.dismissOnPull = false
        sheet.dismissOnOverlayTap = false
        sheet.overlayColor = UIColor.clear
        sheet.cornerRadius = 40
        sheet.pullBarBackgroundColor = .white
        sheet.gripColor = .gray
        
        sheet.contentViewController.view.layer.shadowColor = UIColor.black.cgColor
        sheet.contentViewController.view.layer.shadowOpacity = 0.1
        sheet.contentViewController.view.layer.shadowRadius = 20
        addSheetEventLogging(to: sheet)
        
        if let view = view {
            sheet.animateIn(to: view, in: parent)
        } else {
            parent.present(sheet, animated: true, completion: nil)
        }
    }
}

// Mark:- FilterSortByVCDelegate's
extension ProductMapViewController: FilterSortByVCDelegate {
    func selectedSortByType(type: String) {
        if let sortByKey = type.emptyIsNIL {
            filtersModel.sortByKey = sortByKey
            if let sortBy = viewModel.filterVms[selectedIndex.row].sortByOptions, var model = sortBy.map({$0.model}) as? [ConditionsArr] {
                model.indices.forEach { model[$0].isSeleted = false }
                if let index = model.firstIndex(where: {$0.value == type}) {
                    model[index].isSeleted = true
                }
                viewModel.filterVms[selectedIndex.row].sortByOptions = model.map({SortByCellVm(model: $0)})
            }
            viewModel.filterVms[selectedIndex.row].isFilterApplied = true
            
        } else {
            viewModel.filterVms[selectedIndex.row].sortByOptions?.forEach({$0.isSeleted = false})
            if let sortBy = viewModel.filterVms[selectedIndex.row].sortByOptions, var model = sortBy.map({$0.model}) as? [ConditionsArr] {
                model.indices.forEach { model[$0].isSeleted = false }
                viewModel.filterVms[selectedIndex.row].sortByOptions = model.map({SortByCellVm(model: $0)})
            }
            viewModel.filterVms[selectedIndex.row].isFilterApplied = false
        }
      //  self.filtersCollectionView.reloadData()
        self.viewModel.getFilteredProduct(showLoding: true, page: 1)
    }
}


extension ProductMapViewController: seltedFilterDelegate {
    func shopSeltedFiltersOptions(_ filterVC: NewFilterVC, didUpdateOptionRow seletedFilter: ShopDetailListingFilterModel, isFilterUpdated: Bool, isApplied: Bool) {
        
    }
    
    func seltedFiltersOptions(_ filterVC: NewFilterVC, didUpdateOptionRow seletedFilter: ProductListingFilterModel, isFilterUpdated: Bool, isApplied: Bool) {
        self.isApplyProductFilter = isApplied
        if isFilterUpdated == true {
            Utils.showLoading(forTargetVC: self)
            self.viewModel.filtersModel = seletedFilter
            self.viewModel.getFilteredProduct(showLoding: true, page: 1)
        }
        updateFiltersView()
    }
}

// Mark:- FilterOptionDelegate's
extension ProductMapViewController: FilterOptionDelegate {
    func seltedFiltersOptions(_ filterVC: FilterOptionsVC, didUpdateOptionRow seletedFilter: ProductListingFilterModel, isFitlerReset: Bool) {
        filtersModel.otherSelectedFilters = seletedFilter.otherSelectedFilters
        if isFitlerReset {
            viewModel.filterVms[selectedIndex.row].isFilterApplied = false
        } else {
            viewModel.filterVms[selectedIndex.row].isFilterApplied = true
        }
     //   self.filtersCollectionView.reloadData()
        self.viewModel.getFilteredProduct(showLoding: true, page: 1)
    }
}

// Mark:- CategoryFilterVCDelegate's
extension ProductMapViewController: CategoryFilterVCDelegate {
    func categoryOption(_ cell: CategoryFilterVC, didUpdateOptionRow chooseCategoryItem: [SelectedItemsModel]) {
        if chooseCategoryItem.count > 0 {
            filtersModel.categoryID = chooseCategoryItem[0].seletedId.toInt
            filtersModel.seletedCategory = chooseCategoryItem
            viewModel.filterVms[selectedIndex.row].isFilterApplied = true
            viewModel.filterVms[selectedIndex.row].category?.first(where: {$0.id == chooseCategoryItem[0].seletedId})?.model?.isSeletedItem = true
            
        }else {
            viewModel.filterVms[selectedIndex.row].category?.forEach({$0.isSeleted = false})
            viewModel.filterVms[selectedIndex.row].isFilterApplied = false
        }
       // self.filtersCollectionView.reloadData()
        self.viewModel.getFilteredProduct(showLoding: true, page: 1)
    }
}

// Mark:- PriceFilterViewControllerDelegate's
extension ProductMapViewController: PriceFilterViewControllerDelegate {
    func selectedPrice(minPrice: String, maxPrice: String, isFilterApplied:Bool) {
        self.filtersModel.minPriceRange = minPrice
        self.filtersModel.maxPriceRange = maxPrice
        viewModel.filterVms[selectedIndex.row].isFilterApplied = isFilterApplied
      //  self.filtersCollectionView.reloadData()
        self.viewModel.getFilteredProduct(showLoding: true, page: 1)
    }
}

// Mark:- selectedBrandsdelegate's
extension ProductMapViewController: selectedBrandsdelegate {
    func seletedBrands(selectedBrands: [BrandsModel]) {
        if let brandsModel = selectedBrands.filter({$0.isSeletedBrand == true }) as? [BrandsModel], brandsModel.count > 0{
            self.filtersModel.seletedbrands = brandsModel
            viewModel.filterVms[selectedIndex.row].isFilterApplied = brandsModel.count > 0 ? true : false
            viewModel.filterVms[selectedIndex.row].brands = selectedBrands.map({BrandCellVM(model: $0)})
        } else {
            viewModel.manager.productFilter.seletedbrands = [BrandsModel]()
            viewModel.filterVms[selectedIndex.row].brands?.forEach({$0.model?.isSeletedBrand = false})
            viewModel.filterVms[selectedIndex.row].isFilterApplied = false
        }
        
      //  self.filtersCollectionView.reloadData()
        self.viewModel.getFilteredProduct(showLoding: true, page: 1)
    }
}

//MARK:- Collection View Delegate Methods
extension ProductMapViewController : UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        if collectionView == filtersCollectionView {
//            let size: CGSize = (viewModel.filterVms[indexPath.row].title).size(withAttributes: [NSAttributedString.Key.font: UIFont.appFont(.NunitoSansSemiBold, size: 13)!])
//            return CGSize(width: size.width + 80 , height: 46)
//        } else {
            return CGSize(width: collectionView.frame.size.width, height: 135)
      //  }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        if collectionView == filtersCollectionView {
//            let filterType = viewModel.filterVms[indexPath.row].type
//            self.selectedIndex = indexPath
//
//            switch filterType{
//            case .sortby:
//                self.openSotrByFilterView()
//            case .brands:
//                self.openBrandsFilterView()
//            case .category:
//                self.openCategoryFilterScreen()
//            case .price:
//                self.openPriceFilterScreen()
//            case .options:
//                self.openOptionsFilterScreen()
//            default: break
//            }
//        } else {
            let selectedItemModel = viewModel.slotProductListingVM?[indexPath.row]
            Utils.topViewController()?.openProductDetailPage(productId: selectedItemModel?.model?.selprod_id ?? "", productName: selectedItemModel?.model?.product_name ?? "", delegate: nil, homeProductModel: nil)
        //}
    }
}

extension ProductMapViewController: UIScrollViewDelegate {

    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        if scrollView == productListingCollectionView {
            let visibleRect = CGRect(origin: productListingCollectionView.contentOffset, size: productListingCollectionView.bounds.size)
            let visiblePoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)
            if let indexPath = productListingCollectionView.indexPathForItem(at: visiblePoint) {
                self.updateMarker(for: indexPath.row)
            }
        }
    }
}

//MARK:- UICollectionViewDataSource
extension ProductMapViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        if collectionView == filtersCollectionView {
//            return viewModel.filterVms.count
//        } else {
            if let slotProdListing = viewModel.slotProductListingVM, slotProdListing.count != 0 {
                self.productListingCollectionView.restore()
            } else {
                self.productListingCollectionView.setEmptyMessage("app_no_data_found".localized)
            }
            return viewModel.slotProductListingVM?.count ?? 0
       // }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        if collectionView == filtersCollectionView {
//            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FiltersCollectionCell.identifier, for: indexPath) as? FiltersCollectionCell else { return UICollectionViewCell() }
//            cell.filterModel = viewModel.filterVms[indexPath.row]
//            return cell
//        } else {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: MapProductListCollectionCell.identifier, for: indexPath) as? MapProductListCollectionCell else { return UICollectionViewCell() }
            let selectedItemModel = self.viewModel.slotProductListingVM?[indexPath.item]
            cell.setupUI(withCellViewModels: selectedItemModel)
            cell.productListingView.addRemoveItemTOFavourite  = {
                (cellVM) -> Void in
                self.viewModel.selectedProductItem = cellVM
                guard let productId = selectedItemModel?.model?.selprod_id else { return }
                if UserDeafultData.isWishlistEnable == "1" {
                    if selectedItemModel?.isWishList != "0" {
                        let wishListModel = WishItemModel(wishListId: "", productId: productId, rowAction: 0)
                        self.viewModel.addRemoveWishListItem(item: wishListModel)
                    } else {
                        Utils.topViewController()?.addProductToWishList(selproductId: productId, delegate: self)
                    }
                } else {
                    let rowAction = selectedItemModel?.favouriteId != "0" ? 0 : 1
                    self.viewModel.addRemovefavouriteItem(selproductId: productId, rowAction: rowAction)
                }
            }
            return cell
        //}
    }
}

extension ProductMapViewController: AddItemtoWishListDelegate, AddNewWishListViewControllerDelegate {
    
    func addItemtoWishList(addProductInNewWishList selproductId: String) {
        Utils.topViewController()?.openAddNewWishListPage(delegate: self)
    }
    
    func addItemtoWishList(additemSucessfully item: MainWishListCellViewModel, selproductId: String?) {
        let wishListId = item.wishListId
        let rowAction = self.viewModel.selectedProductItem?.isWishList != "0" ? 0 : 1
        let wishListModel = WishItemModel(wishListId: wishListId, productId: selproductId ?? "", rowAction: rowAction)
        self.viewModel.addRemoveWishListItem(item: wishListModel)
    }
    
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        guard let selproductId = self.viewModel.selectedProductItem?.model?.selprod_id else { return }
        Utils.showLoading()
        self.viewModel.createNewWishList(selproductId: selproductId, wishlistName: wishListName)
    }
}


//MARK:- ProductMapViewModelDelegate
extension ProductMapViewController: ProductMapViewModelDelegate {
    
    func update(slotIndex: Int?, pageIndex: Int) {
        if let slotIndex = slotIndex {
            let index = IndexPath(item: slotIndex, section: 0)
            self.productListingCollectionView.reloadItems(at: [index])
        }
        let index = IndexPath(item: pageIndex, section: 0)
        self.productListVC?.tableView.reloadRows(at: [index], with: .automatic)
    }
    
    func refreshSlotsData(){
        self.addMapMarkers()
        self.productListingCollectionView.reloadData()
    }
    
    func productListing(_manager: ProductMapViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
    
    func productListing(_manager: ProductMapViewModel, didGetSuccessProductListing message: String) {
        Utils.hideLoading()
      //  self.addMapMarkers()
        self.productListVC?.refreshView()
        self.productListingCollectionView.reloadData()
    }
    
    
    func getFilters(_manager: ProductMapViewModel, didGetListSuccessfully message: String) {
        getFilteredProducts()
      //  self.filtersCollectionView.reloadData()
    }
    
    func getFilters(_manager: ProductMapViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
}

//MARK:- UpdateUserLocationDelegate
extension ProductMapViewController : UpdateUserLocationDelegate {
    func updateUserLocation(_class: LocationSearchVC) {
    }
    
    func updateAddress(selectedAddress: String, coordinates: CLLocationCoordinate2D) {
        lblLocation.text = selectedAddress
        self.viewModel.getFilteredProduct(showLoding: true, page: 1) //Hit api to get products accroding to selected location

    }
}

//MARK:- GMSMapViewDelegate
extension ProductMapViewController: GMSMapViewDelegate {
    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
        mapView.animate(toLocation: marker.position)
        
        guard let slotVM = viewModel.slotProductListingVM, slotVM.count > 0 else { return false}
        for (indexx, slotData) in slotVM.enumerated() {
            if let userData = slotData.mapMarkersData?.marker.userData as? Int, userData == marker.userData as? Int  {
                self.updateMarker(for: indexx)
                productListingCollectionView.scrollToItem(at: IndexPath.init(item: indexx, section: 0), at: .centeredVertically, animated: true)
                break
            }
        }
        NSLog("Did tap a normal marker")
        return false
    }
    
//    private func drawTextT(text:NSString, inImage:UIImage) -> UIImage? {
//
//        let font = UIFont.systemFont(ofSize: 10)
//        let size = inImage.size
//        UIGraphicsBeginImageContext(size )
//        inImage.draw(in: CGRect(x: 0, y: 0, width: size.width   , height: size.height))
//        let style : NSMutableParagraphStyle = NSMutableParagraphStyle.default.mutableCopy() as! NSMutableParagraphStyle
//        style.alignment = .center
//        let attributes:NSDictionary = [ NSAttributedString.Key.font : font, NSAttributedString.Key.paragraphStyle : style, NSAttributedString.Key.foregroundColor : UIColor.white]
//        let textSize = text.size(withAttributes: attributes as? [NSAttributedString.Key : Any] )
//        let rect = CGRect(x: 0, y: 0, width: size.width, height: inImage.size.height)
//        let textRect = CGRect(x: (rect.size.width - textSize.width)/2, y: (rect.size.height - textSize.height)/2 - 2, width: textSize.width, height: textSize.height)
//        text.draw(in: textRect.integral, withAttributes: attributes as? [NSAttributedString.Key : Any]  )
//        let resultImage = UIGraphicsGetImageFromCurrentImageContext()
//        UIGraphicsEndImageContext()
//        return resultImage
//    }
    
    private func drawTextT(text:NSString, inImage:UIImage) -> UIImage? {
        let font = UIFont.systemFont(ofSize: 11)
        let style : NSMutableParagraphStyle = NSMutableParagraphStyle.default.mutableCopy() as! NSMutableParagraphStyle
        style.alignment = .center
        let attributes:NSDictionary = [ NSAttributedString.Key.font : font, NSAttributedString.Key.paragraphStyle : style, NSAttributedString.Key.foregroundColor : UIColor.white ]
        let textSize = text.size(withAttributes: attributes as? [NSAttributedString.Key : Any] )
        let size = CGSize(width:  textSize.width+2, height: inImage.size.height)//inImage.size + textSize
        //inImage.size.width +
        //let size = inImage.size
        // inImage.size.height +
        UIGraphicsBeginImageContext(size)
        inImage.draw(in: CGRect(x: 0, y: 0, width: size.width, height: size.height))
        let rect = CGRect(x: 0, y: 0, width: inImage.size.width, height: inImage.size.height)
        let textRect = CGRect(x: (rect.size.width - textSize.width)/2, y: (rect.size.height - textSize.height)/2 - 2, width: textSize.width, height: textSize.height)
        text.draw(in: textRect.integral, withAttributes: attributes as? [NSAttributedString.Key : Any]  )
        let resultImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return resultImage
    }
}
extension Float {
    var clean: String {
       return self.truncatingRemainder(dividingBy: 1) == 0 ? String(format: "%.0f", self) : String(self)
    }
}
