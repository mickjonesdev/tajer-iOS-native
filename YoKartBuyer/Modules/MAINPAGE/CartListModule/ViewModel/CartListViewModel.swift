//
//  CartListViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

var orderType = 5

protocol CartListViewModelDelegate: AnyObject {
    func fetchCartListing(_viewModel: CartListViewModel, didfetchCartListingSuccesfully message: String)
    func fetchCartListing(_viewModel: CartListViewModel, didGetError error: YKApiError)
   /// func fetchCartCouponListing(_viewModel: CartListViewModel, didfetchCartListingSuccesfully message: String)
    func fetchCartCouponListing(_viewModel: CartListViewModel, didGetError error: YKApiError)
    func applyRemovePromoCode(_viewModel: CartListViewModel, message: String)
    func updateCartListing(_viewModel: CartListViewModel, didGetError error: YKApiError)
    func moveToWishlist(_viewModel: CartListViewModel, moveItemToWishlistSuccesfully message: String)
    func deleteItemNotAvailable(_viewModel: CartListViewModel, deleteItemNotAvailableSuccesfully message: String)
    func applyOrRemoveWalletMoney(isWallet: Int)
    func removeCard(success: Bool,repsonseMsg: String)
    
    func fetchPaymentSummary(_viewModel: CartListViewModel, didFetchPaymentSummarySucessFully message: String)
    func fetchPaymentSummary(_viewModel: CartListViewModel, didGetError error: YKApiError)

    func shippingList(_manager: CartListViewModel, didgetShippingSummarySucessfully message: String)
    func shippingList(_manager: CartListViewModel, didGetError error: YKApiError)
    
    func updateQuantity(_manager: CartListViewModel,didUpdateCartQty qty: String, didGetError error: YKApiError)
}



class CartListViewModel {
    
    //MARK:- Variables
    
    weak var delegate: CartListViewModelDelegate?
   
    lazy var controller: CartListingManager = {
        let manager = CartListingManager(withDelegate: self)
        return manager
    }()
        
    var cartSectionVms: [CartSectionsVM] = []
    var cartItemsDetailsVM: CartListingBaseModel?
    var selectedItemType: String?
    var isLoading:Bool = true
    var fetchPayment = false
    var fetchShippingList = false
    var isAllProductSelected = false
    var payFromWallet = 0
    var orderId = ""
    var messagesDict:[String : String] = [:]
    var shippingDict:JSONDictionary?
    var type = 2
    var updateCartItemQuantity = false
 
    //MARK:- INIT
    
    init(withDelegate delegate: CartListViewModelDelegate) {
        self.delegate = delegate
    }
    
    
    //MARK:- View Model Parsing
    
    func parseCartDataVM(message: String?) {
        
        var availablCellViewModels: [CartProductCellVM] = []
        var nonAvailablCellViewModels: [CartProductCellVM] = []
        var saveforLaterItemsCellViewModels: [CartProductCellVM] = []
        
        var sectionsVMs: [CartSectionsVM] = []
        selectedItemType = controller.cartListingDetails?.hasPhysicalProduct
        
        if let availablItemsVm = controller.cartListingDetails?.products?.available {
            availablCellViewModels = availablItemsVm.map{ let n  = CartProductCellVM(model: $0, cartType: .avilable, currency: cartItemsDetailsVM?.currencySymbol ?? "$")
                n.delegate = self
                return n
            }
        }
        if let nonAvailablItemsVm = controller.cartListingDetails?.products?.notAvailable {
            nonAvailablCellViewModels = nonAvailablItemsVm.map{CartProductCellVM(model: $0, cartType: .nonDeliverable, currency: cartItemsDetailsVM?.currencySymbol ?? "$")}
        }
        if let saveForLaterItemsVm = controller.cartListingDetails?.products?.saveForLater {
            saveforLaterItemsCellViewModels = saveForLaterItemsVm.map{CartProductCellVM(model: $0, cartType: .saveforLater, currency: cartItemsDetailsVM?.currencySymbol ?? "$")}
        }
        
        let promoCode = controller.cartListingDetails?.cartSummary?.cartDiscounts.map({ CartDiscountCellViewModel(discountModel: $0) })
        
        let shippingGuidelines = controller.cartListingDetails?.shippingGuidelines
         
        let avilableCartItemsSection = CartSectionsVM(type: .avilable, cellViewModels: availablCellViewModels)
        let nonAvilableCartItemsSection = CartSectionsVM(type: .nonDeliverable, cellViewModels: nonAvailablCellViewModels)
        let saveItemsSection = CartSectionsVM(type: .saveforLater, cellViewModels: saveforLaterItemsCellViewModels)
        let promoCodeSection = CartSectionsVM(type: .addPromoCode, promoCode: promoCode)
        let guidelinesSection = CartSectionsVM(type: .shippingGuideLine, shippingGuidelines: shippingGuidelines)
        
        let showSavefirLaterItems = CartSectionsVM(type: .showSaveforLaterItems)
//        let priceDetails = CartSectionsVM(type: .priceDetails)
        let emptyCartView = CartSectionsVM(type: .emptyCartView)
        let taxView = CartSectionsVM(type: .tax)
        let placeOrderView = CartSectionsVM(type: .placeOrderButton)
        
        
        let  rewards = RewardsPointsViewModel(totalRewardPoint: controller.paymentSummaryDetails?.rewardPoints, useRewardPointInOnetime: controller.paymentSummaryDetails?.canBeUseRP, usingRewardPoinnt: controller.paymentSummaryDetails?.cartSummary?.cartRewardPoints)
        
        let walletBalance = Double(controller.paymentSummaryDetails?.userWalletBalance ?? "0") ?? 0
        let orderNetAmount = Double(controller.paymentSummaryDetails?.orderNetAmount ?? "0") ?? 0

        let wallet = WalletMoneyViewModel(userWalletbalnce: controller.paymentSummaryDetails?.userWalletBalance, userDisplayWalletbalnce: controller.paymentSummaryDetails?.displayUserWalletBalance, isUseWalletBalnce:  walletBalance > 0)
//        let plugins = controller.paymentSummaryDetails?.paymentMethods?.map({ PaymentGatewaysViewModel(pluginModel: $0, isSeletedPaymentMethod: false) })
        let plugins = controller.paymentSummaryDetails?.paymentMethods?.map({ PaymentGatewaysViewModel(pluginModel: $0, isSeletedPaymentMethod: $0.plugin_id == "56" && orderNetAmount > walletBalance) })
        let savedCards = controller.customerChargeInfoDetails?.savedCards?.map({ SavedCardListViewModel(model: $0, isCardSeleted: orderNetAmount > walletBalance, defaultCard: controller.customerChargeInfoDetails?.defaultSource) })

        let rewardsSectionVm = CartSectionsVM(rewardsPoint: rewards)
        let walletSectionVms = CartSectionsVM(wallet: wallet)
        let pulginsSectionVms = CartSectionsVM(paymentGateways: plugins)
        let savecardSectionVms = CartSectionsVM(saveCard: savedCards)
        let addCard = CartSectionsVM(type: .addCardForm)
        let price = CartSectionsVM(priceDetails: controller.paymentSummaryDetails?.priceDetail ?? [])

        if avilableCartItemsSection.cellViewModels?.count == 0 &&  nonAvilableCartItemsSection.cellViewModels?.count == 0 {
            sectionsVMs.append(emptyCartView)
        }
      
        if saveItemsSection.cellViewModels?.count != 0 {
            sectionsVMs.append(showSavefirLaterItems)
        }
        if nonAvilableCartItemsSection.cellViewModels?.count != 0 {
            sectionsVMs.append(nonAvilableCartItemsSection)
        }
        if avilableCartItemsSection.cellViewModels?.count != 0 {
            sectionsVMs.append(avilableCartItemsSection)
        }
        
        if saveItemsSection.cellViewModels?.count != 0 {
            sectionsVMs.append(saveItemsSection)
        }

//        if avilableCartItemsSection.cellViewModels?.count != 0 {
//            sectionsVMs.append(address)
//        }
        
        if let containsId = controller.cartListingDetails?.cartSelectedShippingAddress?.addr_id {
            let shippingAddress = CartSectionsVM(type: .address, address: controller.cartListingDetails?.cartSelectedShippingAddress)
            sectionsVMs.append(shippingAddress)
        }
        else {
            let shippingAddress = CartSectionsVM(type: .address, address: nil)
            sectionsVMs.append(shippingAddress)
        }
        
        if orderType == 4 {
            let rates = controller.shippingSummeryDetails?.productItems?.first?.data?.first?.rates
//            let selectedShipping =
            controller.shippingSummeryDetails?.productItems?.first?.data?.first?.rates?.selectedShipping = rates?.data?.first
            
            if isAllProductSelected {
                controller.shippingSummeryDetails?.productItems?.first?.data?.first?.rates?.selectedShippingText = controller.shippingSummeryDetails?.productItems?.first?.data?.first?.rates?.selectedShipping?.title ?? ""
            }
            let preOrderRates = CartSectionsVM(type: .deliveryType,deliveryType: controller.shippingSummeryDetails?.productItems?.first?.data?.first?.rates)
            sectionsVMs.append(preOrderRates)
        }
        else {
            let rates = CartSectionsVM(type: .deliveryType,deliveryType: controller.cartListingDetails?.rates)
            sectionsVMs.append(rates)
        }
                
        guard fetchPayment == true else {
            let loader = CartSectionsVM(type: .loader)
            sectionsVMs.append(loader)
            self.cartSectionVms = sectionsVMs
            self.cartItemsDetailsVM = controller.cartListingDetails
            self.delegate?.fetchCartListing(_viewModel: self, didfetchCartListingSuccesfully: message ?? "")
            return }
        

        if avilableCartItemsSection.cellViewModels?.count != 0 {
            sectionsVMs.append(guidelinesSection)
        }
        if avilableCartItemsSection.cellViewModels?.count != 0 {
            if UserDeafultData.loginToken != nil {
                sectionsVMs.append(promoCodeSection)
            }
        }
//        if avilableCartItemsSection.cellViewModels?.count != 0 {
//            if (controller.paymentSummaryDetails?.priceDetail?.count ?? 0) > 0 {
//                sectionsVMs.append(priceDetails)
//            }
//        }
        
        if let priceArray = controller.paymentSummaryDetails?.priceDetail, priceArray.count != 0 {
            sectionsVMs.append(price)
        }
        
        if rewards.totalRewardPoint != "0" && rewards.totalRewardPoint != nil {
            sectionsVMs.append(rewardsSectionVm)
        }
        
        if walletBalance > 0 {
            sectionsVMs.append(walletSectionVms)
        }
        
        if let saveCardsLits = savedCards , saveCardsLits.count != 0 {
            sectionsVMs.append(savecardSectionVms)
        }

        if let pluginsList = plugins, pluginsList.count != 0 {
            sectionsVMs.append(pulginsSectionVms)
        }
        
        if avilableCartItemsSection.cellViewModels?.count != 0 {
            sectionsVMs.append(taxView)
        }
        
        if avilableCartItemsSection.cellViewModels?.count != 0 {
            sectionsVMs.append(placeOrderView)
        }

        
        

//        if avilableCartItemsSection.cellViewModels?.count != 0 {
//            if saveItemsSection.cellViewModels?.count != 0 {
//              //  sectionsVMs.append(priceItemSection)
//            }
//        }
        
        self.cartSectionVms = sectionsVMs
        self.cartItemsDetailsVM = controller.cartListingDetails
        
        self.delegate?.fetchCartListing(_viewModel: self, didfetchCartListingSuccesfully: message ?? "")
        
    }
    
    
    func updateCartItem(removeCartItem: CartProductCellVM?,message: String) {
        let filterArr = self.cartSectionVms.first(where: {$0.type == removeCartItem?.type})?.cellViewModels
        guard let index = filterArr?.firstIndex(where: {$0.selproductId == removeCartItem?.selproductId}) else { return }
        cartItemsDetailsVM?.priceDetail = controller.cartupdateModel?.priceDetail
        cartItemsDetailsVM?.netPayable = controller.cartupdateModel?.netPayable
       
        self.cartSectionVms.first(where: {$0.type == removeCartItem?.type})?.cellViewModels?.remove(at: index)
        self.delegate?.fetchCartListing(_viewModel: self, didfetchCartListingSuccesfully: message)
        
    }
    
    func saveForLaterItem(cartItem: CartProductCellVM?,message: String, cartSectionType:CartListSectionType) {
        guard let cartItemModel = cartItem else { return }
        
        let filterArr = self.cartSectionVms.first(where: {$0.type == cartItemModel.type})?.cellViewModels
        guard let index = filterArr?.firstIndex(where: {$0.selproductId == cartItemModel.selproductId}) else { return }
        self.cartSectionVms.first(where: {$0.type == cartItemModel.type})?.cellViewModels?.remove(at: index)
        
        if let saveforLaterIndex = self.cartSectionVms.firstIndex(where: {$0.type == cartSectionType}) {
            cartItemModel.type = CartListSectionType.saveforLater
            self.cartSectionVms[saveforLaterIndex].cellViewModels?.append(cartItemModel)
        } else {
            var saveForLater:[CartProductCellVM] = []
            cartItemModel.type = CartListSectionType.saveforLater
            saveForLater.append(cartItemModel)
            let saveItemsSection = CartSectionsVM(type: .saveforLater, cellViewModels: saveForLater)
            self.cartSectionVms.append(saveItemsSection)
        }
        cartItemsDetailsVM?.priceDetail = controller.cartupdateModel?.priceDetail
        cartItemsDetailsVM?.netPayable = controller.cartupdateModel?.netPayable
        
        self.delegate?.fetchCartListing(_viewModel: self, didfetchCartListingSuccesfully: message)
        
    }
    
    
    func parseremoveItemToSaveforLater(cartItem: CartProductCellVM?,message: String, cartSectionType:CartListSectionType) {
        guard let cartItemModel = cartItem else { return }
        let filterArr = self.cartSectionVms.first(where: {$0.type == cartItemModel.type})?.cellViewModels
        guard let index = filterArr?.firstIndex(where: {$0.selproductId == cartItemModel.selproductId}) else { return }
        self.cartSectionVms.first(where: {$0.type == cartItemModel.type})?.cellViewModels?.remove(at: index)
        
        if (self.cartSectionVms.first(where: {$0.type == cartItemModel.type})?.cellViewModels?.count ?? 0) > 0 {
        } else {
            self.cartSectionVms.removeLast()
        }
        self.delegate?.fetchCartListing(_viewModel: self, didfetchCartListingSuccesfully: message)
    }
    
    func applyPromoCode(code: String, message: String) {
        for (index,cartSection) in cartSectionVms.enumerated() {
            if cartSection.type == .addPromoCode {
                cartSectionVms[index].promoCode?.couponCode = code
            }
        }
        
        if let priceDetails = controller.cartupdateModel?.priceDetail ,  priceDetails.count != 0 {
            cartSectionVms.first(where: { $0.type == .priceDetailsArray })?.priceDetails = priceDetails
            cartItemsDetailsVM?.priceDetail?.removeAll()
            cartItemsDetailsVM?.priceDetail = priceDetails
            cartItemsDetailsVM?.netPayable = controller.cartupdateModel?.netPayable
        }
        controller.paymentSummaryDetails?.netPayable?.value = "\(controller.cartupdateModel?.currencySymbol ?? "QR")\(controller.cartupdateModel?.orderNetAmount ?? "0")"
        self.delegate?.applyRemovePromoCode(_viewModel: self, message: message)
    }
    
    
    func removePromoCode(message: String) {
        for (index,cartSection) in cartSectionVms.enumerated() {
            if cartSection.type == .addPromoCode {
                cartSectionVms[index].promoCode?.couponCode = nil
            }
        }
        cartSectionVms.first(where: { $0.type == .priceDetailsArray })?.priceDetails = controller.cartupdateModel?.priceDetail
        cartItemsDetailsVM?.netPayable = controller.cartupdateModel?.netPayable
        cartItemsDetailsVM?.priceDetail = controller.cartupdateModel?.priceDetail
        controller.paymentSummaryDetails?.netPayable?.value = "\(controller.cartupdateModel?.currencySymbol ?? "QR")\(controller.cartupdateModel?.orderNetAmount ?? "0")"
        self.delegate?.applyRemovePromoCode(_viewModel: self, message: message)
    }
 
    
    
    //MARK:- Call Manager CallAPIs Functions
    
    func fetchCartListing(type: Int,product:Int,fulfilmentType: Int? = nil,conditionType:String? = nil,condition:[String:String]? = nil,shippingMethodsDic: [String: Any]? = nil,isAllProductSelected: Bool = false) {
        self.isAllProductSelected = isAllProductSelected
        orderType = product
        self.type = type
        if isLoading{
            Utils.showLoading()
        }
        controller.fetchCartListing(cartType: type, productType: product,shippingMethodsDic: shippingMethodsDic,payFromWallet: 0,orderId: "",messagesDict: [:],isAllProductSelected: isAllProductSelected)
    }
    
    
    func deleteItemsNotAvailble(type: Int) {
        Utils.showLoading()
        controller.deleteProdShipNot(type: type)
    }
    

    func applyPromoCode(fulfilmentType: Int, couponCode: String) {
        Utils.showLoading()
        controller.applyPromoCode(fulfilmentType: fulfilmentType, couponCode: couponCode)
    }
    
    func setShippingType(shippingCharges: JSONDictionary,payFromWallet: Int, orderId: String,messagesDict:[String : String]) {
        self.payFromWallet = payFromWallet
        self.orderId = orderId
        self.messagesDict = messagesDict
        self.shippingDict = shippingCharges
        controller.shippingChargeSummary(shippingCharges: shippingCharges, payFromWallet: payFromWallet, messagesDict: messagesDict)
    }
    
    func removePromoCode(fulfilmentType: Int) {
        Utils.showLoading()
        controller.removePromoCode(fulfilmentType: fulfilmentType)
    }
    
    func removeItemFromCart(key: String, fulfilmentType: Int,product:Int, cartItemModel: CartProductCellVM?) {
        Utils.showLoading()
        controller.removeItemFromCart(key: key, fulfilmentType: fulfilmentType, product: product, cartItemModel: cartItemModel)
    }
    
    func moveCartItemtoWishList(selproductId: String, rowAction: String, cartItemModel: CartProductCellVM?,removeFromCart: Int, fulfilmentType: Int,product:Int) {
        Utils.showLoading()
        controller.moveCartItemtoWishList(selproductId: selproductId, rowAction: rowAction, cartItemModel: cartItemModel, removefromCart: removeFromCart, fulfilmentType: fulfilmentType, product: product)
    }
    
    func moveCartItemtoFav(selproductId: String, rowAction: String,product:Int, cartItemModel: CartProductCellVM?,removeFromCart: Int, fulfilmentType: Int) {
        Utils.showLoading()
        controller.moveCartItemtoFav(selproductId: selproductId, rowAction: rowAction, cartItemModel: cartItemModel, removefromCart: removeFromCart, fulfilmentType: fulfilmentType, product: product)
    }
    
    func shippingShummeryAPI(fulfilmentType: Int,conditionType:String,condition:[String:Any],isAllProductSelected: Bool = false) {
        controller.shippingShummeryAPI(fulfilmentType: fulfilmentType, conditionType: conditionType, condition: condition,isAllProductSelected: isAllProductSelected)
    }
    
    func saveforLaterCartItem(selproductId: String, fulfilmentType:Int,product:Int, cartItemModel: CartProductCellVM?) {
        Utils.showLoading()
        controller.saveforLaterCartItem(selproductId: selproductId, fulfilmentType: fulfilmentType, product: product, cartItemModel: cartItemModel)
    }
    
    func removeItemtoSaveforLater(selproductId: String, fulfilmentType:Int, cartItemModel: CartProductCellVM?, rowAction: String,wishListId: String,product:Int) {
        Utils.showLoading()
        controller.removeItemtoSaveforLater(selproductId: selproductId, fulfilmentType: fulfilmentType, cartItemModel: cartItemModel, rowAction: rowAction, wishListId: wishListId, product: product)
    }
    
    func itemMoveTocartFromSaveForLater(deliveryType: Int,product:Int) {
        Utils.showLoading()
        controller.movetoCart(deliveryType: deliveryType, productType: product)
    }
    
    func removeRewardPoint() {
        Utils.showLoading()
        if let oderId = controller.paymentSummaryDetails?.orderId {
            controller.removeRedemPoint(odrId:oderId)
        }
    }
    
    func applyRewardPoint(point: String, orderId: String, isPayFromWallet: Int) {
        Utils.showLoading()
        controller.applyRedemPoint(point: point, orderId: orderId, isPayFromWallet: isPayFromWallet)
    }


    func applyRedemePoint(point: String) {
        for (index,paymentDetails) in cartSectionVms.enumerated() {
            if paymentDetails.rewardsPoint?.totalRewardPoint != nil {
                cartSectionVms[index].rewardsPoint?.totalRewardPoint = controller.updatePriceListModel?.rewardPoints
                cartSectionVms[index].rewardsPoint?.usingRewardPoinnt = point
            }
        }
        
        for (index,paymentDetails) in cartSectionVms.enumerated() {
            if paymentDetails.priceDetails?.first?.key != nil {
                cartSectionVms[index].priceDetails = controller.updatePriceListModel?.priceDetail
            }
        }
        
        controller.paymentSummaryDetails?.netPayable = controller.updatePriceListModel?.netPayable
        self.delegate?.fetchPaymentSummary(_viewModel: self, didFetchPaymentSummarySucessFully: "")
    }
    
    func removeCard(token: String) {
        Utils.showLoading()
        controller.removeCardId(tokenId: token)
    }
    
    func fetchPaymentSummary(isWallet: Int,walletApplyChange: Bool? = false, orderId: String,messagesDict:[String : String]) {
         Utils.showLoading()
        controller.fetchPaymentSummary(payFromWallet: isWallet,applyWalletAmount: walletApplyChange, orderId: orderId,messagesDict: messagesDict)
    }

}


//MARK:- Manager Delegate Methods

extension CartListViewModel: CartListingManagerDelegate {
    func fetchPaymentSummary(_manager: CartListingManager, didFetchPaymentSummarySucessFully message: String) {
        fetchPayment = true
        self.parseCartDataVM(message: message)
    }
    
    func fetchPaymentSummary(_manager: CartListingManager, didGetError error: YKApiError) {
        self.delegate?.fetchPaymentSummary(_viewModel: self, didGetError: error)
    }
    
    func applyRewardPoint(_manager: CartListingManager, didApplyRedemPointSucessfully message: String) {
        applyRedemePoint(point: message)
    }
    
    func removeRewardPoint(_manager: CartListingManager, didRemoveRedemPointSucessfully message: String) {
        applyRedemePoint(point: "")
    }
    
    func removeCard(success: Bool, responseMsg: String) {
        self.delegate?.removeCard(success: success,repsonseMsg: responseMsg)
    }
    
    func applyRemoveWalletMoneySucessfully(isWallet: Int) {
        self.delegate?.applyOrRemoveWalletMoney(isWallet: isWallet)
    }
    
    func shippingList(_manager: CartListingManager, didgetShippingSummarySucessfully message: String) {
        self.delegate?.shippingList(_manager: self, didgetShippingSummarySucessfully: message)
    }
    
    func shippingList(_manager: CartListingManager, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.delegate?.shippingList(_manager: self, didGetError: error)
    }
    
    func shippingList(_manager: CartListingManager, didShippingChargesApplySuccessfully message: String) {
        //
    }
    
    func fetchCartCouponListing(_viewModel: CartListingManager, didGetError error: YKApiError) {
        self.delegate?.fetchCartCouponListing(_viewModel: self, didGetError: error)
    }
    
    func saveForLaterCartItem(_manager: CartListingManager, addSaveForLaterSuccesfully message: String, removeCartItem: CartProductCellVM?, fulfilmentType: Int, product: Int) {
        fetchCartListing(type: fulfilmentType, product: product)
    }
    
    func removeItemtoSaveforLater(_manager: CartListingManager, removesaveforLaterItemSuccesfully message: String, removeCartItem: CartProductCellVM?, fulfilmentType: Int, product: Int) {
        fetchCartListing(type: fulfilmentType, product: product)
    }
    
    func deleteItemNotAvailable(_manager: CartListingManager, deleteItemNotAvailableSuccesfully message: String) {
        self.delegate?.deleteItemNotAvailable(_viewModel: self, deleteItemNotAvailableSuccesfully: message)
    }
    
    
    func moveToWishlist(_manager: CartListingManager, moveItemToWishlistSuccesfully message: String) {
        self.delegate?.moveToWishlist(_viewModel: self, moveItemToWishlistSuccesfully: message)
    }
    
    func removeCartItem(_manager: CartListingManager, removeCartItemSuccesfully message: String, removeCartItem: CartProductCellVM?, fulfilmentType: Int,product:Int) {
        fetchCartListing(type: fulfilmentType, product: product)
    }
    
    func promoCode(_manager: CartListingManager, applyPromoCodeSucessfully message: String, promoCode: String) {
         applyPromoCode(code: promoCode, message: message)
     
    }
    
    func promoCode(_manager: CartListingManager, removePromoCodeSucessfully message: String) {
       removePromoCode(message: message)
//    }
//
//    func removeItemtoSaveforLater(_manager: CartListingManager, removesaveforLaterItemSuccesfully message: String, removeCartItem: CartProductCellVM?, fulfilmentType: Int) {
//        fetchCartListing(type: fulfilmentType, product: <#Int#>)
       // parseremoveItemToSaveforLater(cartItem: removeCartItem, message: message, cartSectionType: .saveforLater)
    }
    
//    func saveForLaterCartItem(_manager: CartListingManager, addSaveForLaterSuccesfully message: String, removeCartItem: CartProductCellVM?, fulfilmentType: Int) {
//        fetchCartListing(type: fulfilmentType, product: <#Int#>)
//       // saveForLaterItem(cartItem: removeCartItem, message: message, cartSectionType: .saveforLater)
//    }

//    func removeCartItem(_manager: CartListingManager, removeCartItemSuccesfully message: String, removeCartItem: CartProductCellVM?) {
//        updateCartItem(removeCartItem: removeCartItem, message: message)
//
//    }
    
    func removeCartItem(_manager: CartListingManager, removeCartItemSuccesfully message: String) {
        print(message)
    }
    
    
    func fetchCartListing(_manager: CartListingManager, didfetchCartListingSuccesfully message: String) {
       if updateCartItemQuantity == false {
           fetchPayment = false
        }
        self.parseCartDataVM(message: message)
    }
    
    func fetchCartListing(_manager: CartListingManager, didGetError error: YKApiError) {
        self.delegate?.fetchCartListing(_viewModel: self, didGetError: error)
    }
    
    
}


extension CartListViewModel: CartProductCellVMDelegate {
    func updateQtyError(_viewModel: CartProductCellVM, didUpdateCartQty qty: String, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.delegate?.updateQuantity(_manager: self, didUpdateCartQty: qty, didGetError: error)
    }
    
    func updateCartQuanity(_viewModel: CartProductCellVM, didUpdateCartQty qty: String, message: String, response: CartUpdateItemModel?) {
        Utils.hideLoading()
        self.cartItemsDetailsVM?.priceDetail = response?.priceDetail
        self.cartItemsDetailsVM?.netPayable = response?.netPayable
        self.cartItemsDetailsVM?.cartSummary?.cartDiscounts?.coupon_discount_total = response?.cartSummary?.cartDiscounts?.coupon_discount_total
        self.delegate?.fetchCartListing(_viewModel: self, didfetchCartListingSuccesfully: message)
        //self.delegate?.deleteItemNotAvailable(_viewModel: self, deleteItemNotAvailableSuccesfully: message)
//        self.fetchPaymentSummary(isWallet: 0, walletApplyChange: false, orderId: "", messagesDict: [:])
        
//        self.fetchCartListing(type: self.type, product: self.orderType,fulfilmentType: <#T##Int?#>)
        updateCartItemQuantity = true
        controller.fetchCartListing(cartType: self.type, productType: orderType,shippingMethodsDic: shippingDict,payFromWallet: self.payFromWallet,orderId: self.orderId,messagesDict: self.messagesDict,isAllProductSelected: isAllProductSelected)

    }
}
