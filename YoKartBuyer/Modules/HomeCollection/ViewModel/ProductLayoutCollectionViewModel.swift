//
//  ProductLayoutCollectionViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/21/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

protocol ProductLayoutCollectionViewModelDelegate: AnyObject {
    func fetchProductCollction(_viewModel: ProductLayoutCollectionViewModel, didfetchProductCollectionSucessfully message: String)
    func fetchProductListError(_viewModel: ProductLayoutCollectionViewModel, didGetError error: YKApiError)
    func fetchSponsoredProduct(_viewModel: ProductLayoutCollectionViewModel, didFetchSponsoredproductSucessfully message: String)
    func didFetchCollectionproductList()
}

class ProductLayoutCollectionViewModel {
    
    //MARK:- Variable
    
    weak var delegate: ProductLayoutCollectionViewModelDelegate?
    
    var collectionDetailsVm: FeatureCategoryModel?
    var sponsProductDetailsVm: FeatureCategoryModel?
    var productitemCellVm: [CollectionProductCellViewModel]?
    var sponsProductCellVm: [HomeProductCellViewModel]?
    
   
    lazy var controller: ProductLayoutCollectionManager = {
        return ProductLayoutCollectionManager(withDelegate: self)
    }()
    
    //MARK:- INIT
    
    init(withDelegate delegate: ProductLayoutCollectionViewModelDelegate?) {
        self.delegate = delegate
    }
    
    func fetchCollectionProductListing(collectionId: String) {
        controller.fetchCollectionProductList(collectionId: collectionId)
    }
    
    func fetchSponsProducts() {
        controller.fetchSponsProductListing()
    }
    
    
    
    //Create CellVm
    func creteCollectionCellVms() {
        collectionDetailsVm = controller.collectionDetailsVm
        productitemCellVm = collectionDetailsVm?.collectionItems?.map({ CollectionProductCellViewModel(model: $0, currencySymbol: collectionDetailsVm?.currencySymbol) })
        self.delegate?.fetchProductCollction(_viewModel: self, didfetchProductCollectionSucessfully: "")
    }
    
    func createSponsoredProductCellVm() {
        sponsProductDetailsVm = controller.sponsorCollectionListVm
        sponsProductCellVm = sponsProductDetailsVm?.sponsoredProds?.map({ HomeProductCellViewModel(model: $0, currency: sponsProductDetailsVm?.currencySymbol ?? "$")})
        self.delegate?.fetchSponsoredProduct(_viewModel: self, didFetchSponsoredproductSucessfully: "")
    }
    
    
    
}
 
//Manager Delegate Method

extension ProductLayoutCollectionViewModel: ProductLayoutCollectionManagerDelegate {
    func fetchProductCollction(_manager: ProductLayoutCollectionManager, didfetchProductCollectionSucessfully message: String) {
        creteCollectionCellVms()
    }
    
    func fetchProductListError(_manager: ProductLayoutCollectionManager, didGetError error: YKApiError) {
        self.delegate?.fetchProductListError(_viewModel: self, didGetError: error)
    }
    
    func fetchSponsoredProduct(_manager: ProductLayoutCollectionManager, didFetchSponsoredproductSucessfully message: String) {
        createSponsoredProductCellVm()
    }
    
    
}


class CollectionProductCellViewModel {
    
    let productModel: CategoryData?
    let orginalPrice: String?
    let sellingPrice: String?
    let productImage: String?
    let sellproductTitle: String?
    var isWishList: String?
    var favouriteId: String?
    var discount: String? = ""
    let disCo: Double?
    var wishListId: String?
    let currency: String?
    let isProductAvliable: Bool
    var isSoldOut: Bool? = false
    var isDiscountAvailable: Bool = false
    var productCombinedPrice: NSMutableAttributedString?
    var categoryName: NSMutableAttributedString?
    var ribbons: [Ribbons]?
    var isRibbonAvailable: Bool = false
    
    var originalPriceDouble : Double {
        return orginalPrice?.toDouble ?? 0.0
    }
    var sellingPriceDouble: Double {
        return sellingPrice?.toDouble ?? 0.0
    }
    
    init(model: CategoryData?, currencySymbol: String?) {
        self.categoryName = model?.brand_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 13.0) ?? .systemFont(ofSize: 13.0)).addForgroundColor(.textLightColor)
        self.productModel = model
        self.orginalPrice = model?.selprod_price
        self.sellingPrice = model?.theprice
        self.isWishList = model?.is_in_any_wishlist
        self.productImage = model?.product_image_url
        self.sellproductTitle = model?.selprod_title
        self.favouriteId = model?.ufp_id
        self.wishListId = model?.uwlp_uwlist_id
        self.disCo = 0.0
        self.currency = currencySymbol
        
        if let ribbons = model?.ribbons, ribbons.count > 0 {
            self.isRibbonAvailable = true
            self.ribbons = ribbons
        }
        
        if model?.availableInLocation == "0" {
            self.isProductAvliable = false
        }  else {
            self.isProductAvliable = true
        }
        
        if let discount = model?.discount?.emptyIsNIL {
            self.isDiscountAvailable = true
            self.discount = discount
        } else {
            self.isDiscountAvailable = false
        }
        
        var stockItemsCount = 1
        var selelr_Qty = 0
        if let stockItemsCoun = model?.selprod_stock?.emptyIsNIL {
            stockItemsCount = stockItemsCoun.toInt ?? 0
        }
        
        if let seller_prod_qty = model?.selprod_min_order_qty?.emptyIsNIL {
            selelr_Qty = seller_prod_qty.toInt ?? 0
        }
        
        var isOutOfMinOrderQty = 0
        if let isOutOfMinOrderQtyStr = model?.isOutOfMinOrderQty?.emptyIsNIL {
            isOutOfMinOrderQty = isOutOfMinOrderQtyStr.toInt ?? 0
        }
        
        if stockItemsCount == 0 || isOutOfMinOrderQty != 0 {
            self.isSoldOut = true
        }  else {
            self.isSoldOut = false
        }
        let space = " ".toAttributedString()
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: model?.theprice ?? "")
        productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice?.append(space)
        if isDiscountAvailable == true {
            
            let finalPrice =  Utils.topViewController()?.getFormattedPrice(cost: "\(model?.selprod_price ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice?.append(originalPrice)
            productCombinedPrice?.append(space)
            let discount = (model?.discount ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice?.append(discount)
        }
    }
    
    
}
