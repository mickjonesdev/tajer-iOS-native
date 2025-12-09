import Foundation
import UIKit
import CoreLocation

class FilterMapVM {
    
    var title: String
    var type: FilterType?
    var isFilterApplied: Bool = false
    var brands: [BrandCellVM]?
    var category: [CategoryCellVM]?
    var priceArr : PriceArr?
    var sortByOptions: [SortByCellVm]?
    var options : [OptionsCellVM]?
    var condition : [ConditionCellVM]?
    
    init(isSelected: Bool, sortingOptions: [SortByCellVm], title: String) {
        self.title = title
        self.isFilterApplied = isSelected
        self.type = .sortby
        self.sortByOptions = sortingOptions
    }
    
    init(isSelected: Bool?,price: PriceArr, title: String) {
        self.title = title
        self.type = .price
        self.isFilterApplied = isSelected ?? false
        self.priceArr = price
    }
    
    init(isSelected: Bool?, brand: [BrandCellVM]?, title: String) {
        self.title = title
        self.type = .brands
        self.isFilterApplied = isSelected ?? false
        self.brands = brand
    }
    
    init(isSelected: Bool?, category: [CategoryCellVM]?, title: String) {
        self.title = title
        self.type = .category
        self.isFilterApplied = isSelected ?? false
        self.category = category
    }
    
    init(isSelected: Bool?, options: [OptionsCellVM]?, title: String) {
        self.title = title
        self.isFilterApplied = isSelected ?? false
        self.type = .options
        self.options = options
    }
    init(isSelected: Bool?, condition: [ConditionCellVM]?, title: String) {
        self.title = title
        self.isFilterApplied = isSelected ?? false
        self.type = .condition
        self.condition = condition
    }
//    init(isSelected: Bool?, options: [OptionsCellVM]?, title: String) {
//        self.title = title
//        self.isFilterApplied = isSelected ?? false
//        self.type = .availabilte
//        self.options = options
//    }
}


class MapProductsVM {
    var productName: NSMutableAttributedString?
    var selprodTitle: NSMutableAttributedString?
    var prodtCat: NSMutableAttributedString?
    var productImg: URL?
    var combineProductPrice: NSMutableAttributedString?
    var model: WishListProductsModel?
    var isWishList: String?
    var favouriteId: String?
    var wishlistId: String?
    var mapMarkersData: MapMarkerData?
    
    init(model: WishListProductsModel, currencySymbol: String) {
        self.model = model
        self.wishlistId = model.uwlp_uwlist_id
        self.isWishList = model.is_in_any_wishlist
        self.favouriteId = model.ufp_id
        self.productName = model.product_name?.toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
        self.prodtCat = model.prodcat_name?.toAttributedString().addForgroundColor(.darkGray).setFont(font: UIFont.appFont(.NunitoSansMedium, size: 13.0)!)
        self.selprodTitle = model.selprod_title?.toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!)
        let space = " ".toAttributedString()
        self.productImg = URL(string: model.product_image_url ?? "")
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: model.theprice ?? "")
        self.combineProductPrice = "\( discountPrice ?? "") ".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        if let discount = model.discount?.emptyIsNIL {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(model.selprod_price ?? "")" )
            let orginalPrice = "\( finalPrice ?? "")".toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.lightGray)
            self.combineProductPrice?.append(orginalPrice)
            self.combineProductPrice?.append(space)
            let formattedDiscount = discount.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonbagroundColor)
            self.combineProductPrice?.append(formattedDiscount)
        }
    }
}
