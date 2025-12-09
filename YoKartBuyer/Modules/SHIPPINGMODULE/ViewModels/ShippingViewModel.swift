//
//  ShippingViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol ShippingViewModelDelegate: AnyObject {
    func shippingSummery(_viewModel:ShippingListViewModel, didGetShippingListSucessfully message: String)
    func shipppingSummery(_viewModel:ShippingListViewModel, didGetError error: YKApiError)
    func shippingSummary(_viewModel: ShippingListViewModel,didShippingChargesApplySuccessfully message: String)
    func applyRemovePromoCode(_viewModel: ShippingListViewModel, message: String)

}


class ShippingListViewModel {
    
    weak var delegate : ShippingViewModelDelegate?
    var shippingSummeryModel: ShippingDataBaseModel?
    var shippingSectionVM:[ShippingSummeraySectionVM] = []
    var productItems : [ProductItems]?
    
    lazy var controller: ShippingListManager = {
        let manager = ShippingListManager(withDelegate: self)
        return manager
    }()
    
    
    init(withDelegate delegate: ShippingViewModelDelegate) {
        self.delegate = delegate
    }
    
    func fetchShippingSummary(fulfilmentType: Int,conditionType:String,condition:[String:String]) {
        Utils.showLoading()
        controller.shippingShummeryAPI(fulfilmentType: fulfilmentType, conditionType: conditionType, condition: condition)
    }
    
    func shippingChargeSummary(charges: JSONDictionary) {
        Utils.showLoading()
        controller.shippingChargeSummary(shippingCharges: charges)
        
    }
    
    func applyPromoCode(code: String, message: String) {
        for (index,cartSection) in shippingSectionVM.enumerated() {
            if cartSection.type == .coupon {
                shippingSectionVM[index].promoCode?.couponCode = code
            }
        }
        
        if let priceDetails = controller.cartupdateModel?.priceDetail ,  priceDetails.count != 0 {
            shippingSummeryModel?.priceDetail?.removeAll()
            shippingSummeryModel?.priceDetail = priceDetails
            shippingSummeryModel?.netPayable = controller.cartupdateModel?.netPayable
        }
        self.delegate?.applyRemovePromoCode(_viewModel: self, message: message)
    }
    
    
    func removePromoCode(message: String) {
        for (index,cartSection) in shippingSectionVM.enumerated() {
            if cartSection.type == .coupon {
                shippingSectionVM[index].promoCode?.couponCode = nil
            }
        }
        shippingSummeryModel?.netPayable = controller.cartupdateModel?.netPayable
        shippingSummeryModel?.priceDetail = controller.cartupdateModel?.priceDetail
        self.delegate?.applyRemovePromoCode(_viewModel: self, message: message)
    }

    
    func applyPromoCode(fulfilmentType: Int, couponCode: String) {
        controller.applyPromoCode(fulfilmentType: fulfilmentType, couponCode: couponCode)
    }
    
    func removePromoCode(fulfilmentType: Int) {
        controller.removePromoCode(fulfilmentType: fulfilmentType)
    }
    
    func createTableviewSections() {
        shippingSectionVM = []
        shippingSummeryModel = controller.shippingSummeryDetails
        productItems = controller.shippingSummeryDetails?.productItems
        
        if let productItems = controller.shippingSummeryDetails?.productItems, productItems.count != 0 {
            let shopsCellVMs = productItems.map({ ShippingSummarySectionsCellVms(shopDataModel: $0) })
            let productSection = ShippingSummeraySectionVM(shopsCellVMs: shopsCellVMs)
            let shippingAddress = ShippingSummeraySectionVM(type: .address, address: controller.shippingSummeryDetails?.addresses)
            shippingSectionVM.append(productSection)
            shippingSectionVM.append(shippingAddress)
        }
        
        if let shippingGuidelines = controller.shippingSummeryDetails?.shippingGuidelines {
            let guideLineSection = ShippingSummeraySectionVM(shippingGuidelines: shippingGuidelines)
            shippingSectionVM.append(guideLineSection)
        }
        
        let promoCode = controller.shippingSummeryDetails?.cartSummary?.cartDiscounts.map({ CartDiscountCellViewModel(discountModel: $0) })
        let coupon = ShippingSummeraySectionVM(type: .coupon,promoCode: promoCode)
        
        let priceSectionVM = CartPriceSummarySectionsViewModel(priceDetails: controller.shippingSummeryDetails?.priceDetail ?? [])
        let priceSection = ShippingSummeraySectionVM(priceSectionVM: priceSectionVM)

        shippingSectionVM.append(coupon)
        shippingSectionVM.append(priceSection)

        
        let taxView = ShippingSummeraySectionVM(type: .tax)
        shippingSectionVM.append(taxView)

        
        // Notify delegate that shipping summary was successfully fetched
        self.delegate?.shippingSummery(_viewModel: self, didGetShippingListSucessfully: "")
    }
}

//MARK:- Shipping Manager Delegate

extension ShippingListViewModel: ShippingListManagerDelegate {
    func promoCode(_manager: ShippingListManager, applyPromoCodeSucessfully message: String, promoCode: String) {
        applyPromoCode(code: promoCode, message: message)
    }
    
    func promoCode(_manager: ShippingListManager, didGetError error: YKApiError) {
        //
    }
    
    func promoCode(_manager: ShippingListManager, removePromoCodeSucessfully message: String) {
        removePromoCode(message: message)
    }
    
    func shippingList(_manager: ShippingListManager, didgetShippingSummarySucessfully message: String) {
        createTableviewSections()
    }
    
    func shippingList(_manager: ShippingListManager, didGetError error: YKApiError) {
        self.delegate?.shipppingSummery(_viewModel: self, didGetError: error)
    }
    
    func shippingList(_manager: ShippingListManager, didShippingChargesApplySuccessfully message: String) {
         self.delegate?.shippingSummary(_viewModel: self, didShippingChargesApplySuccessfully: message)
    }
    

    
}


class ShippingSummarySectionsCellVms {
    var sectionTitle: String?
    var shopProductsGroups: [CartShopProductGroup]
    
    init(sectionTitle: String, shopProductsGroups: [CartShopProductGroup]) {
        self.sectionTitle = sectionTitle
        self.shopProductsGroups = shopProductsGroups
    }
    
    init(shopDataModel: ProductItems) {
        self.sectionTitle = shopDataModel.title
        self.shopProductsGroups = shopDataModel.data?.compactMap({ CartShopProductGroup(product: $0) }) ?? []
    }
}

class CartPriceSummarySectionsViewModel {
    var priceDetails: [PriceDetail]?
    
    init(priceDetails: [PriceDetail]) {
        self.priceDetails = priceDetails
    }
}

class CartShopProductGroup {
    var products: [CartShopProduct]
    var shippingType: ProductsShippingType
    var availableShippings: [RatesDataArrya]
    var combineItemsCode: String?
    
    var selectedShipping: RatesDataArrya?
    var selectedShippingText: String {
        return orderType == 4 ? "\(selectedShipping?.title ?? "")" : "\(selectedShipping?.title ?? "")(\(selectedShipping?.cost ?? ""))"
    }
    
//    var selectedShippingText: String {
//        get {
//            return "\(selectedShipping?.title ?? "")(\(selectedShipping?.cost ?? ""))"
//        }
//        set {
//            // Just store whole newValue as title, if cost doesn't matter
//            selectedShipping?.title = newValue
//            selectedShipping?.cost = ""
//        }
//    }

    
    init(products: [CartShopProduct], shippingType: ProductsShippingType, availableShippings: [RatesDataArrya], combineItemsCode: String?) {
        self.products = products
        self.shippingType = shippingType
        self.availableShippings = availableShippings
        self.combineItemsCode = combineItemsCode
        
    }
    
    init?(product: ProductShipingModel) {
        guard let products = product.products?.map({ CartShopProduct(productModel: $0) }) else {
            return nil
        }
        self.shippingType = product.shipLevel
        self.availableShippings = product.rates?.data ?? []
        self.combineItemsCode = product.rates?.code
        self.products = products
    }
}

class CartShopProduct {
    var productImageURL: URL?
    var productTitle: String?
    var options: String?
    var isDigitalProduct: String?
    var ProductsCount:String?
    var productModel: CartItemProductModel?
    var isSelected:Bool = false
    
    init(productImageURL: String?, productTitle: String?,ProductsCount:String?, options: String?, isDigitalProduct:String?,productModel:CartItemProductModel) {
        self.productImageURL = URL(string: productImageURL ?? "")
        self.productTitle = productTitle
        self.options = options
        self.ProductsCount = ProductsCount
        self.isDigitalProduct = isDigitalProduct
        self.productModel = productModel
    }
    
    convenience init(productModel: CartItemProductModel) {
        let options = productModel.options?.map({($0.option_name ?? "") + ":" + ($0.optionvalue_name ?? "")}).joined(separator: ",")
        self.init(productImageURL: productModel.imageUrl, productTitle: productModel.selprod_title, ProductsCount: "", options: options,isDigitalProduct: productModel.is_digital_product,productModel: productModel)
        
    }
}

