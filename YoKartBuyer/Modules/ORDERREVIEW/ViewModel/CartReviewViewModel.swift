//
//  CartReviewViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/7/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol CartReviewViewModelDelegate: AnyObject {
    func fetchPickupCartReviewList(_viewModel: CartReviewViewModel, didfetchpickupReviewListSucessfully message: String)
    func fetchShippingCartReviewList(_viewModel: CartReviewViewModel,didfetchShippingReviewListSucessfully message: String)
    func fetchCartReview(_viewModel: CartReviewViewModel, didGetError error: YKApiError)
    func paymentCharge(_viewModel: CartReviewViewModel, paymentChargeSucessfully message: String)
    func orderPaymentSucess(_viewModel: CartReviewViewModel, orderPlaceSucessfully message: String)
    func confirmOrder(_viewModel: CartReviewViewModel, checkoutConfirmOrderSucessfully message: String)
    func payAmountByWallet(_viewModel: CartReviewViewModel, amountChargefromWalletSucessfully message: String)
    func noCostOrderReviewCheckout(_viewModel: CartReviewViewModel, orderPlaceSucessfully message: String)
}


class CartReviewViewModel {
    
    //MARK:- Variabls
    
    weak var delegate: CartReviewViewModelDelegate?
    
    
    lazy var controller: CartReviewManager = {
        return CartReviewManager(withDelegate: self)
    }()
    
    var pickupOrderReviewSectionVm: [PickupOrderReviewCellViewModel] = []
    var shippingOrderReviewSectionVm: [ShippingOrderReviewCellViewModel] = []
    var pickorderReviewDetails:  PickUpCartSummaryBaseModel?
    var shippingCartOrderReview: ShippingDataBaseModel?
    var stripeCardDetails: StripeCardListModel?
    var isBillingAddressSame:Bool?

    //MARK:- INIT
    
    init(withDelegate delegate: CartReviewViewModelDelegate) {
        self.delegate = delegate
    }
    
    //MARK:- Call Manager Class
    
    
    func fetchPickupOrderReviewListing() {
        Utils.showLoading()
        controller.fetchPickupCartOrderDetails()
    }
    
    func fetchShippingOrderReviewListing() {
        Utils.showLoading()
        controller.fetchShippingCartOrderDetails()
        
    }
    
    
    func stripeConnectChargePayment(orderId: String, cardId: String) {
        Utils.showLoading()
        controller.stripeConnectChargePayment(orderId: orderId, cardId: cardId)
    }
    
    func orderPamentSucess(orderId: String) {
        Utils.showLoading()
        controller.orderPaymentSucess(orderId: orderId)
    }
    
    func confirmOrderCheckout(netAmount: Double, walletBalance: String?, orderType: String, orderId: String, paymentMethodId: String, isUseWallet: String){
        Utils.showLoading()
        controller.confirmOrderCheckout(netAmount: netAmount, walletBalance: walletBalance, orderType: orderType, orderId: orderId, paymentMethodId: paymentMethodId, isUseWallet: isUseWallet)
    }
    
    func noCostChargeCheckout(orderId: String) {
           Utils.showLoading()
           controller.noCostChargeCheckout(orderId: orderId)
       }
    
    
    
 //Make Cell View Models
    
    func createPickupOrderReviewCellVM() {
        pickupOrderReviewSectionVm = []
        pickorderReviewDetails = controller.pickupCartOrderDetails
        if let pickupProductItem = pickorderReviewDetails?.productItems, pickupProductItem.count != 0 {
            let product = pickupProductItem.map({ ProductItemSectionViewModel(model: $0, currency: pickorderReviewDetails?.currencySymbol)})
            let shippingAddress = ShippingAddressCellViewModel(addressModel: pickorderReviewDetails?.addresses)
            let payment = PaymentModuleCellViewModel()
            let priceList = pickorderReviewDetails?.priceDetail?.map({ PriceDetailsCellViewModel(model: $0)})
            
            let productSectionVM = PickupOrderReviewCellViewModel(products: product)
            let shippingAddressSectionVm = PickupOrderReviewCellViewModel(shippingAddres: shippingAddress)
            let paymentSectionVm = PickupOrderReviewCellViewModel(payment: payment)
            let priceSectionVm = PickupOrderReviewCellViewModel(priceDetails: priceList)
            
            pickupOrderReviewSectionVm.append(productSectionVM)
            pickupOrderReviewSectionVm.append(shippingAddressSectionVm)
           // pickupOrderReviewSectionVm.append(paymentSectionVm)
            
            if (pickorderReviewDetails?.orderNetAmount?.toDouble ?? 0.0) > 0.0 {
                pickupOrderReviewSectionVm.append(paymentSectionVm)
            }
            pickupOrderReviewSectionVm.append(priceSectionVm)
        }
         self.delegate?.fetchPickupCartReviewList(_viewModel: self, didfetchpickupReviewListSucessfully: "")
    }
    
    
    
    func createShippingOrderReviewCellVms() {
        shippingOrderReviewSectionVm = []
        shippingCartOrderReview = controller.shippingCartOrderReview
        
        if let product = shippingCartOrderReview?.productItems , product.count != 0 {
            let products = product.map({ShippingOrderItemSectionViewModel(model: $0, currency: shippingCartOrderReview?.currencySymbol)})
            let payment = PaymentModuleCellViewModel()
            let priceDetails = shippingCartOrderReview?.priceDetail?.map({ PriceDetailsCellViewModel(model: $0)})
            let address = ShippingAddressCellViewModel(addressModel: shippingCartOrderReview?.addresses)
            
            
            
            let productSectionVm = ShippingOrderReviewCellViewModel(products: products)
            let paymentSectionVm = ShippingOrderReviewCellViewModel(payment: payment)
            let priceDetilsVm = ShippingOrderReviewCellViewModel(priceDetails: priceDetails)
            let shippingAddressVm = ShippingOrderReviewCellViewModel(shippingAddress: address)
            
            
            shippingOrderReviewSectionVm.append(productSectionVm)
            shippingOrderReviewSectionVm.append(shippingAddressVm)
            
            if !(self.isBillingAddressSame ?? true){
                if let billing = shippingCartOrderReview?.billingAddress{
                    let billingAddress = ShippingAddressCellViewModel(addressModel: billing)
                    let billingAddressVm = ShippingOrderReviewCellViewModel(billingAddressAddress: billingAddress)
                    shippingOrderReviewSectionVm.append(billingAddressVm)
                }
            }
            
            
           // shippingOrderReviewSectionVm.append(paymentSectionVm)
            
            if (shippingCartOrderReview?.orderNetAmount?.toDouble ?? 0.0) > 0.0 {
                shippingOrderReviewSectionVm.append(paymentSectionVm)
            }
            
            shippingOrderReviewSectionVm.append(priceDetilsVm)
        }
        self.delegate?.fetchShippingCartReviewList(_viewModel: self, didfetchShippingReviewListSucessfully: "")
    }
    
    
    
}


//MARK:- Manager Class Delegate Method


extension CartReviewViewModel: CartReviewManagerDelegate {
    
    func noCostOrderReviewCheckout(_manager: CartReviewManager, orderPlaceSucessfully message: String) {
        self.delegate?.noCostOrderReviewCheckout(_viewModel: self, orderPlaceSucessfully: message)
    }
    
    func confirmOrder(_manager: CartReviewManager, checkoutConfirmOrderSucessfully message: String) {
        self.delegate?.confirmOrder(_viewModel: self, checkoutConfirmOrderSucessfully: message)
    }
    
    func payAmountByWallet(_manager: CartReviewManager, amountChargefromWalletSucessfully message: String) {
        self.delegate?.payAmountByWallet(_viewModel: self, amountChargefromWalletSucessfully: message)
    }
    
    func paymentCharge(_manager: CartReviewManager, paymentChargeSucessfully message: String) {
        self.stripeCardDetails = controller.stripeCardInfo
        self.delegate?.paymentCharge(_viewModel: self, paymentChargeSucessfully: message)
    }
    
    func orderPaymentSucess(_manager: CartReviewManager, orderPlaceSucessfully message: String) {
        self.delegate?.orderPaymentSucess(_viewModel: self, orderPlaceSucessfully: message)
    }
    
    func fetchPickupCartReviewList(_manager: CartReviewManager, didfetchpickupReviewListSucessfully message: String) {
        createPickupOrderReviewCellVM()
    }
    
    func fetchShippingCartReviewList(_manager: CartReviewManager, didfetchShippingReviewListSucessfully message: String) {
       createShippingOrderReviewCellVms()
    }
    
    func fetchCartReview(_manager: CartReviewManager, didGetError error: YKApiError) {
        self.delegate?.fetchCartReview(_viewModel: self, didGetError: error)
    }
    
    
}
