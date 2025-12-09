//
//  YKAPIProvider.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import Moya

let downloadDigitalFilesUrl = "buyer/download-digital-files"

enum YKApiProvider {
    
    case login(userName: String, password: String)
    case loginUser(withParams: LoginModel)
    
    ///Home Module
    case fetchHomePageDetails(page: Int)
    case fetchCollectionList(collectionId: String)
    case fetchAllSponsoredProducts
    
    
    ///MARK:- OrderModule
    case orderDetail(orderID: String, productId: String)
    case reOrderProduct(productId: String)
    case fetchShippingStatus(trackingNumber: String, historyCourier: String, invoiceNumber: String)
    
    ///Product Listing
    case getFilterProducts(withFilter: ProductListingFilterModel)
    //case getBrandProducts(withFilter: ProductListingFilterModel)
    
    
    /// Profile
    case changePassword(withParams: ChangePasswordModel)
    case submitContactUsForm(contactUsModel: ContactUsModel)
    case submitRequestDataForm(requestDataModel: RequestDataModel)
    
    
    case userChangeEmail(emailFormModel: ChangeEmailModel, email:String)
    case updateBankDetails(bankInfoDetailsModel: UserBankInfoModel)
    case updateUserInfo(userDetails : EditProfileModel)
    case removeProfileImage
    case getUserProfile
    
    
    ///Address
    case getAddressList
    case deletedAddress(id: Int)
    case addUserAddress(addressModel: AddAddressModel)
    case setDefaultAddress(id: Int)
    case setShippingAddress(billing_address_id: Int, shipping_address_id: Int)
    case setBillingAddress(billing_address_id: Int)
    case fetchCountryList
    
    ///Cart Module
    case redeemGiftCard(codeValue:String)
    case searchGiftCard(page: String, keyword:String,ogcards_status:String,order_payment_status:String)
    case setupGiftCard(order_total_amount:String,ogcards_receiver_name:String,ogcards_receiver_email:String)
    case CartListing(cartType: Int,productType:Int)
    case deleteNotShipProduct(cartType: Int)
    case deleteCartItem(key: String, fulfilmentType: Int)
    case cartQuantityUpdate(key: String,quantity: Int)
    case moveCartItemtoWishList(selproductId: String, rowAction: String, removefromCart: Int,fulfilmentType: Int)
    case saveforLaterCartItem(selproductId: String, fulfilmentType: Int)
    case removeItemtosavefromLater(selproductId: String, fulfilmentType: Int,wishListId: String,rowAction: String)
    case fetchCheckOutCoupons
    case applyPromoCode(fullfilmentType: Int, couponCode: String)
    case removePromoCode(fullfilmentType: Int)
    case getFilters(withParam: GetFiltersReqModel)
    
    case categoryData(parentId: Int)
    
    ///WishList
    case getWishListProducts(page: Int, wishListId: String)
    case addtoCartItem(model:AddCartModel)
    
    case addRemoveItemtoWishList(item: WishItemModel)
    case addRemoveItemtoFavourite(selproductId: String, rowAction: Int)
    case fetchMainWishList
    case createWishList(selproductId: String, title: String)
    case deleteWishList(wishListId: String)
    case addRemoveFavouriteItems(selproductId: String, rowAction: Int)
    case fetchFavouriteList(page: Int)
    
    ///Shipping and Pickup
    case shippingSummery(fulfilmentType: Int,conditionType:String,condition:[String:Any])
    case shippingChargeAPI(shippingCharges: JSONDictionary)
    case fetchPickupTimeSlots(addressId: String, pickupBy: String)
    case fetchTimeSlotLits(addressId: String, selectedDate: String, pickUpBy: String, selectedSlot: String )
    case pickupChargeAPI(pickupSlots: JSONDictionary)
    
    ///Wallet
    case fetchTrnascationsList(debit_credit_type: Int, page: Int)
    case withdrawalRequest(bankDetails : WithdrawRequestDataModel)
    case paypalWithDrawRequest(model: PayPalPayOutModel)
    case fetchWithdrawPayoutMethods
    
    ///Payment
    case paymentSummary(payFromWallet: Int, orderId: String,messagesDict:[String:String])
    case paymentWalletGiftSelection(payFromWallet: Int, orderId: String)
    case stripeConnectChargeInfo(orderId: String)
    case useRewardPoint(redeemPoint: String, orderId: String, payFromWallet: Int)
    case removeRewardPoint(orderId: String)
    case bankTransferAPi(model: BankTranferModel)
    
    case fetchPluginDetails(pluginCode: String)
    
    ///Download
    case fetchDownloadList(page: Int)
    
    ///FAQs
    
    case fetchFaQCategoryList
    case faQCategoryDetails(catgeoryId: String)
    
    ///Stripe Payment Gatwway Apis
    
    case createStripeCustomer
    case stripeConnectChargePayment(orderId: String, cardId: String)
    case orderPaymentSucess(orderId: String)
    
    ///Cart Review
    case fetchCartReview
    case confirmOrderCheckout(orderId: String, orderType: String, paymentIntentId: String)
    case chargeAmountfromWallet(orderId: String)
    case noCostOrderReviewConfirmCheckout(orderId: String)
    
    case updateFirebaseToken(params : UpdateTokenModel)
    case appleSignin(token : String, type: Int)
    case resendOtp(userId:String)
    case resendLink(email:String)
    
    // Register
     case changeUserImage(image: JSONDictionary)
    case registerUser(withParams : RegisterDataModel)
    case registerUserWithPhone(withParams : RegisterDataModel)
    case sendMobileVerficationCode(phone: String, code: String)
    case verifyForgotPasswordCode(userId: String, code: String)
    case verifyAddressPhoneNumber(phone_code: String, phone_number: String/*,captchaToken: String*/)
    case verifyMobileVerifcationCode(userId: String, code: String)
    case forgotPasswordResendCode(userId: String, type: String)
    case resendPhoneVerficationCode(phone: String, code: String)
    case getLoginOtp(param: LoginWithOtpReqModel)
    case checkEmailExist(email: String)
    
    case resendOtpUpdateNumber(param: ResendOtpReqModel)
    case verfyOtp(param: VerifyOtpReqModel)
    case getOtp(param: ResendOtpReqModel)
    case updateEmail(param: UpdateEmailReqModel)
    case orderFeedbackForRating(orderId: String)
    case addReview(param: WriteReviewReqModel)

    case returnRequest(param: ReturnOrderRequestModel)
    case exchangeRequest(param: ExchangeOrderRequestModel)
    case removeCard(tokenID: String)

    
   
     
}

extension YKApiProvider: TargetType {
    var baseURL: URL {
        switch self {
        case .deletedAddress, .addUserAddress, .fetchPickupTimeSlots, .fetchTimeSlotLits, .setDefaultAddress, .fetchDownloadList, .removeProfileImage, .updateUserInfo, .getUserProfile, .getAddressList, .fetchFavouriteList, .addRemoveItemtoFavourite, .getOtp, .fetchMainWishList, .addRemoveItemtoWishList, .getWishListProducts, .deleteWishList, .createWishList, .userChangeEmail, .changePassword, .updateBankDetails, .fetchTrnascationsList, .orderDetail, .orderFeedbackForRating, .addReview, .reOrderProduct, .moveCartItemtoWishList, .withdrawalRequest, .orderPaymentSucess, .saveforLaterCartItem,.submitRequestDataForm,.returnRequest,.exchangeRequest,.removeItemtosavefromLater,.fetchWithdrawPayoutMethods,.paypalWithDrawRequest:
        return URL(string: BASE_API_URL_FOR_DASHBOARD)!
        default:
            return URL(string: BASE_API_URL)!
        }
    }
    
    var path: String {
        switch self {
        case .login:
            return "guest_login"
        case .loginUser:
            return "guest-user/login"
        case .addRemoveItemtoWishList(let item):
            let wishListId = item.wishListId?.emptyIsNIL ?? "0"
            return "account/add-remove-wish-list-product/\(item.productId)/\(wishListId)/\(item.rowAction)"
        case .getWishListProducts:
            return "account/search-wish-list-items"
        case .orderDetail(let orderID, let productId):
            return "buyer/view-order/\(orderID)/\(productId)"
        case .reOrderProduct(let productId):
            return "buyer/add-items-to-cart/\(productId)"
        case .getFilterProducts:
            return "products/get-filtered-products"
   
        case .getAddressList:
            return "account/search-addresses"
        case .deletedAddress:
            return "addresses/delete-record"
        case .addUserAddress:
            return "addresses/set-up-address"
        case .changePassword:
            return "account/update-password"
        case .submitContactUsForm:
            return "custom/contact-submit"
        case .userChangeEmail( _, let email):
            if email != ""  {
                return "account/update-email"
              
            } else {
                return "account/update-email-password-using-phone"
            }
           
        case .updateBankDetails:
            return "account/update-bank-info"
        case .CartListing(let cartType,let productType):
            return "cart/listing/\(cartType)/\(productType)"
            //return "account/toggle-product-status/\(selproductId)/\(rowAction)"
        case .deleteCartItem:
            return "cart/remove"
        case .cartQuantityUpdate:
            return "cart/update"
        case .moveCartItemtoWishList(let selproductId, let rowAction, let removefromCart, _):
            return "account/add-remove-wish-list-product/\(selproductId)/0/\(rowAction)/\(removefromCart)"
        case .saveforLaterCartItem(let selproductId, _):
            return "account/move-to-save-for-later/\(selproductId)"
        case .removeItemtosavefromLater(let selproductId, _, let wishListId, let rowAction):
            return "account/add-remove-wish-list-product/\(selproductId)/\(wishListId)/\(rowAction)"
        case .addtoCartItem:
            return "cart/add"
        case .addRemoveFavouriteItems(let selproductId, let rowAction):
            return "account/add-remove-wish-list-product/\(selproductId)/\(rowAction)"
        case .shippingSummery:
            return "checkout/shipping-summary"
        case .shippingChargeAPI:
            return "checkout/set-up-shipping-method"
        case .fetchTrnascationsList:
            return "account/credit-search"
        case .paymentSummary:
            return "checkout/payment-summary"
        case .stripeConnectChargeInfo(let orderId):
            return "stripe-connect-pay/charge/\(orderId)"
        case .fetchPickupTimeSlots(let addressId, let pickupBy):
            return "addresses/slot-days-by-addr/\(addressId)/\(pickupBy)"
            
        case .updateUserInfo:
            return "account/update-profile-info"
        case .removeProfileImage:
            return "account/remove-profile-image"
        case .withdrawalRequest:
            return "account/setup-request-withdrawal"
        case .getUserProfile:
            return "account/profile-info"
            
        case .fetchTimeSlotLits:
            return "addresses/get-time-slots-by-address-and-date"
        case .pickupChargeAPI:
            return "checkout/set-up-pick-up"
        case .setDefaultAddress:
            return "addresses/set-default"
        case .setShippingAddress:
            return "checkout/set-up-address-selection"
        case .setBillingAddress:
            return "checkout/set-up-billing-address-selection"
        case .fetchDownloadList:
            return "buyer/downloads"
        case .fetchFaQCategoryList:
            return "custom/faq-categories-panel"
        case .faQCategoryDetails(let catgeoryId):
            return "custom/search-faqs/faq/\(catgeoryId)"
        case .useRewardPoint:
            return "checkout/payment-summary"
        case .removeRewardPoint:
            return "checkout/remove-reward-points"
        case .createStripeCustomer:
            return "account/bind-customer"
        case .fetchCartReview:
            return "checkout/review-cart"
        case .stripeConnectChargePayment(let orderId, _):
            return "stripe-connect-pay/charge/\(orderId)"
        case .orderPaymentSucess(let orderId):
            return "custom/payment-success/\(orderId)"
        case .confirmOrderCheckout:
            return "checkout/confirm-order"
        case .chargeAmountfromWallet(let orderId):
            return "wallet-pay/charge/\(orderId)"
        case .fetchMainWishList:
            return "account/wish-list-search"
        case .createWishList:
            return "account/setup-wish-list"
        case .deleteWishList:
            return "account/delete-wish-list"
        case .fetchHomePageDetails:
            return "home"
        case .addRemoveItemtoFavourite(let selproductId, let rowAction):
            return "account/toggle-product-status/\(selproductId)/\(rowAction)"
        case .fetchCollectionList:
            return "collections/search"
        case .fetchAllSponsoredProducts:
            return "home/get-all-sponsored-products"
        case .bankTransferAPi(let model):
            return "transfer-bank-pay/send/\(model.orderId ?? "")"
        case .paypalWithDrawRequest:
            return "pay-pal-payout/setup"
        case .fetchPluginDetails:
            return "dashboard/plugins/get-keys"
        case .fetchWithdrawPayoutMethods:
            return "account/payouts"
        case .fetchCheckOutCoupons:
            return "checkout/get-coupons"
        case .applyPromoCode:
            return "cart/apply-promo-code"
        case .removePromoCode:
            return "cart/remove-promo-code"
        case .fetchFavouriteList:
            return "account/search-favourite-list-items"
            
        case .updateFirebaseToken:
            return "guest-user/set-user-push-notification-token"
        case .appleSignin:
            return "apple-login"
        case .resendOtp(let userId):
            return "guest-user/resend-otp/\(userId)"
        case .resendLink(let email):
            return "guest-user/resend-verification/\(email)"
        case .registerUser:
            return "guest-user/register"
            
        case .fetchShippingStatus(let trackingNumber, let historyCourier, let invoiceNumber):
            return "buyer/order-tracking-info/\(trackingNumber)/\(historyCourier)/\(invoiceNumber)"
            
        case .noCostOrderReviewConfirmCheckout(let orderId):
            return "confirm-pay/charge/\(orderId)"
        case .getFilters:
            return "products/filters"
        case .categoryData:
            return "category/structure"
        case .sendMobileVerficationCode:
            return "login/phone"
         case .fetchCountryList:
            return "home/countries"
        case .registerUserWithPhone:
            return "register"
            
        case .verifyForgotPasswordCode:
            return "forgot/verify-code"
        case .verifyAddressPhoneNumber:
            return "checkout/verify-phone"
            
        case .verifyMobileVerifcationCode:
            return "login/phone/verify"
            
        case .forgotPasswordResendCode:
            return "forgot/resend-code"
            
        case .resendPhoneVerficationCode:
            return "login/phone/resend-code"
            
        case .getLoginOtp:
            return "guest-user/get-login-otp"
            
        case .checkEmailExist:
            return "guest-user/check-email-exists"
            
        case .resendOtpUpdateNumber:
            return "account/resend-otp"
            
        case .verfyOtp(let param):
            return "guest-user/validate-otp-api/\(param.flag)/\(param.doLoginFlag)"

        case .getOtp(let param):
            return "account/get-otp/\(param.flag)"
        case .updateEmail:
            return "guest-user/update-email"

        case .changeUserImage:
            return "dashboard/account/upload-profile-image"
        
        case .orderFeedbackForRating(let orderId):
            return "buyer/order-feedback/\(orderId)"
            
        case .addReview:
            return "buyer/setup-order-feedback"
        case .returnRequest:
            return "buyer/setup-order-return-request"
        case .exchangeRequest:
            return "buyer/setup-order-exchange-request"
        case .fetchCountryList:
            return "home/countries"
        case .submitRequestDataForm:
            return "account/setup-request-data"
        case .deleteNotShipProduct(let cartType) :
            
            if cartType == 1 {
                return "cart/remove-shipped-only-products"
            } else {
                return "cart/remove-pickup-only-products"
               
                
            }
        case .searchGiftCard:
            return "dashboard/buyer/search-gift-cards"
        case .setupGiftCard:
            return "dashboard/buyer/setup-gift-card"
        case .paymentWalletGiftSelection:
            return "checkout/wallet-gift-selection"
        case .redeemGiftCard:
            return "dashboard/account/reedem-giftcard"
        case .removeCard:
            return "checkout/delete-card"
        }
    }
    
    var method: Moya.Method {
        // return .post
        switch self {
        case .login, .sendMobileVerficationCode, .registerUserWithPhone, .verifyForgotPasswordCode,.verifyAddressPhoneNumber, .verifyMobileVerifcationCode, .forgotPasswordResendCode, .resendPhoneVerficationCode, .getLoginOtp, .returnRequest,.exchangeRequest, .checkEmailExist, .resendOtpUpdateNumber, .verfyOtp, .loginUser, .getWishListProducts, .orderDetail, .getFilterProducts, .deletedAddress, .addUserAddress, .changePassword, .submitContactUsForm, .userChangeEmail, .updateBankDetails, .deleteCartItem, .cartQuantityUpdate, .moveCartItemtoWishList, .saveforLaterCartItem, .removeItemtosavefromLater, .addtoCartItem, .shippingSummery, .shippingChargeAPI, .fetchTrnascationsList, .paymentSummary, .updateUserInfo, .removeProfileImage, .withdrawalRequest, .fetchTimeSlotLits, .pickupChargeAPI, .setDefaultAddress, .setShippingAddress, .fetchDownloadList,.useRewardPoint, .stripeConnectChargePayment,.confirmOrderCheckout,.createWishList, .deleteWishList, .fetchCollectionList, .bankTransferAPi, .paypalWithDrawRequest, .fetchPluginDetails, .applyPromoCode, .removePromoCode, .fetchFavouriteList, .updateFirebaseToken, .appleSignin, .registerUser,.fetchShippingStatus, .getOtp, .updateEmail, .getFilters, .categoryData, .changeUserImage, .addReview, .setBillingAddress, .fetchCountryList, .submitRequestDataForm,.fetchHomePageDetails,.removeRewardPoint,.searchGiftCard,.setupGiftCard,.paymentWalletGiftSelection,.redeemGiftCard,.removeCard:
            return .post
        case .reOrderProduct, .getAddressList,.CartListing, .addRemoveFavouriteItems, .stripeConnectChargeInfo, .fetchPickupTimeSlots, .getUserProfile, .fetchFaQCategoryList,.fetchCountryList, .faQCategoryDetails, .createStripeCustomer, .fetchCartReview, .orderPaymentSucess, .chargeAmountfromWallet, .fetchMainWishList, .addRemoveItemtoWishList, .addRemoveItemtoFavourite, .fetchAllSponsoredProducts, .fetchWithdrawPayoutMethods, .fetchCheckOutCoupons, .resendOtp, .resendLink,.noCostOrderReviewConfirmCheckout, .orderFeedbackForRating, .deleteNotShipProduct:
            return .get
        }
    }
    
    var sampleData: Data {
        return Data()
    }
    
    var task: Task {
        var params: [String: Any] = [:]
        switch self {
            
        case .fetchHomePageDetails(let page):
            params = ["page": page]
        
        case .login(let userName, let password):
            params = ["username": userName, "password": password]
            
        case .loginUser(let login):
            params = login.loginRequestParameters()
            
        case .getWishListProducts(let page, let wishListId ):
            params = ["page": page, "uwlist_id": wishListId]

        case .getFilterProducts(let withFilter):
            params = withFilter.getParams()
           // params["condition"] = 4
    
        
        case .deletedAddress(let id):
            params = ["id": id]
            
        case .addUserAddress(let addressModel):
            params = addressModel.addAddressRequestParameters()
            
        case .changePassword(let withParams):
            params = withParams.getParams()
            
        case .submitContactUsForm(let contactUsModel):
            params = contactUsModel.contactUsRequestParameters()
            
        case .userChangeEmail(let emailFormModel,let email):
            params = emailFormModel.getParams(email: email)
            
        case .updateBankDetails(let bankInfoDetailsModel):
            params = bankInfoDetailsModel.getParam()
        
        case .deleteCartItem(let key, let fulfilmentType):
            params = ["key": key, "fulfilmentType": fulfilmentType]
            
        case .cartQuantityUpdate(let key, let quantity):
            params = ["key": key, "quantity": quantity]
            
        case .moveCartItemtoWishList( _, _, _, let fulfilmentType):
            params = ["fulfilmentType": fulfilmentType]
            
        case .saveforLaterCartItem( _, let fulfilmentType):
            params = ["fulfilmentType": fulfilmentType]
            
        case .removeItemtosavefromLater( _, let fulfilmentType, _, _):
            params = ["fulfilmentType": fulfilmentType]
            
        case .addtoCartItem(let model):
            params = model.getparmas()

//        case .shippingSummery(let fulfilmentType,let condition):
//            params = ["fulfillmentType": fulfilmentType]
            
        case .shippingSummery(let fulfilmentType,let conditionType,let condition):
            params = ["fulfillmentType": fulfilmentType, "condition": conditionType]
            if condition.count > 0{
                params = params.merge(condition)
            }
            print(params)
            
        case .shippingChargeAPI(let shippingCharges):
            params = shippingCharges
            
        case .fetchTrnascationsList(let debit_credit_type, let page):
            params = ["debit_credit_type": debit_credit_type, "page": page]
            
        case .paymentSummary(let payFromWallet, let orderId, let messagesDict):
            params = ["payFromWallet": payFromWallet, "orderId": orderId ]
            if messagesDict.count > 0{
                params = params.merge(messagesDict)
            }
            print(params)

        case .updateUserInfo(userDetails: let userDetails):
            params = userDetails.profileRequestData
            
        case .withdrawalRequest(let bankDetails):
            params = bankDetails.getBankInfoParms()

        case .fetchTimeSlotLits(let addressId, let selectedDate, let pickUpBy, let selectedSlot):
            params = ["addressId": addressId, "selectedDate": selectedDate, "pickUpBy": pickUpBy, "selectedSlot": selectedSlot  ]
            
        case .pickupChargeAPI(let pickupSlots):
            params = pickupSlots
            
        case .setDefaultAddress(let id):
            params = ["id": id]
            
        case .setShippingAddress(let billing_address_id, let shipping_address_id):
            params = ["billing_address_id": billing_address_id,"shipping_address_id": shipping_address_id]
            
        case .setBillingAddress(let billing_address_id):
            params = ["billing_address_id": billing_address_id]
            
        case .fetchDownloadList(let page):
            params = ["page" : page]

        case .useRewardPoint(let redeemPoint, let orderId, let payFromWallet):
            params = ["redeem_rewards": redeemPoint, "orderId": orderId, "payFromWallet" : payFromWallet]
       
        case .removeRewardPoint(let orderId):
            params = ["orderId": orderId]
       
        case .createStripeCustomer:
            params = [:]
        
        case .stripeConnectChargePayment( _, let cardId):
            params = ["card_id": cardId]
            
        case .confirmOrderCheckout(let orderId, let orderType, let paymentIntentId):
            params = ["order_id": orderId, "order_type": orderType ,"plugin_id": paymentIntentId]
                        
        case .createWishList(let selproductId, let title):
            params = ["selprod_id": selproductId, "uwlist_title": title]
            
        case .deleteWishList(let wishListId):
            params = ["uwlist_id": wishListId]

        case .fetchCollectionList(let collectionId):
            params = ["collection_id" : collectionId]
            
        case .bankTransferAPi(let model):
            params = model.getParams()
            
        case .paypalWithDrawRequest(let model):
            params = model.getParams()
            
        case .fetchPluginDetails(let pluginCode):
            params = ["plugin_code": pluginCode]

        case .applyPromoCode(let fullfilmentType, let couponCode):
            params = ["coupon_code": couponCode, "fulfillmentType": fullfilmentType ]
            
        case .removePromoCode(let fullfilmentType):
            params = ["fulfillmentType": fullfilmentType]
            
        case .fetchFavouriteList(let page):
            params = ["page": page]

        case .updateFirebaseToken(let model):
            params = model.requestParameters()
            
        case .appleSignin(let token, let type):
            params =  ["id_token": token, "type": type]

        case .registerUser(let model):
            params = model.registerRequestParameters()
            
        case .sendMobileVerficationCode(let phone, let code):
            params = ["phone": phone, "phone_code": code]
            
        case .registerUserWithPhone(let model):
            params = model.registerRequestParameters()
            
        case .verifyForgotPasswordCode(let userId, let code):
            params = ["user_id": userId, "verification_code": code]
        case .verifyAddressPhoneNumber(let phone_code, let phone_number/*,let captchaToken*/):
            params = ["phone_code": phone_code, "phone_number": phone_number/*, "g-recaptcha-response": captchaToken*/]
            
        case .verifyMobileVerifcationCode(let userId, let code):
            params = ["user_id": userId, "verification_code": code]
            
        case .getFilters(let model):
            params = model.requestParameters()
                                    
        case .categoryData(let parentId):
            params = ["parentId":parentId]
        
        case .forgotPasswordResendCode(let userId, let type):
            params = ["user_id": userId, "type": type]
            
        case .resendPhoneVerficationCode(let phone, let code):
            params = ["phone": phone, "phone_code": code]
            
        case .getLoginOtp(let param):
            params = param.requestParameters()
            
        case .checkEmailExist(let email):
            params = ["email":email]
                        
        case .resendOtpUpdateNumber(let param):
            params = param.reqParameters()
            
        case .verfyOtp(let param):
            params = param.reqParameters()
            
        case .getOtp(let param):
            params = param.reqParameters()
            
        case .returnRequest(let param):
            var formData = [MultipartFormData]()
            for (key, value) in param.requestParameters() {
                if key == "file" {
                    if let imagesData = value as? UIImage, imagesData.jpegData(compressionQuality: 0.2) != nil {
                        formData.append(MultipartFormData(provider: .data(imagesData.jpegData(compressionQuality: 0.2) ?? Data()), name: key, fileName: "image.jpeg", mimeType: "image/jpeg"))
                    }
                }
                else {
                    formData.append(MultipartFormData(provider: .data("\(value)".data(using: .utf8)!), name: key))
                }
            }
            return .uploadMultipart(formData)
        case .exchangeRequest(let param):
            var formData = [MultipartFormData]()
            for (key, value) in param.exchangeParameters() {
                if key == "file" {
                    if let imagesData = value as? UIImage, imagesData.jpegData(compressionQuality: 0.2) != nil {
                        formData.append(MultipartFormData(provider: .data(imagesData.jpegData(compressionQuality: 0.2) ?? Data()), name: key, fileName: "image.jpeg", mimeType: "image/jpeg"))
                    }
                }
                else {
                    formData.append(MultipartFormData(provider: .data("\(value)".data(using: .utf8)!), name: key))
                }
            }
            return .uploadMultipart(formData)
            
        case .fetchShippingStatus(_, _, _):
            params = [:]
            
        case .noCostOrderReviewConfirmCheckout, .fetchCountryList:
            params = [:]
        case .updateEmail(let param):
            params = param.reqParameters()
            
        case .addReview(let param):
            var formData = [MultipartFormData]()
            for (key, value) in param.reqParameters() {
                if key == "spreview_image[]" {
                    if let imagesData = value as? [UIImage] {
                        for imageData in imagesData {
                            formData.append(MultipartFormData(provider: .data(imageData.jpegData(compressionQuality: 1.0)!), name: key, fileName: "image.jpeg", mimeType: "image/jpeg"))
                        }
                    }
                }
                else {
                    formData.append(MultipartFormData(provider: .data("\(value)".data(using: .utf8)!), name: key))
                }
            }
            return .uploadMultipart(formData)
            
        case .changeUserImage(image: let image):
            var formData = [MultipartFormData]()
            for (key, value) in image {
                if key == "cropped_image" {
                    if let imagesData = value as? UIImage {
                        formData.append(MultipartFormData(provider: .data(imagesData.jpegData(compressionQuality: 0.2)!), name: key, fileName: "image.jpeg", mimeType: "image/jpeg"))
                    }
                }
                else {
                    formData.append(MultipartFormData(provider: .data("\(value)".data(using: .utf8)!), name: key))
                }
            }
            return .uploadMultipart(formData)
            
        case .submitRequestDataForm(requestDataModel: let requestDataModel):
            params = requestDataModel.requestDataRequestParameters()

        case .resendLink,.resendOtp,.fetchCheckOutCoupons, .fetchWithdrawPayoutMethods, .fetchAllSponsoredProducts, .addRemoveItemtoFavourite, .addRemoveItemtoWishList, .fetchMainWishList, .chargeAmountfromWallet( _), .orderPaymentSucess( _), .fetchCartReview, .createStripeCustomer, .fetchHomePageDetails, .removeRewardPoint, .faQCategoryDetails( _), .fetchFaQCategoryList, .getUserProfile, .removeProfileImage, .fetchPickupTimeSlots( _, _), .stripeConnectChargeInfo( _), .addRemoveFavouriteItems( _, _), .CartListing( _), .getAddressList, .reOrderProduct( _), .fetchShippingStatus(_, _, _), .orderDetail( _, _), .noCostOrderReviewConfirmCheckout, .orderFeedbackForRating,.deleteNotShipProduct:
            params = [:]
      
        case .searchGiftCard(let page,let keyword, let ogcards_status,let order_payment_status):
            params = ["page":page,"keyword":keyword,"ogcards_status":ogcards_status,"order_payment_status":order_payment_status]
        case .setupGiftCard(let order_total_amount,let ogcards_receiver_name, let ogcards_receiver_email):
            params = ["order_total_amount":order_total_amount,"ogcards_receiver_name":ogcards_receiver_name,"ogcards_receiver_email":ogcards_receiver_email]
        case .paymentWalletGiftSelection( let payFromWallet,  let orderId):
            params = ["payFromWallet":payFromWallet,"order_id":orderId]
        case .redeemGiftCard(let codeValue):
            params = ["giftcard_code":codeValue]
        case .removeCard(tokenID: let tokenID):
            params = ["tokenId":tokenID]
        }
        
        print(baseURL.absoluteString + path)
        print(params.prettyPrintedJSON ?? "")
        return .requestParameters(parameters: params, encoding: URLEncoding.default)
    }
    
    var headers: [String : String]? {
        var screenType = "3"
        if Device.IS_IPAD {
            screenType = "2"
        }
        var value:[String : String]?
        
        value =  ["X-USER-TYPE" : "1","X-TOKEN": UserDeafultData.loginToken ?? "","X-LANGUAGE-ID" : UserDeafultData.languageId ?? "","X-CURRENCY-ID" : UserDeafultData.currencyCode ?? "","X-TEMP-USER-ID" : UserDeafultData.tempUserId ?? "","X-YK-LAT": UserDeafultData.geoLocationData?.geoLat ?? "","X-YK-LNG": UserDeafultData.geoLocationData?.geoLong ?? "","X-YK-ZIP": UserDeafultData.geoLocationData?.geoZipCode ?? "",
                 "X-YK-COUNTRY-CODE": UserDeafultData.geoLocationData?.geoCountryCode ?? "", "X-YK-ADDRESS": UserDeafultData.geoLocationData?.geoAddress ?? "", "X-SCREEN-TYPE": screenType,"X-APP-SESSION-ID":UserDeafultData.appSessionToken ?? ""]
        print("X-TOKEN: \(UserDeafultData.loginToken ?? "")")
        print(value)
        return value
    }
}

