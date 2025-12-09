//
//  CartListingManager.swift
//  YoKartBuyer
//
//  Created by Mac on 10/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


protocol CartListingManagerDelegate: AnyObject {
    // func fetchCartCouponListing(_viewModel: CartListingManager, didfetchCartListingSuccesfully message: String)
     func fetchCartCouponListing(_viewModel: CartListingManager, didGetError error: YKApiError)
    func fetchCartListing(_manager: CartListingManager, didfetchCartListingSuccesfully message: String)
    func fetchCartListing(_manager: CartListingManager, didGetError error: YKApiError)
    func removeCartItem(_manager: CartListingManager, removeCartItemSuccesfully message: String, removeCartItem: CartProductCellVM?, fulfilmentType: Int,product:Int)
    func saveForLaterCartItem(_manager: CartListingManager, addSaveForLaterSuccesfully message: String, removeCartItem: CartProductCellVM?,fulfilmentType: Int,product:Int)
    func removeItemtoSaveforLater(_manager: CartListingManager, removesaveforLaterItemSuccesfully message: String, removeCartItem: CartProductCellVM?,fulfilmentType: Int,product:Int)
    func promoCode(_manager: CartListingManager, applyPromoCodeSucessfully message: String, promoCode: String)
    func promoCode(_manager: CartListingManager, removePromoCodeSucessfully message: String)
    func moveToWishlist(_manager: CartListingManager, moveItemToWishlistSuccesfully message: String)
    func deleteItemNotAvailable(_manager: CartListingManager, deleteItemNotAvailableSuccesfully message: String)
    //Shipping delegates
    func shippingList(_manager: CartListingManager, didgetShippingSummarySucessfully message: String)
    func shippingList(_manager: CartListingManager, didGetError error: YKApiError)
    func shippingList(_manager:CartListingManager, didShippingChargesApplySuccessfully message: String)
    func applyRemoveWalletMoneySucessfully(isWallet: Int)

    func applyRewardPoint(_manager: CartListingManager, didApplyRedemPointSucessfully message: String)
    func removeRewardPoint(_manager: CartListingManager, didRemoveRedemPointSucessfully message: String)
    func removeCard(success: Bool,responseMsg: String)

    func fetchPaymentSummary(_manager: CartListingManager, didFetchPaymentSummarySucessFully message: String)
    func fetchPaymentSummary(_manager: CartListingManager, didGetError error: YKApiError)

}

var shippingSelectedValue = ""


class CartListingManager {
    
    //MARK:- Variables
    
    var cartListingDetails: CartListingBaseModel?
    var cartupdateModel: CartUpdateItemModel?
    private weak var delegate: CartListingManagerDelegate?
    var paymentSummaryDetails: PaymentSummeryModel?
    var customerChargeInfoDetails: StripeCardListModel?
    var updatePriceListModel: CartUpdateItemModel?
    var shippingSummeryDetails :ShippingDataBaseModel?
    var errorMsg = ""

    lazy var addtoCartModel: AddCartModel = { [unowned self] in
        let model = AddCartModel()
        return model
    }()
    
    //MARK:- INIT
    init(withDelegate delegate: CartListingManagerDelegate) {
        self.delegate = delegate
    }
    
    //MARK:- Fetch Cart Listing
    func fetchCartListing(cartType: Int,productType:Int,shippingMethodsDic: [String: Any]? = nil,payFromWallet: Int? = 0, orderId: String? = "",messagesDict:[String : String]? = nil,isAllProductSelected: Bool = false) {
        APIHelper.makeAPIRequest(forAPI: .CartListing(cartType: cartType, productType: productType), responseType: CartListingBaseModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let cartList = responseData {
                    self.cartListingDetails = cartList
                    CARTITEMCOUNT = self.cartListingDetails?.cartItemsCount ?? "0"
                }
                self.delegate?.fetchCartListing(_manager: self, didfetchCartListingSuccesfully: responseMessage?.description ?? "")
                
                
                if productType == 5 {
                    var shippingMethodsDict: [String: Any] = [:]
                    var value = ""

                    if shippingMethodsDic?.count == 0 ||  shippingMethodsDic == nil {
                            if let serviceCode = cartListingDetails?.rates?.data?.first?.service_code {
                                value = serviceCode
                            } else if let id = cartListingDetails?.rates?.data?.first?.id {
                                value = id
                            }

                            let shippingCode = cartListingDetails?.rates?.code ?? ""
                            shippingMethodsDict["shipping_services[\(shippingCode)]"] = value
                            shippingMethodsDict.updateValue(DeliveryOptionsType.shipping.type, forKey: "fulfilmentType")
                            print(shippingMethodsDict)
                        }
                        else {
                            shippingMethodsDict = shippingMethodsDic ?? [:]
                        }
                        let walletBalance = Double(self.cartListingDetails?.remainingWalletBalance ?? "0") ?? 0

                        if let payFromWallet = walletBalance > 0 ? 1 : 0, let orderId = orderId {
                            shippingChargeSummary(shippingCharges: shippingMethodsDict,payFromWallet: payFromWallet,messagesDict: messagesDict ?? [:])
                        }
                }
                else {
                    var conditions = [String:String]()
                    if isAllProductSelected {
                        self.cartListingDetails?.products?.available?.forEach({ cartItem in
                            conditions["condition_ids[\(cartItem.selprod_id ?? "")]"] = cartItem.selprod_id
                        })
                    }
                    shippingShummeryAPI(fulfilmentType: 2, conditionType: "4", condition: conditions,isAllProductSelected: isAllProductSelected)
                }
            }
        }
    }
    
    func shippingShummeryAPI(fulfilmentType: Int,conditionType:String,condition:[String:Any],isAllProductSelected: Bool = false) {
        YKNetworkHelper().makeAPIRequest(forAPI: .shippingSummery(fulfilmentType: fulfilmentType, conditionType: conditionType, condition: condition), responseType: ShippingDataBaseModel.self) { [weak self](response) in
            switch response {
                
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.shippingList(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                guard let `self` = self else { return }
                if let shippingData = responseData {
                    self.shippingSummeryDetails = shippingData
                }
                var dict = [String:Any]()

                if isAllProductSelected {
                    //This is first time by default combinedCode and serviceCode
                    let combinedCodeForFirstTime = self.shippingSummeryDetails?.productItems?.first?.data?.first?.rates?.code
                    let serviceCode = self.shippingSummeryDetails?.productItems?.first?.data?.first?.rates?.data?[selectedShippingIndex].service_code
                    dict["shipping_services[\(combinedCodeForFirstTime ?? "")]"] = serviceCode
                }
                else {
                    shippingSummeryDetails?.productItems?.first?.data?.forEach({ product in
                        //This is first time by default code and serviceCode
                        let codeForFirstTime = product.rates?.code
                        let serviceCode = product.rates?.data?[selectedShippingIndex].service_code
                        dict["shipping_services[\(codeForFirstTime ?? "")]"] = serviceCode
                    })
                }
                print("------------\(dict)------------")
                shippingChargeSummary(shippingCharges: dict, payFromWallet: 0, messagesDict: [:])
                
//                self.delegate?.shippingSummary(_manager: self, didgetShippingSummarySucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }

    
    func shippingChargeSummary(shippingCharges: JSONDictionary,payFromWallet: Int,messagesDict:[String : String]) {
        print("REQUESTED Charge SUMMARY")
        print(shippingCharges)
        APIHelper.makeAPIRequest(forAPI: .shippingChargeAPI(shippingCharges: shippingCharges),responseType: SetupShippingModel.self)
        { [weak self] (response) in
            switch response {
            case .error(error: let error):
                guard let `self` = self else { return }
                self.delegate?.shippingList(_manager: self, didGetError: error)
            case .success(responseData: let responseData, responseMessage: let responseMessage):
                guard let `self` = self else { return }
                if let response = responseData, let shippingTypeOrderId = response.orderID {
                    if let value = shippingCharges.first(where: { $0.key.contains("shipping_services") })?.value as? String {
                        print(value) // e.g., "Aramex-selProd-order-level"
                        shippingSelectedValue = value
                        print("APPLIED Charge SUMMARY")

                    }
                    fetchPaymentSummary(payFromWallet: payFromWallet, orderId: shippingTypeOrderId, messagesDict: messagesDict)
                }
            }
        }
    }
        
    func fetchPaymentSummary(payFromWallet: Int,applyWalletAmount: Bool? = false, orderId: String,messagesDict:[String : String]) {
        APIHelper.makeAPIRequest(forAPI: .paymentSummary(payFromWallet: payFromWallet, orderId: orderId,messagesDict: messagesDict), responseType: PaymentSummeryModel.self) { [weak self ](response) in
            switch response {
            case .error(let error):
                 guard let `self` = self else { return }
//                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
                self.delegate?.fetchPaymentSummary(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self?.paymentSummaryDetails = response
                    UserDeafultData.currentOrderId = response.orderId ?? ""
                     guard let `self` = self else { return }
                    
                    var stripeConnectPluginMethod: PulginMethods? = nil
                    
                    if applyWalletAmount ?? false{
                        self.delegate?.applyRemoveWalletMoneySucessfully(isWallet: payFromWallet)
                     } else {
                        if let stripeConnect = self.paymentSummaryDetails?.paymentMethods?.first(where: { $0.plugin_code == "StripeConnect"}) {
                            if let orderId = self.paymentSummaryDetails?.orderId {
                                stripeConnectPluginMethod = stripeConnect
                                self.stripeChargeInfoAPI(orderId: orderId)
                            }
                        }
                        if stripeConnectPluginMethod?.plugin_code != "StripeConnect" {
                            self.delegate?.fetchPaymentSummary(_manager: self, didFetchPaymentSummarySucessFully: responseMessage ?? "")
                        }
                        
                    }
                }
            }
        }
    }
    
    func stripeChargeInfoAPI(orderId: String) {
        APIHelper.makeAPIRequest(forAPI: .stripeConnectChargeInfo(orderId: orderId), responseType: StripeCardListModel.self) { [weak self](response) in
            switch response {
            
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                guard let `self` = self else { return }
                if let response = responseData {
                    self.customerChargeInfoDetails = response
                }
                self.delegate?.fetchCartListing(_manager: self, didfetchCartListingSuccesfully: responseMessage ?? "")
           }
        }
    }
    
    func applyRedemPoint(point: String, orderId: String, isPayFromWallet: Int) {
        APIHelper.makeAPIRequest(forAPI: .useRewardPoint(redeemPoint: point, orderId: orderId, payFromWallet: isPayFromWallet), responseType: CartUpdateItemModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
            case .error(let error):
                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
            case .success(let responseData, _):
                if let response = responseData {
                    self.updatePriceListModel = response
                }
                self.delegate?.applyRewardPoint(_manager: self, didApplyRedemPointSucessfully: point)
            }
        }
    }
    
    func removeRedemPoint(odrId: String) {
        APIHelper.makeAPIRequest(forAPI: .removeRewardPoint(orderId: odrId), responseType: CartUpdateItemModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchPaymentSummary(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.updatePriceListModel = response
                }
                self.delegate?.removeRewardPoint(_manager: self, didRemoveRedemPointSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }

    //MARK:- Delete Not Avaialble Products
    func deleteProdShipNot(type: Int) {
        APIHelper.makeAPIRequest(forAPI: .deleteNotShipProduct(cartType: type), responseType: CartListingBaseModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                print(responseData)
                self.delegate?.deleteItemNotAvailable(_manager: self, deleteItemNotAvailableSuccesfully: responseMessage ?? "")
            }
        }
    }
    
    func applyPromoCode(fulfilmentType: Int, couponCode: String) {
        APIHelper.makeAPIRequest(forAPI: .applyPromoCode(fullfilmentType: fulfilmentType, couponCode: couponCode), responseType: CartUpdateItemModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.fetchCartCouponListing(_viewModel: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.cartupdateModel = response
                }
                self.delegate?.promoCode(_manager: self, applyPromoCodeSucessfully: responseMessage?.localizedDescription ?? "", promoCode: couponCode)
            }
        }
    }
    
    
    func removePromoCode(fulfilmentType: Int) {
        APIHelper.makeAPIRequest(forAPI: .removePromoCode(fullfilmentType: fulfilmentType), responseType: CartUpdateItemModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.cartupdateModel = response
                }
                self.delegate?.promoCode(_manager: self, removePromoCodeSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func removeItemFromCart(key: String, fulfilmentType: Int,product:Int, cartItemModel: CartProductCellVM?) {
        APIHelper.makeAPIRequest(forAPI: .deleteCartItem(key: key, fulfilmentType: fulfilmentType), responseType: CartUpdateItemModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let responseModel = responseData {
                    self.cartupdateModel = responseModel
                    CARTITEMCOUNT = responseModel.cartItemsCount ?? "0"
                }
                self.delegate?.removeCartItem(_manager: self, removeCartItemSuccesfully: responseMessage?.debugDescription ?? "", removeCartItem: cartItemModel, fulfilmentType: fulfilmentType, product: product)
            }
        }
    }
    
    
    func  moveCartItemtoWishList(selproductId: String, rowAction: String,cartItemModel: CartProductCellVM?,removefromCart: Int,fulfilmentType: Int,product:Int) {
        APIHelper.makeAPIRequest(forAPI: .moveCartItemtoWishList(selproductId: selproductId, rowAction: rowAction, removefromCart: removefromCart,fulfilmentType: fulfilmentType), responseType: CartUpdateItemModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let responseModel = responseData {
                    self.cartupdateModel = responseModel
                }
                self.delegate?.moveToWishlist(_manager: self, moveItemToWishlistSuccesfully: responseMessage ?? "")
                self.delegate?.removeCartItem(_manager: self, removeCartItemSuccesfully: responseMessage?.debugDescription ?? "", removeCartItem: cartItemModel, fulfilmentType: fulfilmentType, product: product)
            }
        }
    }
    
    func moveCartItemtoFav(selproductId: String, rowAction: String,cartItemModel: CartProductCellVM?,removefromCart: Int,fulfilmentType: Int,product:Int) {
        APIHelper.makeAPIRequest(forAPI: .addRemoveItemtoFavourite(selproductId: selproductId, rowAction: rowAction.toInt ?? 1), responseType: CartUpdateItemModel?.self) { [weak self] (response) in
            guard let `self` = self else { return }
            
            switch response {
            
            case .error(let error):
                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let responseModel = responseData {
                    self.cartupdateModel = responseModel
                }
                self.delegate?.moveToWishlist(_manager: self, moveItemToWishlistSuccesfully: responseMessage ?? "")
                self.removeItemFromCart(key: (cartItemModel?.key)!, fulfilmentType: fulfilmentType, product: product, cartItemModel: cartItemModel)
            // self.delegate?.removeCartItem(_manager: self, removeCartItemSuccesfully: responseMessage?.debugDescription ?? "", removeCartItem: cartItemModel, fulfilmentType: fulfilmentType)
            }
        }
    }
    
    func saveforLaterCartItem(selproductId: String, fulfilmentType: Int,product:Int, cartItemModel: CartProductCellVM?) {
        APIHelper.makeAPIRequest(forAPI: .saveforLaterCartItem(selproductId: selproductId, fulfilmentType: fulfilmentType), responseType: CartUpdateItemModel.self) { [weak self] (respone) in
            guard let `self` = self else { return }
            switch respone{
            
            case .error(let error):
                self.delegate?.fetchCartListing(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let responseModel = responseData {
                    self.cartupdateModel = responseModel
                }
                self.delegate?.saveForLaterCartItem(_manager: self, addSaveForLaterSuccesfully: responseMessage?.localizedDescription ?? "", removeCartItem: cartItemModel, fulfilmentType: fulfilmentType, product: product)
            }
        }
    }
    
    func removeItemtoSaveforLater(selproductId: String, fulfilmentType:Int, cartItemModel: CartProductCellVM?, rowAction: String,wishListId: String,product:Int) {
        APIHelper.makeAPIRequest(forAPI: .removeItemtosavefromLater(selproductId: selproductId, fulfilmentType: fulfilmentType, wishListId: wishListId, rowAction: rowAction), successCompletion: { [weak self](success) in
            guard let `self` = self else { return }
            self.delegate?.removeItemtoSaveforLater(_manager: self, removesaveforLaterItemSuccesfully: success?.localizedDescription ?? "", removeCartItem: cartItemModel, fulfilmentType: fulfilmentType, product: product)
        }) { [weak self](error) in
            guard let `self` = self else { return }
            self.delegate?.fetchCartListing(_manager: self, didGetError: error)
        }
    }
    
    ///Move to Cart to Save for Later
    func movetoCart(deliveryType: Int,productType:Int) {
        APIHelper.makeAPIRequest(forAPI: .addtoCartItem(model: addtoCartModel), successCompletion: { [weak self] (responseMessage) in
            guard let `self` = self else { return }
            self.fetchCartListing(cartType: deliveryType, productType: productType)
        }) { [weak self] (error) in
            guard let `self` = self else { return }
            self.delegate?.fetchCartListing(_manager: self, didGetError: error)
        }
    }
    
    func removeCardId(tokenId: String) {
        APIHelper.makeAPIRequest(forAPI: .removeCard(tokenID: tokenId), responseType: RemoveCardModel.self) { result in
            Utils.hideLoading()
            switch result {
            case .error(error: let error):
            self.delegate?.removeCard(success: false, responseMsg: error.localizedDescription)
            case .success(responseData: let responseData, responseMessage: let responseMessage):
                self.delegate?.removeCard(success: true, responseMsg: responseMessage ?? "")
            }
        }
    }

}
