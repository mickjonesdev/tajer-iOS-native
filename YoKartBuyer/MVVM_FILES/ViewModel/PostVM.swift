//
//  PostVM.swift
//  YoKartBuyer
//
//  Created by Mac on 7/1/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON


class PostVM {
    
    var categoriesViewList : CategoryViewDataModel?
    var wishListResponse : WishListModel?
    var cartDetaisResponse : CartDataModel?
    var shippingResopnse : ShippingSummeryDataModel?
    var carrierList : CarrierDataModel?
    var orderListResponse : OrderListDataModel?
    var orderViewResponse : ViewOrderData?
    var resonsRespons : cancelResonsData?
    var cancelRequestList : RequestModel?
    var returnRequestList : ReturnOrderModel?
    var exchangeRequestList : ExchangeOrderModel?
    var featureCategoryList : FeatureCategoryModel?
    var productAutocompleteList : ProductSearchModel?
    var shopReviewList : ShopReviewDataModel?
    var shopViewList : ShopViewModel?
    
    var paymentSummmeryData : PaymentSummeryModel?
    var baseModelResponse :  AppBaseModel?
    var filterResponseData : GetFilterDataModel?
    var chatListResponse : MessagesDataModel?
    var singleUserChatList : MessagesDataModel?
    var orderReturnDetails : OrderReturnDetailModel?
    
    var orderExchangeDetails : ExchangeOrderDetailsData?
    var returnOrderChatList : MessagesDataModel?
    var exchangeOrderChatList :ExchangeOrderMessagesData?
    var paymentReviewData : ReviewDataModel?
    var rewardsPointData : RewardsOffersDataModel?
    var userNotifications : NotificationDataModel?
    var customNoticationList : CustomNotificationDataModel?
    var shopReoprtList : ReportReasonsDataModel?
    var shopCollectionList : ShopCollectionModel?
    var collectionProductList : CollectionProductDataModel?
    var brandListing : BrandListingDataModel?
    var blogListing : BlogListModel?
    var blogDetils : BlogDetailModel?
    
    init() {}
  
    //MARK: Post Methods
    
    //MARK:- Category List
   
    
    //MARK:- G
    func getProductList(categoryID: String,page : Int,response: @escaping ResponseCallBack) {
        APIManager.getProductList(categoryID: categoryID,page : page, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.categoryviewResponse(userData : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func addRemoveWishList(productId: String,rowAction : String,response: @escaping ResponseCallBack) {
        APIManager.addRemoveWishList(productId: productId, rowAction: rowAction, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
               response(true, message, nil)
               NotificationCenter.default.post(name: .YKUserAllProductToFavorite, object: productId, userInfo: ["isFavorite": rowAction == "1"])
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getWishList(uwlist_id: Int, page: Int,response: @escaping ResponseCallBack) {
        APIManager.getWishList(uwlist_id: uwlist_id, page: page, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.wishListResponse(wishListData : responseData)
                response(true, message, nil)
            }else{
                self.wishListResponse(wishListData : responseData)
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func addtoCart(selprod_id: Int, quantity: Int, addons: String,response: @escaping ResponseCallBack) {
        APIManager.addtoCart(selprod_id: selprod_id, quantity: quantity, addons: addons, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if let cartItem = responseData["data"]["cartItemsCount"].string {
                 CARTITEMCOUNT = cartItem
            }
            if success == "1"{
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func applyPromoCode(coupon_code : String,response: @escaping ResponseCallBack) {
        APIManager.applyPromoCode(coupon_code : coupon_code, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func removePromoCode(response: @escaping ResponseCallBack) {
        APIManager.removePromoCode(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getCartList(response: @escaping ResponseCallBack) {
        APIManager.getCartList(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
              
              self.cartItemsResponse(cartDetailsData : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func cartUpdate(quantity: Int, key: String,response: @escaping ResponseCallBack) {
        APIManager.cartUpdate(quantity: quantity, key: key, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
               response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func removeCartItem(key: String,response: @escaping ResponseCallBack) {
        APIManager.removeCartItem(key: key, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func shippingSummery(response: @escaping ResponseCallBack) {
        APIManager.shippingSummery(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                 self.parseSummeryData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func orderListing(page: Int,status: String,search:String, response: @escaping ResponseCallBack) {
        APIManager.orderListing(page: page, status: status, search: search, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                 self.parseOdersListData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func viewOrder(orderId: String, productId: String,response: @escaping ResponseCallBack) {
        APIManager.viewOrder(orderId: orderId, productId: productId, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.parseViewOdersData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func cancelationResons(response: @escaping ResponseCallBack) {
        APIManager.cancelationResons(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.cancelResonData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func cancelRequest(ocrequest_ocreason_id: Int, ocrequest_message: String, op_id: Int,response: @escaping ResponseCallBack) {
        APIManager.cancelRequest(ocrequest_ocreason_id: ocrequest_ocreason_id, ocrequest_message: ocrequest_message, op_id: op_id, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func returnResons(productId: String,response: @escaping ResponseCallBack) {
        APIManager.returnResons(productId: productId, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                 self.cancelResonData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    func exchangeResons(productId: String,response: @escaping ResponseCallBack) {
        APIManager.exchangeResons(productId: productId, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                 self.cancelResonData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func returnRequest(op_id : Int,orrequest_qty : Int,orrequest_returnreason_id : Int,orrequest_type : Int,orrmsg_msg : String,response: @escaping ResponseCallBack) {
        APIManager.returnRequest(op_id : op_id,orrequest_qty : orrequest_qty,orrequest_returnreason_id : orrequest_returnreason_id,orrequest_type : orrequest_type,orrmsg_msg : orrmsg_msg, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
               
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func addRating(op_id : Int,spreview_title : String,spreview_description : String,productrating : Int,shippingRating : Int,stockRating : Int,packageRating : Int
           ,response: @escaping ResponseCallBack) {
        APIManager.addRating(op_id : op_id,spreview_title : spreview_title,spreview_description : spreview_description,productrating : productrating,shippingRating : shippingRating,stockRating : stockRating,packageRating : packageRating
           ,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func reOrder(productId: String,response: @escaping ResponseCallBack) {
        APIManager.reOrder(productId: productId,successCallback: { (responseDict) in
                guard let responseData = responseDict else {
                    return
                }
                let success = responseData[APIKeys.kStatus].string
                let message = responseData[APIKeys.kMsg].string
                if success == "1"{
                    
                    response(true, message, nil)
                }else{
                    response(false, message, nil)
                }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
   
    func getCancelRequestList(page: Int,response: @escaping ResponseCallBack) {
        APIManager.getCancelRequestList(page: page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
              self.cancelRequestData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getReturnRequestList(page: Int,response: @escaping ResponseCallBack) {
        APIManager.getReturnRequestList(page: page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                  self.returnRequestData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
//    func getExchangeRequestList(page: Int,response: @escaping ResponseCallBack) {
//        APIManager.getExchangeRequestList(page: page,successCallback: { (responseDict) in
//            guard let responseData = responseDict else {
//                return
//            }
//            let success = responseData[APIKeys.kStatus].string
//            let message = responseData[APIKeys.kMsg].string
//            if success == "1"{
//                  self.exchangeRequestData(responseDict : responseData)
//                response(true, message, nil)
//            }else{
//                response(false, message, nil)
//            }
//        }) { (errorReason, error) in
//            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
//        }
//    }
    
    func getExchangeRequestList(page: Int, response: @escaping ResponseCallBack) {
        APIManager.getExchangeRequestList(page: page, successCallback: { (responseDict) in
            print("Received response: \(String(describing: responseDict))") // Log the response

            guard let responseData = responseDict else {
                print("Error: Empty response data")
                response(false, "Empty response data", nil)
                return
            }

            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            print("Success: \(String(describing: success)), Message: \(String(describing: message))") // Log success and message

            if success == "1" {
                self.exchangeRequestData(responseDict: responseData)
                response(true, message, nil)
            } else {
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            let errorMessage = APIManager.errorForNetworkErrorReason(errorReason: errorReason!)
            print("Network error: \(errorMessage)") // Log network error
            response(false, nil, errorMessage)
        }
    }

    
    func orderReceipt(orderId: String,response: @escaping ResponseCallBack) {
        APIManager.orderReceipt(orderId: orderId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.returnRequestData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    /*
    
    func featureCategory(collection_id: String,response: @escaping ResponseCallBack) {
        APIManager.featureCategory(collection_id: collection_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.featureCategoryData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
   */
   
    
    func productSearch(keyword: String,response: @escaping ResponseCallBack) {
        APIManager.productSearch(keyword: keyword,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.productAutocompleteData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func productSorting(keyword : String,sortBy : String,brand : String,brand_id : Int,out_of_stock : Int,price_min_range : Int,price_max_range : Int,currency_id : Int,pageSize : Int,page : Int,prodcat : String,condition : String,optionvalue : String,shop_id : Int,response: @escaping ResponseCallBack) {
        APIManager.productSorting(keyword : keyword,sortBy : sortBy,brand : brand,brand_id : brand_id,out_of_stock : out_of_stock,price_min_range : price_min_range,price_max_range : price_max_range,currency_id : currency_id,pageSize : pageSize,page : page,prodcat : prodcat,condition : condition,optionvalue : optionvalue,shop_id : shop_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                 self.categoryviewResponse(userData : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func sendMessageShop(thread_subject : String,message_text : String,shop_id : Int,response: @escaping ResponseCallBack) {
        APIManager.sendMessageShop(thread_subject : thread_subject,message_text : message_text,shop_id : shop_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
           
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func shopReviewList(shop_user_id : Int,shop_id : Int,page : Int,orderBy : String,pageSize : Int,response: @escaping ResponseCallBack) {
        APIManager.shopReviewList(shop_user_id : shop_user_id,shop_id : shop_id,page : page,orderBy : orderBy,pageSize : pageSize,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.shopreviewData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func reviewHelpful(reviewId : Int,isHelpful : Int,response: @escaping ResponseCallBack) {
        APIManager.reviewHelpful(reviewId : reviewId,isHelpful : isHelpful,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
        
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func shopView(shopId : String,response: @escaping ResponseCallBack) {
        APIManager.shopView(shopId : shopId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                 self.shopviewData(responseDict : responseData)
               response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func selectShippingAddres(billing_address_id : Int,shipping_address_id : Int,response: @escaping ResponseCallBack) {
        APIManager.selectShippingAddres(billing_address_id : billing_address_id,shipping_address_id : shipping_address_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
              
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func carrierServiceList(productkey : String,carriertype : String,response: @escaping ResponseCallBack) {
        APIManager.carrierServiceList(productkey : productkey,carriertype : carriertype,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.carrierListData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func sumbitCarrierdata(data : String,response: @escaping ResponseCallBack) {
        APIManager.sumbitCarrierdata(data : data,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
               
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func paymentSummery(payFromWallet : Int,orderId : String,response: @escaping ResponseCallBack) {
        APIManager.paymentSummery(payFromWallet : payFromWallet, orderId: orderId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.paymentSummery(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func payment(order_type : String,order_id : String,pmethod_id : String,response: @escaping ResponseCallBack) {
        APIManager.payment(order_type : order_type,order_id : order_id,pmethod_id : pmethod_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.baseModelResponse(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func walletCharge(orderId : String,response: @escaping ResponseCallBack) {
        APIManager.walletCharge(orderId : orderId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.paymentSummery(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getFilters(keyword : String,category : String,shop_id : Int,featured : Int,top_products : Int,brand : String,brand_id : Int,response: @escaping ResponseCallBack) {
        APIManager.getFilters(keyword : keyword,category : category,shop_id : shop_id,featured : featured, top_products: top_products, brand: brand, brand_id: brand_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
               self.getFiltereData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getseletedFilterData(withFilter: ProductListingFilterModel,response: @escaping ResponseCallBack) {
        APIManager.getseletedFilterData(withFilter: withFilter,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.categoryviewResponse(userData : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    func getShopseletedFilterData(withFilter: ShopDetailListingFilterModel,response: @escaping ResponseCallBack) {
        APIManager.getShopSeletedFilterData(withFilter: withFilter,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.categoryviewResponse(userData : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func messageList(page : Int,response: @escaping ResponseCallBack) {
        APIManager.messageList(page : page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.chatListparsing(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func singleuserMessagesList(thread_id: Int, page: Int,response: @escaping ResponseCallBack) {
        APIManager.singleuserMessagesList(thread_id: thread_id, page: page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.singleUserchatList(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func sendMessages(message_text: String, message_thread_id: Int, message_id: Int,response: @escaping ResponseCallBack) {
        APIManager.sendMessages(message_text: message_text, message_thread_id: message_thread_id, message_id: message_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
               
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func orderReturnRequestDetails(returnOrderId : String,response: @escaping ResponseCallBack) {
        APIManager.orderReturnRequestDetails(returnOrderId : returnOrderId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.returnOrderDetail(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    func orderExchangeRequestDetails(returnOrderId : String,response: @escaping ResponseCallBack) {
        APIManager.OrderExchangeRequestDetails(returnOrderId : returnOrderId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.exchangeOrderDetail(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }

    
    func withdrawOrderReturnRequest(returnOrderId : String,response: @escaping ResponseCallBack) {
        APIManager.withdrawOrderReturnRequest(returnOrderId : returnOrderId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.returnOrderDetail(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    func withdrawOrderExchangeRequest(returnOrderId : String,response: @escaping ResponseCallBack) {
        APIManager.WithdrawOrderExchangeRequest(returnOrderId : returnOrderId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.returnOrderDetail(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func returnOrderSendMesage(orrmsg_msg : String,orrmsg_orrequest_id : Int,response: @escaping ResponseCallBack) {
        APIManager.returnOrderSendMesage(orrmsg_msg : orrmsg_msg,orrmsg_orrequest_id : orrmsg_orrequest_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    func exchangeOrderSendMesage(orrmsg_msg : String,orrmsg_orrequest_id : Int,response: @escaping ResponseCallBack) {
        APIManager.exchangeOrderSendMesage(orrmsg_msg : orrmsg_msg,orrmsg_orrequest_id : orrmsg_orrequest_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func returnOrderMessages(page : Int,orrequest_id : Int,response: @escaping ResponseCallBack) {
        APIManager.returnOrderMessages(page : page,orrequest_id : orrequest_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.returnOrderchatList(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func exchangeOrderMessages(page : Int,orrequest_id : Int,response: @escaping ResponseCallBack) {
        APIManager.exchangeOrderMessages(page : page,orrequest_id : orrequest_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.exchangeOrderchatList(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    func paymentReview(response: @escaping ResponseCallBack) {
        APIManager.paymentReview(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.paymentReview(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func useRewardsPoint(redeem_rewards : String,orderId : String,response: @escaping ResponseCallBack) {
        APIManager.useRewardsPoint(redeem_rewards : redeem_rewards,orderId : orderId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.rewardsPoint(responseDict : responseData)
             //
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func removeRewardsPoint(orderId: String,response: @escaping ResponseCallBack) {
        APIManager.removeRewardsPoint(orderId: orderId, successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.rewardsPoint(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func userNotification(page: Int,response: @escaping ResponseCallBack) {
        APIManager.userNotification(page: page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.userNotificationList(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    func customPushNotification(page: Int,response: @escaping ResponseCallBack) {
           APIManager.customPushNotification(page: page,successCallback: { (responseDict) in
               guard let responseData = responseDict else {
                   return
               }
               let success = responseData[APIKeys.kStatus].string
               let message = responseData[APIKeys.kMsg].string
               if success == "1"{
                   self.customNotificationList(responseDict : responseData)
                   response(true, message, nil)
               }else{
                   response(false, message, nil)
               }
           }) { (errorReason, error) in
               response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
           }
       }
    
    func reportShop(sreport_reportreason_id : Int,sreport_message : String,shop_id : Int,response: @escaping ResponseCallBack) {
        APIManager.reportShop(sreport_reportreason_id : sreport_reportreason_id,sreport_message : sreport_message,shop_id : shop_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.userNotificationList(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func readAllNotifcations(response: @escaping ResponseCallBack) {
        APIManager.readAllNotifcations(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    //
    func reportReasons(response: @escaping ResponseCallBack) {
        APIManager.reportReasons(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.shopreportList(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func productReview(selprod_id: Int, page: Int,response: @escaping ResponseCallBack) {
        APIManager.productReview(selprod_id: selprod_id, page: page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.shopreviewData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func readNotification(notificationId: String,response: @escaping ResponseCallBack) {
        APIManager.readNotification(notificationId: notificationId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func sponsoredProductList(response: @escaping ResponseCallBack) {
        APIManager.sponsoredProductList(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                
                self.featureCategoryData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func shopCollectiions(page: Int, featured: String,response: @escaping ResponseCallBack) {
        APIManager.shopCollectiions(page: page, featured: featured,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.shopviewData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func shopCollectionItemsList(shopID: String,response: @escaping ResponseCallBack) {
        APIManager.shopCollectionItemsList(shopID: shopID,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.shopCollectionData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func collectionProductListing(shopId: String, collectionId: String,response: @escaping ResponseCallBack) {
        APIManager.collectionProductListing(shopId: shopId, collectionId: collectionId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.collectionProductsData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    func brandListing(response: @escaping ResponseCallBack) {
        APIManager.brandListing(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.brandListing(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func blogListing(page: Int, categoryId: Int,response: @escaping ResponseCallBack) {
        APIManager.blogListing(page: page, categoryId: categoryId, successCallback: { (responseDict) in
               guard let responseData = responseDict else {
                   return
               }
               let success = responseData[APIKeys.kStatus].string
               let message = responseData[APIKeys.kMsg].string
               if success == "1"{
                   self.blogListing(responseDict : responseData)
                   response(true, message, nil)
               }else{
                   response(false, message, nil)
               }
           }) { (errorReason, error) in
               response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
           }
       }
    
    func blogDetails(blogID : String,response: @escaping ResponseCallBack) {
        APIManager.blogDetails(blogID : blogID,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.blogDetails(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func addRemoveFavourite(ProductId: String, rowAction: String,response: @escaping ResponseCallBack) {
           APIManager.addRemoveFavourite(ProductId: ProductId, rowAction: rowAction,successCallback: { (responseDict) in
               guard let responseData = responseDict else {
                   return
               }
               let success = responseData[APIKeys.kStatus].string
               let message = responseData[APIKeys.kMsg].string
               if success == "1"{
                   response(true, message, nil)
               }else{
                   response(false, message, nil)
               }
           }) { (errorReason, error) in
               response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
           }
       }
    func reportFrom(selprod_name: String, spreport_title: String,spreport_comments: String,spreport_selprod_id: String,response: @escaping ResponseCallBack) {
        APIManager.reportForm(selprod_name: selprod_name, spreport_title: spreport_title, spreport_comments: spreport_comments, spreport_selprod_id: spreport_selprod_id, successCallback: { (responseDict) in
               guard let responseData = responseDict else {
                   return
               }
               let success = responseData[APIKeys.kStatus].string
               let message = responseData[APIKeys.kMsg].string
               if success == "1"{
                   response(true, message, nil)
               }else{
                   response(false, message, nil)
               }
           }) { (errorReason, error) in
               response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
           }
       }
    
    func isNotify(spno_email: String, spno_phone: String,spno_phone_dcode: String,spno_selprod_id: String,response: @escaping ResponseCallBack) {
        APIManager.isNotified(spno_email: spno_email, spno_phone: spno_phone, spno_phone_dcode: spno_phone_dcode, spno_selprod_id: spno_selprod_id, successCallback: { (responseDict) in
               guard let responseData = responseDict else {
                   return
               }
               let success = responseData[APIKeys.kStatus].string
               let message = responseData[APIKeys.kMsg].string
               if success == "1"{
                   response(true, message, nil)
               }else{
                   response(false, message, nil)
               }
           }) { (errorReason, error) in
               response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
           }
       }
    
    func getFavouriteList(page: Int,response: @escaping ResponseCallBack) {
        APIManager.getFavouriteList(page: page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.wishListResponse(wishListData : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
  
}//


