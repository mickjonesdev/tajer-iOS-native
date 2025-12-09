//
//  PaymentSummarySectionViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/26/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

enum PaymentSummarySection {
    case rewardsPoints
    case walletMoney
    case addCardForm
    case saveCardList
    case activePlugins
    case priceDetailsArray
    case billingAddress
}


class PaymentSummarySectionViewModel {
    var sectiontype: PaymentSummarySection
    var rewardsPoint: RewardsPointsViewModel?
    var wallet: WalletMoneyViewModel?
    var saveCard: [SavedCardListViewModel]?
    var paymentGateways: [PaymentGatewaysViewModel]?
    var priceDetails: [PriceDetail]?
    var billingDetails: AddressCellVM?
   
    
    init(rewardsPoint:RewardsPointsViewModel?) {
        self.sectiontype = .rewardsPoints
        self.rewardsPoint = rewardsPoint
    }
    
    init(wallet: WalletMoneyViewModel) {
        self.sectiontype = .walletMoney
        self.wallet = wallet
    }
    
    init(saveCard: [SavedCardListViewModel]?) {
        self.sectiontype = .saveCardList
        self.saveCard = saveCard
    }
    
    init(paymentGateways: [PaymentGatewaysViewModel]?) {
        self.sectiontype = .activePlugins
        self.paymentGateways = paymentGateways
    }
    
    init(sectiontype:PaymentSummarySection) {
        self.sectiontype = sectiontype
    }
    
    init(priceDetails: [PriceDetail] ) {
        self.sectiontype = .priceDetailsArray
        self.priceDetails = priceDetails
    }
    
    init(billingDetails: AddressCellVM? ) {
        self.billingDetails = billingDetails
        self.sectiontype = .billingAddress
    }
    
    
}
