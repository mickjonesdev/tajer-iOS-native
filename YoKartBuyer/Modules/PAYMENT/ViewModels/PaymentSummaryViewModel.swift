//
//  PaymentSummaryViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/26/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol PaymentSummaryViewModelDelegate: AnyObject {
    
    func fetchPaymentSummary(_viewModel: PaymentSummaryViewModel, didFetchPaymentSummarySucessFully message: String)
    func fetchPaymentSummary(_viewModel: PaymentSummaryViewModel, didGetError error: YKApiError)
    func applyOrRemoveWalletMoney(isWallet: Int)
    func removeCard(success: Bool,repsonseMsg: String)
    
}


class PaymentSummaryViewModel {
    
    //MARK:- Variables
    
    weak var delegate: PaymentSummaryViewModelDelegate?
    
    lazy var controller: PaymentSummaryManager = {
        return PaymentSummaryManager(withDelegate: self)
    }()
    
    var paymentSummaryDetails:PaymentSummeryModel?
    var chargeInfoDetails:StripeCardListModel?
    var billingAddressCellVm: AddressCellVM?
    var paymentSummarySectionVms: [PaymentSummarySectionViewModel] = []
    
    //MARK:- INIT
    
    init(withDelegate delegate: PaymentSummaryViewModelDelegate, billingAddressCellVm: AddressCellVM?) {
        self.delegate = delegate
        self.billingAddressCellVm = billingAddressCellVm
    }
    
    //MARK:- Call Manager Class
    
    func fetchPaymentSummary(isWallet: Int, orderId: String,messagesDict:[String : String]) {
         Utils.showLoading()
        controller.fetchPaymentSummary(payFromWallet: isWallet, orderId: orderId,messagesDict: messagesDict)
    }
    
    func removeCard(token: String) {
        Utils.showLoading()
        controller.removeCardId(tokenId: token)
    }
    
    func stripeChargeInfoAPI(orderId: String) {
        Utils.showLoading()
        controller.stripeChargeInfoAPI(orderId: orderId)
    }
    
    
    func applyRewardPoint(point: String, orderId: String, isPayFromWallet: Int) {
        Utils.showLoading()
        controller.applyRedemPoint(point: point, orderId: orderId, isPayFromWallet: isPayFromWallet)
    }
    
    func removeRewardPoint() {
        Utils.showLoading()
        if let oderId = paymentSummaryDetails?.orderId {
            controller.removeRedemPoint(odrId:oderId)
        }
    }
    
    //Create CellView Models
    
    func createPaymentSummaryCellVMs() {
        paymentSummarySectionVms.removeAll()
        var paymentSummarySectionVM: [PaymentSummarySectionViewModel] = []
        
        paymentSummaryDetails = controller.paymentSummaryDetails
        chargeInfoDetails = controller.customerChargeInfoDetails
        
        let  rewards = RewardsPointsViewModel(totalRewardPoint: paymentSummaryDetails?.rewardPoints, useRewardPointInOnetime: paymentSummaryDetails?.canBeUseRP, usingRewardPoinnt: paymentSummaryDetails?.cartSummary?.cartRewardPoints)
        let wallet = WalletMoneyViewModel(userWalletbalnce: paymentSummaryDetails?.userWalletBalance, userDisplayWalletbalnce: paymentSummaryDetails?.displayUserWalletBalance, isUseWalletBalnce:  false)
        var plugins = paymentSummaryDetails?.paymentMethods?.map({ PaymentGatewaysViewModel(pluginModel: $0, isSeletedPaymentMethod: false) })
        let savedCards = chargeInfoDetails?.savedCards?.map({ SavedCardListViewModel(model: $0, isCardSeleted: false, defaultCard: chargeInfoDetails?.defaultSource) })
        
        let rewardsSectionVm = PaymentSummarySectionViewModel(rewardsPoint: rewards)
        let walletSectionVms = PaymentSummarySectionViewModel(wallet: wallet)
        let pulginsSectionVms = PaymentSummarySectionViewModel(paymentGateways: plugins)
        let savecardSectionVms = PaymentSummarySectionViewModel(saveCard: savedCards)
        let addCard = PaymentSummarySectionViewModel(sectiontype: .addCardForm)
        let billingAddress = PaymentSummarySectionViewModel(billingDetails: billingAddressCellVm)
        let price = PaymentSummarySectionViewModel(priceDetails: paymentSummaryDetails?.priceDetail ?? [])
        
        
        if billingAddressCellVm?.address?.addr_id != nil {
            paymentSummarySectionVM.append(billingAddress)
        }
        
        
        if rewards.totalRewardPoint != "0" && rewards.totalRewardPoint != nil {
             paymentSummarySectionVM.append(rewardsSectionVm)
        }
        
//        if (wallet.userWalletbalnce?.toFloat ?? 0) > 0 && wallet.userWalletbalnce != nil {
//
            let splitPayment = plugins?.first(where: {$0.plugin_code == "StripeConnect"})
            if splitPayment?.plugin_code != "StripeConnect" {
//                if paymentSummaryDetails?.userWalletBalance != "0" {
                    paymentSummarySectionVM.append(walletSectionVms)
                }
           // }
       // }
        
        if let saveCardsLits = savedCards , saveCardsLits.count != 0 {
           paymentSummarySectionVM.append(savecardSectionVms)
        }
        
//        if savedCards?.count == 0 || savedCards?.count == nil {
//            if let _ = plugins?.first(where: {$0.plugin_code == "StripeConnect"}) {
//                paymentSummarySectionVM.append(addCard)
//            }
//        }
        
        
//        if let index = plugins?.firstIndex(where: {$0.plugin_code == "StripeConnect" }) {
//            plugins?.remove(at: index)
//        }
//
        if let pluginsList = plugins, pluginsList.count != 0 {
            paymentSummarySectionVM.append(pulginsSectionVms)
        }
        
        if let priceArray = paymentSummaryDetails?.priceDetail, priceArray.count != 0 {
            paymentSummarySectionVM.append(price)
        }
        
        paymentSummarySectionVms = paymentSummarySectionVM
        
         self.delegate?.fetchPaymentSummary(_viewModel: self, didFetchPaymentSummarySucessFully: "")
        
    }
    
    func applyRedemePoint(point: String) {
        for (index,paymentDetails) in paymentSummarySectionVms.enumerated() {
            if paymentDetails.rewardsPoint?.totalRewardPoint != nil {
                paymentSummarySectionVms[index].rewardsPoint?.totalRewardPoint = controller.updatePriceListModel?.rewardPoints
                paymentSummarySectionVms[index].rewardsPoint?.usingRewardPoinnt = point
            }
        }
        
        for (index,paymentDetails) in paymentSummarySectionVms.enumerated() {
            if paymentDetails.priceDetails?.first?.key != nil {
                paymentSummarySectionVms[index].priceDetails = controller.updatePriceListModel?.priceDetail
            }
        }
        
        paymentSummaryDetails?.netPayable = controller.updatePriceListModel?.netPayable
        self.delegate?.fetchPaymentSummary(_viewModel: self, didFetchPaymentSummarySucessFully: "")
    }
    
//    func applyWalletBalance(isWallet: Int) {
//        if isWallet == 1 {
//           for (index,plugins) in paymentSummarySectionVms.enumerated() {
//                if plugins.sectiontype == .activePlugins {
//                    if plugins.paymentGateways?.count != 0 {
//                        paymentSummarySectionVms.remove(at: index)
//                    }
//                }
//            }
//        } else {
//             let plugins = paymentSummaryDetails?.paymentMethods?.map({ PaymentGatewaysViewModel(pluginModel: $0, isSeletedPaymentMethod: false) })
//             let pulginsSectionVms = PaymentSummarySectionViewModel(paymentGateways: plugins)
//             if let pluginsList = plugins, pluginsList.count != 0 {
//               // paymentSummarySectionVM.append(pulginsSectionVms)
//            }
//        }
//    }
    
    
    
    
}

//MARK:- Payment Summary Delegate Manager

extension PaymentSummaryViewModel: PaymentSummaryManagerDelegate {
    func removeCard(success: Bool,responseMsg: String) {
        self.delegate?.removeCard(success: success,repsonseMsg: responseMsg)
    }
    
    func applyRemoveWalletMoneySucessfully(isWallet: Int) {
        self.delegate?.applyOrRemoveWalletMoney(isWallet: isWallet)
    }
    
    func applyRewardPoint(_manager: PaymentSummaryManager, didApplyRedemPointSucessfully message: String) {
         applyRedemePoint(point: message)
    }
    
    func removeRewardPoint(_manager: PaymentSummaryManager, didRemoveRedemPointSucessfully message: String) {
        applyRedemePoint(point: "")
    }
    
    func fetchPaymentSummary(_manager: PaymentSummaryManager, didFetchPaymentSummarySucessFully message: String) {
       createPaymentSummaryCellVMs()
    }
    
    func fetchPaymentSummary(_manager: PaymentSummaryManager, didGetError error: YKApiError) {
        self.delegate?.fetchPaymentSummary(_viewModel: self, didGetError: error)
    }
    
    
}



class RewardsPointsViewModel {
    var totalRewardPoint: String?
    var useRewardPointInOnetime: String?
    var usingRewardPoinnt: String?
    
    init(totalRewardPoint: String?, useRewardPointInOnetime: String?,usingRewardPoinnt: String?) {
        self.totalRewardPoint = totalRewardPoint
        self.useRewardPointInOnetime = useRewardPointInOnetime
        self.usingRewardPoinnt = usingRewardPoinnt
    }
    
}



class WalletMoneyViewModel {
    let userWalletbalnce: String?
    var isUseWalletBalnce: Bool = false
    let userDisplayWalletbalnce: String?
    
    init(userWalletbalnce: String?,userDisplayWalletbalnce: String?, isUseWalletBalnce: Bool) {
        self.userWalletbalnce = userWalletbalnce
        self.userDisplayWalletbalnce = userDisplayWalletbalnce
        self.isUseWalletBalnce = isUseWalletBalnce
    }
    
}

class PaymentGatewaysViewModel {
    var pluginName: String?
    var pluginImage: String?
    var pluginId: String?
    var plugin_code: String?
    var isSeletedPaymentMethod: Bool = false
    var tokens: [CardToken]?

    init(pluginModel: PulginMethods, isSeletedPaymentMethod: Bool) {
        self.pluginName = pluginModel.plugin_name
        self.pluginId = pluginModel.plugin_id
        self.plugin_code = pluginModel.plugin_code
        self.pluginImage = pluginModel.image
        self.isSeletedPaymentMethod = isSeletedPaymentMethod
        self.tokens = pluginModel.tokens
        
        //  add 1 more for other card
        let token = CardToken(cardExpiry: "", cardNumber: "other", token: "", cardType: "", isSeletedPaymentMethod: false)
        if self.tokens?.count == 0 && (self.tokens?.first?.isSeletedPaymentMethod == nil || self.tokens?.first?.isSeletedPaymentMethod == false) {
            self.tokens?.append(token)
            self.tokens?[0].isSeletedPaymentMethod = true
        }
    }
}

struct CardToken: Codable {
    let cardExpiry: String?
    let cardNumber: String?
    let token: String?
    let cardType: String?
    var isSeletedPaymentMethod: Bool? = false
    
    init(cardExpiry: String?, cardNumber: String?, token: String?, cardType: String?, isSeletedPaymentMethod: Bool) {
        self.cardExpiry = cardExpiry
        self.cardNumber = cardNumber
        self.token = token
        self.cardType = cardType
        self.isSeletedPaymentMethod = isSeletedPaymentMethod
    }
}

class SavedCardListViewModel {
    var cardType: String?
    var cardImage: StripeCardType?
    var customerName: String?
    var expireYear: String?
    var expireMonth: String?
    var cardLastDigit: String?
    var cardName: String?
    var cardId: String?
    var isCardSeleted: Bool = false
    
    
    
    init(model: StripeCardModel, isCardSeleted: Bool, defaultCard: String?) {
        self.cardType = model.funding?.uppercased()
        self.customerName = model.name
        self.expireMonth = model.exp_month
        self.expireYear = model.exp_year
        self.cardLastDigit = model.last4
        self.cardImage = model.brand
        self.cardId = model.id
        
        if model.id == defaultCard {
            self.isCardSeleted = true
        } else {
            self.isCardSeleted = false
        }
    }
    
    init() {
        
    }
    
    
}
