//
//  ShippingSummeraySectionVM.swift
//  YoKartBuyer
//
//  Created by Mac on 10/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

enum ShippingSummarySections {
    case products
    case price
    case address
    case shippingGuideLine
    case coupon
    case tax
}


class ShippingSummeraySectionVM {
    
    let type: ShippingSummarySections
    var shopsCellVMs: [ShippingSummarySectionsCellVms] = []
    var priceSectionVM: CartPriceSummarySectionsViewModel?
    var shippingGuidelines: ShippingGuidelines?
    var address: SeletedPickupAddressModel?
    var promoCode: CartDiscountCellViewModel?

    init(shopsCellVMs: [ShippingSummarySectionsCellVms]) {
        self.type = .products
        self.shopsCellVMs = shopsCellVMs
    }
    
    init(priceSectionVM: CartPriceSummarySectionsViewModel? ) {
        self.type = .price
        self.priceSectionVM = priceSectionVM
    }
    // Initializer for shipping guidelines
    init(shippingGuidelines: ShippingGuidelines?) {
        self.type = .shippingGuideLine  // Set type to shipping guidelines
        self.shippingGuidelines = shippingGuidelines
    }
    
    init(type:ShippingSummarySections,address: SeletedPickupAddressModel?) {
       self.type = type
        self.address = address
   }
    
    init(type:ShippingSummarySections,promoCode:  CartDiscountCellViewModel?) {
        self.type = type
        self.promoCode = promoCode
   }

    init(type:ShippingSummarySections) {
        self.type = type
   }
}
