//
//  ShippingOrderReviewCellViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/12/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


enum ShippingOrderReviewSections {
    case products
    case payment
    case address
    case billingAddress
    case priceDetails
}


class ShippingOrderReviewCellViewModel {
    
    var products: [ShippingOrderItemSectionViewModel]?
    var payment: PaymentModuleCellViewModel?
    var priceDetails:[PriceDetailsCellViewModel]?
    var shippingAddress: ShippingAddressCellViewModel?
    var billingAddressAddress: ShippingAddressCellViewModel?
    var sections: ShippingOrderReviewSections
    
    init(products: [ShippingOrderItemSectionViewModel]) {
        self.products = products
        self.sections = .products
    }
    
    init(shippingAddress: ShippingAddressCellViewModel? ) {
        self.shippingAddress = shippingAddress
        self.sections = .address
    }
    init(billingAddressAddress: ShippingAddressCellViewModel? ) {
        self.billingAddressAddress = billingAddressAddress
        self.sections = .billingAddress
    }
    init(payment: PaymentModuleCellViewModel?) {
        self.payment = payment
        self.sections = .payment
    }
    
    init(priceDetails: [PriceDetailsCellViewModel]?) {
        self.priceDetails = priceDetails
        self.sections = .priceDetails
    }    
}

class ShippingOrderItemSectionViewModel {
    
    var shoptitle: String?
    var cartReviewProducts: [ShippingReviewProductItemViewModel]?
    var currency: String?
    var priceDetails:[PriceDetailsCellViewModel]?
    var productCount: Int? {
        return self.cartReviewProducts?.compactMap({$0.products}).count
    }
    
    init(model: ProductItems?, currency: String?) { // , priceDetails: [PriceDetailsCellViewModel]?
        self.shoptitle = model?.title
        self.currency = currency
        self.cartReviewProducts = model?.data?.map({ ShippingReviewProductItemViewModel(model: $0, currency: currency)})

    }
}


class ShippingRateCellViewModel {
   
    let mshipapi_label   : String?
    let mshipapi_level   : String?
    let selprod_id       : String?
    let mshipapi_type    : String?
    let shipped_by_seller: String?
    let mshipapi_carrier : String?
    let mshipapi_cost    : String?
    let mshipapi_id      : String?
    let mshipapi_code    : String?
    
    
    init(model: RatesDataArrya?) {
        self.mshipapi_label     = model?.mshipapi_label
        self.mshipapi_level = model?.mshipapi_level
        self.selprod_id = model?.selprod_id
        self.mshipapi_type = model?.mshipapi_type
        self.shipped_by_seller = model?.shipped_by_seller
        self.mshipapi_carrier = model?.mshipapi_carrier
        self.mshipapi_cost = model?.mshipapi_cost
        self.mshipapi_id = model?.mshipapi_id
        self.mshipapi_code = model?.mshipapi_code
    }
}

class ShippingReviewProductItemViewModel {
    var shippingType: ProductsShippingType?
    var products: [ShippingOrderReviewProductCellViewModel]?
    var shippingRates: [ShippingRateCellViewModel]?
    var currency: String?
    var shippingRatePrice:String?
    var model: ProductShipingModel?
    
    var chargesCost : String? {
        // let shippingcharges =  self.shippingRates?.map({Double($0.mshipapi_cost ?? "0.0") ?? 0}).reduce(0,+)
        let discountPrice =  model?.rates?.totalShippingCost
        return discountPrice
    }
    
    init(model: ProductShipingModel?, currency: String?) {
        self.model = model
        self.shippingType = model?.shipLevel
        self.currency = currency
        self.products = model?.products?.map({ ShippingOrderReviewProductCellViewModel(productVM: $0)})
        self.shippingRates = model?.rates?.data?.map({ ShippingRateCellViewModel(model: $0) })
        self.shippingRatePrice = ""
    }
}

class ShippingOrderReviewProductCellViewModel {
    
    var productImage: URL?
    var sellProductPrice: String?
    var options: String?
    var title: String?
    var isDigitalProduct: String?
    var isPhysicalProduct: String?
    var price: String?
    var discount : String?
    var qty:String?
    init(productVM: CartItemProductModel) {
        let option = productVM.options?.map({($0.option_name ?? "") + ":" + ($0.optionvalue_name ?? "")}).joined(separator: ",")
        self.productImage  = URL(string: productVM.imageUrl ?? "")
        self.title  = productVM.selprod_title
        self.options          = option
        self.sellProductPrice = productVM.selprod_price
        self.isDigitalProduct = productVM.is_digital_product
        self.isPhysicalProduct = productVM.is_physical_product
        self.price = productVM.theprice
        self.discount = productVM.discount
        self.qty = productVM.quantity
        
        
        
        
    }
}


