//
//  CartSectionsVM.swift
//  YoKartBuyer
//
//  Created by Mac on 10/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation



class CartSectionsVM {
   
    var type: CartListSectionType
    var cellViewModels: [CartProductCellVM]?
    var promoCode: CartDiscountCellViewModel?
    var shippingGuidelines: ShippingGuidelines?
    var deliveryType: RatesListDataModel?
    var shopsCellVMs: [ShippingSummarySectionsCellVms] = []
    var address: SeletedPickupAddressModel?
    var rewardsPoint: RewardsPointsViewModel?
    var wallet: WalletMoneyViewModel?
    var saveCard: [SavedCardListViewModel]?
    var paymentGateways: [PaymentGatewaysViewModel]?
    var priceDetails: [PriceDetail]?

    
    init(type: CartListSectionType, cellViewModels: [CartProductCellVM] ) {
        self.type = type
        self.cellViewModels = cellViewModels
   }
    
     init(type:CartListSectionType) {
        self.type = type
    }
    
    init(type: CartListSectionType,promoCode: CartDiscountCellViewModel?) {
        self.type = type
        self.promoCode = promoCode
    }
    
    init(type: CartListSectionType,shippingGuidelines: ShippingGuidelines?) {
        self.type = type
        self.shippingGuidelines = shippingGuidelines
    }
    
    init(type:CartListSectionType,deliveryType: RatesListDataModel?) {
        self.type = type
        self.deliveryType = deliveryType
    }

    
    init(shopsCellVMs: [ShippingSummarySectionsCellVms]) {
        self.type = .deliveryType
        self.shopsCellVMs = shopsCellVMs
    }
    
    init(type:CartListSectionType,address: SeletedPickupAddressModel?) {
       self.type = type
        self.address = address
   }

    init(rewardsPoint:RewardsPointsViewModel?) {
        self.type = .rewardsPoints
        self.rewardsPoint = rewardsPoint
    }
    
    init(wallet: WalletMoneyViewModel) {
        self.type = .walletMoney
        self.wallet = wallet
    }
    
    init(saveCard: [SavedCardListViewModel]?) {
        self.type = .saveCardList
        self.saveCard = saveCard
    }
    
    init(paymentGateways: [PaymentGatewaysViewModel]?) {
        self.type = .activePlugins
        self.paymentGateways = paymentGateways
    }

    init(priceDetails: [PriceDetail] ) {
        self.type = .priceDetailsArray
        self.priceDetails = priceDetails
    }
}




