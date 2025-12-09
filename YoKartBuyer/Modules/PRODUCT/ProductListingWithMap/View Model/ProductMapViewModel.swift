import Foundation
import GoogleMaps
import CoreLocation

enum FilterResponseType: Int {
    case FILTER_POSITION_DEFAULT = 0
    case FILTER_POSITION_ALTERNATE
}
//FILTER_TYPE_CONDITION = 6;
//FILTER_TYPE_AVAILABILITY = 7;


enum FilterType: Int, CaseIterable {
    case category
    case brands
    case options
    case sortby
    case price
    case condition
    case availabilte
    
    var title: String {
        switch self {
        case .sortby:
           return "app_sort_by".localized
        case .brands:
            return "app_brands".localized
        case .category:
            return  "app_category".localized
        case .price:
            return  "app_price".localized
        case .options:
            return  "app_options".localized
        case .condition:
            return  "app_condition".localized
        case .availabilte:
            return  "app_availabilty".localized
        }
    }
}

enum SortingOptions : Int , CaseIterable {
    case popular = 1
    case rating
    case lowToHight
    case hightToLow
    case none

    var title: String {
        switch self {
        case .popular:
            return "app_popular".localized
        case .rating:
            return "app_rating".localized
        case .lowToHight:
            return "app_price_low_to_high".localized
        case .hightToLow:
            return "app_price_high_to_low".localized
        case .none:
            return "".localized
        }
    }
}

enum  selectedFilterOption: String {
    case popular = "popularity_desc"
    case rating = "rating_desc"
    case lowToHight = "price_asc"
    case hightToLow = "price_desc"
}
 

protocol ProductMapViewModelDelegate: NSObject {
    func getFilters(_manager: ProductMapViewModel, didGetListSuccessfully message: String)
    func getFilters(_manager: ProductMapViewModel, didGetErrorWithMessage error: YKApiError)
    
    func productListing(_manager: ProductMapViewModel, didGetError error: YKApiError)
    func productListing(_manager: ProductMapViewModel, didGetSuccessProductListing message: String)
    
    func refreshSlotsData()
    func update(slotIndex: Int?, pageIndex:Int)
    
}

struct MapMarkerData {
    var tag : Int?
    var marker : GMSMarker
    var price : String
    var location: CLLocationCoordinate2D?
    
    init(index: Int, marker: GMSMarker, price: String,location: CLLocationCoordinate2D) {
        self.tag = index
        self.marker = marker
        self.price = price
        self.location = location
    }
}

class ProductMapViewModel {
    
    //MARK:- VARIABLE'S
    
    var productListingVM : [MapProductsVM] = []
    var slotProductListingVM : [MapProductsVM]?
    var filterVms: [FilterMapVM] = []
    var seletedSortingOption: SortingOptions?
    private var newFilters : YKGetProductListFilter!
    weak var delegate: ProductMapViewModelDelegate?
    var filtersModel = ProductListingFilterModel()
    var productDataModel: WishListModel?
    var canRequestNextPage: Bool {
        return manager.apiInProgress == false
    }
    
    var selectedProductItem: MapProductsVM?
    
    private  lazy var wishListManagr: AddWishListManager = {
        return AddWishListManager()
    }()
    
    lazy var manager: ProductMapManager = {
        let manager = ProductMapManager(withDelegate: self)
        return manager
    }()
    
    private weak var delegateVC : ProductMapViewController?
    
    init(withDelegate: ProductMapViewModelDelegate, delegate : ProductMapViewController, model: ProductListingFilterModel) {
        self.filtersModel = model
        self.delegate = withDelegate
        self.delegateVC = delegate
    }
    
    //MARK:- Set ContactView ModelData
    func getFiltersData() {
        manager.getFilterReqModel.position = FilterResponseType.FILTER_POSITION_ALTERNATE.rawValue
        manager.getFilterReqModel.sortBy = filtersModel.sortByKey
        manager.getFilterReqModel.keyword = filtersModel.keyword
        manager.getFilterReqModel.category = filtersModel.categoryID?.toString
        manager.getFilterReqModel.brand_id = filtersModel.brandID
        Utils.showLoading()
        manager.getFiltersList()
    }
    
    func getFilteredProduct(showLoding:Bool = false, page: Int? = nil) {
        if showLoding {
            Utils.showLoading(forTargetVC: self.delegateVC)
        }
        if let pageNo = page {
            manager.productFilter.page = pageNo // Get data for selected page
        }
        manager.productFilter = self.filtersModel
        manager.getFilteredProducts()
    }
    
    private func UpdateSortByOption() {
        let sortByString = manager.getFilterReqModel.sortBy
        if sortByString == selectedFilterOption.popular.rawValue {
            self.seletedSortingOption = .popular
        }else  if sortByString == selectedFilterOption.rating.rawValue {
            self.seletedSortingOption = .rating
        }else if sortByString == selectedFilterOption.lowToHight.rawValue {
            self.seletedSortingOption = .lowToHight
        }else if sortByString == selectedFilterOption.hightToLow.rawValue {
            self.seletedSortingOption = .hightToLow
        }
    }
    
    func updateSlotProductListing(slotModel: SlotListingModel = SlotListingModel()) {
        if slotModel.slotFirstIndex != 0 {
            slotProductListingVM?.removeAll()
            for (index, _) in self.productListingVM.enumerated() {
                if index >= slotModel.slotFirstIndex && index <= slotModel.slotLastIndex { // Check if index exist in between First and last index point then appeand in vertical list model
                    
                    let dataModel = self.productListingVM[index - 1]
                    slotProductListingVM?.append(dataModel) // Append element in vertical list
                    continue
                }
            }
        } else {
            if productDataModel?.page?.toInt == 1 { // If first page just append new data in slot listing model
                slotProductListingVM = self.productListingVM
            }
        }
        
        // Added Latitude and Longitude for show shop marker
        guard let slotProductListingVM = slotProductListingVM else { return }
        for (index, object) in slotProductListingVM.enumerated() {
            if let shopLatitude =  (object.model?.shop_lat ?? "0.0").toDouble , let shopLongitude =  (object.model?.shop_lng ?? "0.0").toDouble {
                let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: object.model?.theprice ?? "0.0")
                let mapData = MapMarkerData.init(index: index, marker: GMSMarker(), price: discountPrice ?? "0.0", location: CLLocationCoordinate2D(latitude: shopLatitude, longitude: shopLongitude))
                self.slotProductListingVM?[index].mapMarkersData = mapData
            }
        }
        self.delegate?.refreshSlotsData()
    }
    
    func updateProductListing() {
        self.productDataModel = manager.productDataModel
        if productDataModel?.page?.toInt == 1 {
            self.productListingVM = []
            if let products = manager.productDataModel?.products, products.count > 0 {
                self.productListingVM = products.map({MapProductsVM(model: $0, currencySymbol: manager.productDataModel?.currencySymbol ?? "")})
                self.updateSlotProductListing()
            } else {
                self.slotProductListingVM?.removeAll()
                self.delegate?.refreshSlotsData()
            }
        } else {
            if let products = manager.productDataModel?.products, products.count > 0 {
                let dataModel = products.map({MapProductsVM(model: $0, currencySymbol: manager.productDataModel?.currencySymbol ?? "")})
                self.productListingVM.append(contentsOf: dataModel)
            } else {
                self.slotProductListingVM?.removeAll()
                self.delegate?.refreshSlotsData()
            }
        }
    }
    
    func updateFilterData() {
        self.filterVms.removeAll()
      
        if let categories = manager.filtersDataModel?.filters?.first(where: {$0.type == .categories})?.categoriesArr, categories.count > 0 {
            var categoriesArr : [CategoryModel]  = []
            categoriesArr = categories
            for category in categoriesArr {
                for selectedItems in filtersModel.seletedCategory {
                    if category.prodcat_id == selectedItems.seletedId {
                        category.isSeletedItem = true
                    }
                }
            }
            let isCategoryFitlerApplied: Bool = filtersModel.seletedCategory.count > 0 ? true : false
            self.filterVms.append(FilterMapVM.init(isSelected: isCategoryFitlerApplied, category: categoriesArr.map({ CategoryCellVM(model: $0)}), title: manager.filtersDataModel?.filters?.first(where: {$0.type == .categories})?.title ?? ""))
        }
        
        if let brands = manager.filtersDataModel?.filters?.first(where: {$0.type == .brands})?.brandsArr, brands.count > 0 {
            var brandsArr : [BrandsModel] = brands
            for (index,brand) in brandsArr.enumerated() {
                for selectedBrand in filtersModel.seletedbrands {
                    if brand.brand_id == selectedBrand.brand_id {
                       // brand.isSeletedBrand = true
                        brandsArr[index].isSeletedBrand = true
                    }
                }
            }
            let isBrandFitlerApplied: Bool = filtersModel.seletedbrands.count > 0 ? true : false
            self.filterVms.append(FilterMapVM.init(isSelected: isBrandFitlerApplied, brand: brandsArr.map({ BrandCellVM(model: $0)}), title: manager.filtersDataModel?.filters?.first(where: {$0.type == .brands})?.title ?? ""))
        }
        
        
        if let sortBy = manager.filtersDataModel?.filters?.first(where: {$0.type == .sortBy})?.sortBy, sortBy.count > 0 {
            let sortBySelected = ((manager.getFilterReqModel.sortBy?.emptyIsNIL) != nil) ? true : false
            var sortByArray = sortBy
            if let index = sortByArray.firstIndex(where: {$0.value == manager.getFilterReqModel.sortBy}) {
                sortByArray[index].isSeleted = true
            }
            self.filterVms.append(FilterMapVM.init(isSelected: sortBySelected, sortingOptions: sortByArray.map({SortByCellVm(model: $0)}), title: manager.filtersDataModel?.filters?.first(where: {$0.type == .sortBy})?.title ?? ""))
        }
        
        if let price = manager.filtersDataModel?.filters?.first(where: {$0.type == .price})?.priceArr?.first {
            var isPriceSelected: Bool = false
            if let minPrice = price.minPrice?.emptyIsNIL, let maxPrice = price.maxPrice?.emptyIsNIL {
                if let selectedMinPrice = filtersModel.minPriceRange, (selectedMinPrice != minPrice), let selectedMaxPrice = filtersModel.maxPriceRange?.emptyIsNIL, selectedMaxPrice != maxPrice {
                    isPriceSelected = true
                }
                self.filterVms.append(FilterMapVM.init(isSelected: isPriceSelected, price: price, title: manager.filtersDataModel?.filters?.first(where: {$0.type == .price})?.title ?? ""))
            }
        }
        
        if let filterOptions = manager.filtersDataModel?.filters?.filter({$0.type == .options  }), filterOptions.count > 0 {
                filterOptions.forEach({ (options) in
                let singleOptionValue = options.mapOptions?.map({ OptionsCellVM(model: $0) })
            
                    var isOptionSelected: [Bool] = []
                    let mapOptions : [Values] = options.mapOptions ?? [Values]()
                    for mapOption in mapOptions {
                        for selectedOption in filtersModel.otherSelectedFilters {
                            if mapOption.optionvalue_id?.toInt == selectedOption {
                                isOptionSelected.append(true)
                            }
                        }
                    }
                    
                    let isFilterApplied: Bool = isOptionSelected.count > 0 ? true : false
                    let optionCellVM = FilterMapVM(isSelected: isFilterApplied, options: singleOptionValue, title: options.title ?? "")
                    self.filterVms.append(optionCellVM)
            })
        }
    }
    
    func createNewWishList(selproductId: String, wishlistName: String) {
        Utils.showLoading()
        self.wishListManagr.createNewWishList(selproductId: selproductId, title: wishlistName) { (wishListId, sucess) in
            Utils.hideLoading()
            if sucess {
                
                guard let index =  self.productListingVM.firstIndex(where: { $0.model?.selprod_id == selproductId}) else { print("index not found"); return  }
                self.productListingVM[index].wishlistId = wishListId
                let changeValue =  self.productListingVM[index].isWishList == "0" ? "1" : "0"
                self.productListingVM[index].isWishList = changeValue

                /// Need to call refresh cell for that index
                if let slotIndex = self.slotProductListingVM?.firstIndex(where: {$0.model?.selprod_id == self.productListingVM[index].model?.selprod_id }) {
                    self.slotProductListingVM?[slotIndex] = self.productListingVM[index] // updated content in slots array also
                    self.delegateVC?.update(slotIndex: slotIndex, pageIndex: index)
                }else {
                    self.delegateVC?.update(slotIndex: nil, pageIndex: index)
                }
            }
        }
    }
    
    
    func addRemoveWishListItem(item: WishItemModel) {
        Utils.showLoading()
        self.wishListManagr.wishListToggleItem(item: item) { (sucess) in
            Utils.hideLoading()
            if sucess {
                
                guard let index =  self.productListingVM.firstIndex(where: { $0.model?.selprod_id == item.productId}) else { print("index not found"); return }
                let changeValue =  self.productListingVM[index].isWishList == "0" ? "1" : "0"
                let wishListId = item.rowAction == 0 ? nil : item.wishListId
                self.productListingVM[index].wishlistId = wishListId
                self.productListingVM[index].isWishList = changeValue
                if let slotIndex = self.slotProductListingVM?.firstIndex(where: {$0.model?.product_id == self.productListingVM[index].model?.product_id }) {
                    self.slotProductListingVM?[slotIndex] = self.productListingVM[index] // updated content in slots array also
                    self.delegateVC?.update(slotIndex: slotIndex, pageIndex: index)
                }else {
                    self.delegateVC?.update(slotIndex: nil, pageIndex: index)
                }
            }
        }
    }
    
    func addRemovefavouriteItem(selproductId: String, rowAction: Int) {
        Utils.showLoading()
        self.wishListManagr.FavouriteToggleItem(rowAction: rowAction, selproductId: selproductId) { (sucess) in
            Utils.hideLoading()
            if sucess {
                let favId = rowAction == 1 ? "1" : "0"
                
                guard let index =  self.productListingVM.firstIndex(where: { $0.model?.selprod_id == selproductId}) else { print("index not found"); return }
                self.productListingVM[index].favouriteId = favId
                
                // updated content in slots array also
                if let slotIndex = self.slotProductListingVM?.firstIndex(where: {$0.model?.selprod_id == self.productListingVM[index].model?.selprod_id }) {
                    self.slotProductListingVM?[slotIndex] = self.productListingVM[index]
                    self.delegateVC?.update(slotIndex: slotIndex, pageIndex: index)
                }else {
                    self.delegateVC?.update(slotIndex: nil, pageIndex: index)
                }
            }
        }
    }
    
}

//MARK:- ProductMapManagerDelegate
extension ProductMapViewModel: ProductMapManagerDelegate{
    
    func productListing(_manager: ProductMapManager, didGetError error: YKApiError) {
        self.delegate?.productListing(_manager: self, didGetError: error)
    }
    
    func productListing(_manager: ProductMapManager, didGetSuccessProductListing message: String) {
        self.updateProductListing()
        self.delegate?.productListing(_manager: self, didGetSuccessProductListing: message)
    }
    
    func getFilters(_manager: ProductMapManager, didGetListSuccessfully message: String) {
        updateFilterData()
        self.delegate?.getFilters(_manager: self, didGetListSuccessfully: message)
    }
    func getFilters(_manager: ProductMapManager, didGetErrorWithMessage error: YKApiError) {
        self.delegate?.getFilters(_manager: self, didGetErrorWithMessage: error)
    }
}
