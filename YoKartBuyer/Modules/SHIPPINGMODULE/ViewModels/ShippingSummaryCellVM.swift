//
//  ShippingSummaryCellVM.swift
//  YoKartBuyer
//
//  Created by Mac on 10/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


class ShippingSummaryItemCellVM {
    var products: [CartProductCellVM]?
    var rates : RatesDataArrya?
    var shipLevel : String?
    
    init(products: [CartProductCellVM],type: String, rates: RatesDataArrya?) {
        self.products = products
        self.rates = rates
        self.shipLevel = type
    }
    
    init(productItems: [CartItemProductModel]) {
        self.products = productItems.map({CartProductCellVM(model: $0, cartType: .addPromoCode, currency: "")})
    }
    
    
}
