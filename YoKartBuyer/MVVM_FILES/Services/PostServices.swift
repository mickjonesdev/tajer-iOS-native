//
//  PostServices.swift
//  YoKartBuyer
//
//  Created by Mac on 7/1/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import UIKit
import Alamofire

enum PostServices: APIService {
    
    //MARK:- WishList/Favourite Module
    case AddRemoveWishList(productId : String,rowAction : String)
    case AddRemoveFavourite(ProductId : String,rowAction : String)
    case GetWishList(uwlist_id : Int,page : Int)
    case GetFavouriteList(page : Int)
    case productsAutoCompleteVehicleMake(keyword:String)
    case productsAutoCompleteVehicleModel(vmakeId:String, keyword:String,page : Int)
    
    case CategotyData(parentId : Int)
    case GetProductList(categoryID : String,page : Int)
    

    //MARK:- Cart Module
    case AddCart(selprod_id : Int,quantity : Int,addons :String)
    case ApplyPromoCode(coupon_code : String)
    case RemovePromoCode
    case GetCartList
    case CartQuantityUpdate(quantity : Int,key : String)
    case RemoveCart(key : String)
    
    case ReportForm(selprod_name:String,spreport_title:String,spreport_comments:String,spreport_selprod_id:String)
    case isNotified(spno_email:String,spno_phone:String,spno_phone_dcode:String,spno_selprod_id:String)
    //MARK:- Shipping Module
    case ShippingSummery
    case SelectShippingAddres(billing_address_id : Int,shipping_address_id : Int)
    case CarrierServiceList(productkey : String,carriertype : String)
    case sumbitCarrierData(data : String)
    
    //MARK:- Order Listing Module
    case OrderListing(page : Int, status: String,serach:String)
    case ViewOrder(orderId : String,productId : String)
    case CancelResons
    case CancelRequest(ocrequest_ocreason_id : Int,ocrequest_message : String,op_id : Int)
    case ReturnResons(productId : String)
    case ExchnageResons(productId : String)
    case ReturnRequest(op_id : Int,orrequest_qty : Int,orrequest_returnreason_id : Int,orrequest_type : Int,orrmsg_msg : String)
    case AddRating(op_id : Int,spreview_title : String,spreview_description : String,productrating : Int,shippingRating : Int,stockRating : Int,packageRating : Int)
    case ReOrder(productId : String)
    case GetCancelRequest(page : Int)
    case GetReturnRequests(page : Int)
    case GetExchangeRequests(page : Int)
    case OrderReceipt(orderId : String)
    case OrderReturnRequestDetails(returnOrderId : String)
    case OrderExchangeRequestDetails(returnOrderId : String)
    case WithdrawOrderReturnRequest(returnOrderId : String)
    case WithdrawOrderExchangeRequest(returnOrderId : String)
    //MARK:- Product Module
    case FeatureCategoty(collection_id : String)
    case ProductDetails(productId : String,page : Int)
    case ProductNewDetails(productId : String, page : Int)
    case ProductSearch(keyword : String)
    case ProductReview(selprod_id : Int,page : Int)
    
    case SponsoredProduct
   
  
    //MARK:- Shop Module Apis
    case SendMessageShop(thread_subject : String,message_text : String,shop_id : Int)
    case ShopReviewList(shop_user_id : Int,shop_id : Int,page : Int,orderBy : String,pageSize : Int)
    case ReviewHelpful(reviewId : Int,isHelpful : Int)
    case Shopreview(shopId : String)
    case ReportShop(sreport_reportreason_id : Int,sreport_message : String,shop_id : Int)
    case ReportReasons
    case ShopCollectiions(page : Int,featured : String)
    case ShopCollectionItemsList(shopID : String)
    case CollectionProductListing(shopId : String,collectionId : String)
    
    
    //MARK:- Payment Module
    case PaymentSummery(payFromWallet : Int,orderId : String)
    case Payment(order_type : String,order_id : String,pmethod_id : String)
    case WalletCharge(orderId : String)
    case PaymentReview
    
    //MARK:- Filter and Sorting Module
    case ProductSorting(keyword : String,sortBy : String,brand : String,brand_id : Int,out_of_stock : Int,price_min_range : Int,price_max_range : Int,currency_id : Int,pageSize : Int,page : Int,prodcat : String,condition : String,optionvalue : String,shop_id : Int)
    case GetFilters(keyword : String,category : String,shop_id : Int,featured : Int,top_products : Int,brand : String,brand_id : Int)
    case getFilterData(withFilter : ProductListingFilterModel)
    case getShopFilterData(withFilter : ShopDetailListingFilterModel)
    
    //MARK:-  Message Module
    case MessageList(page : Int)
    case SingleuserMessagesList(thread_id : Int,page : Int)
    case SendMessages(message_text : String,message_thread_id : Int,message_id : Int)
    case ReturnOrderSendMesage(orrmsg_msg : String,orrmsg_orrequest_id : Int)
    case ExchangeOrderSendMesage(oermsg_msg : String,oermsg_oerequest_id : Int)

    case ReturnOrderMessages(page : Int,orrequest_id : Int)
    case ExchangeOrderMessages(page : Int,oerequest_id : Int)
    
    //MARK:- Rewards Point Module
    case UseRewardsPoint(redeem_rewards : String,orderId : String)
    case RemoveRewardsPoint(orderId : String)
    
    //MARK:- Notification Module
    case UserNotification(page : Int)
    case CustomPushNotification(page : Int)
    case ReadNotification(notificationId : String)
    case ReadAllNotifcations
    case trackBannerIds(bannerID:String)
    case trackShopIds(shopID:String)
    case trackSlideShopIds(slideId: String)
    case trackProductsIds(productId: String)
    //MARK:- Brand Listing Module
     case BrandList
    
    //MARK:- Blog  Module
    case BlogListing(page : Int,categoryId : Int)
    case BlogDetails(blogID : String)
    
    
  
    //MARK:- Url Path
    var path: String {
        var path = ""
        switch self {
       
        case .CategotyData:
            path = BASE_API_URL.appending("category/structure")
            
        case .GetProductList( _ , let categoryID):
            path = BASE_API_URL.appending("category/view\("/")\(categoryID)")
            
        case .AddRemoveWishList(let productId,let rowAction ):
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/add-remove-wish-list-product/\(productId)/0/\(rowAction)")
            
        case .GetWishList:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/search-wish-list-items")
            
        case .AddCart:
            path = BASE_API_URL.appending("cart/add")
            
        case .ApplyPromoCode:
            path = BASE_API_URL.appending("cart/apply-promo-code")
            
        case .RemovePromoCode:
            path = BASE_API_URL.appending("cart/remove-promo-code")
            
        case .GetCartList:
            path = BASE_API_URL.appending("cart/listing")
            
        case .CartQuantityUpdate:
            path = BASE_API_URL.appending("cart/update")
            
        case .RemoveCart:
            path = BASE_API_URL.appending("cart/remove")
        case .ReportForm:
            
            path = BASE_API_URL.appending("products/setup-product-report")
        case .isNotified:
            path = BASE_API_URL.appending("products/add-notifyme")
        case .ShippingSummery:
            path = BASE_API_URL.appending("checkout/shipping-summary")
            
        case .OrderListing:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/order-search-listing")
            
        case .ViewOrder(let orderId,let productId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/view-order/\(orderId)/\(productId)")
            
        case .CancelResons:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/order-cancellation-reasons")
            
        case .CancelRequest:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/setup-order-cancel-request")
            
        case .ReturnResons(let productId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/order-return-requests-reasons/\(productId)")
        case .ExchnageResons(let productId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/order-exchange-requests-reasons/\(productId)")
           
        case .ReturnRequest:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/setup-order-return-request")
            
        case .AddRating:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/setup-order-feedback")
            
        case .ReOrder(let productId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/add-items-to-cart/\(productId)")
            
        case .GetCancelRequest:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/order-cancellation-request-search")
            
        case .GetReturnRequests:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/order-return-request-search")
        case .GetExchangeRequests:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/order-exchange-request-search")
            
        case .OrderReceipt(let orderId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/order-receipt/\(orderId)")
            
        case .FeatureCategoty:
            path = BASE_API_URL.appending("collections/search")
            
        case .ProductDetails(let productId):
            path = BASE_API_URL.appending("products/view/\(productId)")
            
        case .ProductSearch:
            path = BASE_API_URL.appending("products/search-producttags-autocomplete")
       
        case .ProductSorting:
            path = BASE_API_URL.appending("products/get-filtered-products")
       
        case .SendMessageShop:
            path = BASE_API_URL.appending("shops/set-up-send-message")
       
        case .ShopReviewList:
            path = BASE_API_URL.appending("reviews/search-for-shop")
        
        case .ReviewHelpful:
            path = BASE_API_URL.appending("reviews/mark-helpful")
       
        case .Shopreview(let shopId):
            path = BASE_API_URL.appending("shops/view/\(shopId)")
      
        case .SelectShippingAddres:
            path = BASE_API_URL.appending("checkout/set-up-address-selection")
       
        
        case .CarrierServiceList(let productkey, let carriertype):
            path = BASE_API_URL.appending("checkout/get-carrier-services-list/\(productkey)/\(carriertype)")
        
        case .sumbitCarrierData:
            path = BASE_API_URL.appending("checkout/set-up-shipping-method")
       
        case .PaymentSummery:
            path = BASE_API_URL.appending("checkout/payment-summary")
       
        case .Payment:
            path = BASE_API_URL.appending("checkout/confirm-order")
        
        case .WalletCharge(let orderId):
            path = BASE_API_URL.appending("wallet-pay/charge/\(orderId)")
       
        case .GetFilters:
            path = BASE_API_URL.appending("products/filters")
       
        case .getFilterData:
            path = BASE_API_URL.appending("products/get-filtered-products")
        case.getShopFilterData:
            path = BASE_API_URL.appending("products/get-filtered-products")
        
        case .MessageList:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/message-search")
        
        case .SingleuserMessagesList:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/thread-message-search")
       
        case .SendMessages:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/send-message")
       
        case .OrderReturnRequestDetails(let returnOrderId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/view-order-return-request/\(returnOrderId)")
            
        case .OrderExchangeRequestDetails(let returnOrderId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/view-order-exchange-request/\(returnOrderId)")
      
        case .WithdrawOrderReturnRequest(let returnOrderId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/withdraw-order-return-request/\(returnOrderId)")
        case .WithdrawOrderExchangeRequest(let returnOrderId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/withdraw-order-exchange-request/\(returnOrderId)")
        case .ReturnOrderSendMesage:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/set-up-return-order-request-message")
        case .ExchangeOrderSendMesage:
            path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/set-up-exchange-order-request-message")
            
        case .ReturnOrderMessages:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/order-return-request-message-search")
        case .ExchangeOrderMessages:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/order-exchange-request-message-search")
        case .PaymentReview:
            path = BASE_API_URL.appending("checkout/review-cart")
       
        case .UseRewardsPoint:
            path = BASE_API_URL.appending("checkout/use-reward-points")
       
        case .RemoveRewardsPoint:
            path = BASE_API_URL.appending("checkout/remove-reward-points")
        
        case .UserNotification:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/notifications")
      
        case .ReportShop:
            path = BASE_API_URL.appending("shops/set-up-shop-spam")
        
        case .ReportReasons:
            path = BASE_API_URL.appending("shops/shop-report-reasons")
       
        case .ProductReview:
            path = BASE_API_URL.appending("reviews/search-for-product")
       
        case .ReadNotification(let notificationId):
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/mark-notification-read/\(notificationId)")
       
        case .SponsoredProduct:
            path = BASE_API_URL.appending("home/get-all-sponsored-products")
        
        case .ShopCollectiions:
            path = BASE_API_URL.appending("shops/search")
        
        case .ShopCollectionItemsList(let shopID):
            path = BASE_API_URL.appending("shops/get-shop-collection-listing/\(shopID)")
        
        case .CollectionProductListing(let shopId, let collectionId):
            path = BASE_API_URL.appending("shops/collection/\(shopId)/\(collectionId)")
        
        case .BrandList:
            path = BASE_API_URL.appending("brands")
       
        case .BlogListing:
            path = BASE_API_URL.appending("blog/blog-list")
        
        case .BlogDetails(let blogID):
            path = BASE_API_URL.appending("blog/post-detail/\(blogID)")
        
        case .AddRemoveFavourite(let ProductId, let rowAction):
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/toggle-product-status/\(ProductId)/\(rowAction)")
        
        case .GetFavouriteList:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/search-favourite-list-items")
       
        case .CustomPushNotification:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/push-notifications")
       
        case .ReadAllNotifcations:
            path = BASE_API_URL_FOR_DASHBOARD.appending("account/read-all-notifications")
        case .ProductNewDetails( let productId, let page):
            path = BASE_API_URL.appending("products/view/\(productId)")
        case .trackBannerIds(bannerID: let bannerID):
            path = BASE_API_URL.appending("banner/track/\(bannerID)")
        case .trackShopIds(shopID: let shopID):
            path = BASE_API_URL.appending("shops/track/\(shopID)")
        case .trackSlideShopIds(slideId: let slideId):
            path = BASE_API_URL.appending("slides/track/\(slideId)")
        case .trackProductsIds(productId: let productId):
            path = BASE_API_URL.appending("products/track/\(productId)")
        case .productsAutoCompleteVehicleMake(keyword: let keyword):
            path = BASE_API_URL.appending("products/autoCompleteVehicleMake")
        case .productsAutoCompleteVehicleModel(vmakeId: let vmakeId, keyword: let keyword, page: let page):
            path = BASE_API_URL.appending("products/autoCompleteVehicleModel")
        }
        //
        return path
    }
    //category/view
    
    var resource: Resource {
        var resource: Resource!
        var headerDict: HTTPHeaders = []
        
        var screenType = "3"
        
        if Device.IS_IPAD {
            screenType = "2"
        }
        headerDict =  ["X-USER-TYPE" : "1","X-TOKEN": UserDeafultData.loginToken ?? "","X-LANGUAGE-ID" : UserDeafultData.languageId ?? "","X-CURRENCY-ID" : UserDeafultData.currencyCode ?? "","X-TEMP-USER-ID" : UserDeafultData.tempUserId ?? "","X-YK-LAT": UserDeafultData.geoLocationData?.geoLat ?? "","X-YK-LNG": UserDeafultData.geoLocationData?.geoLong ?? "","X-YK-ZIP": UserDeafultData.geoLocationData?.geoZipCode ?? "",
                       "X-YK-COUNTRY-CODE": UserDeafultData.geoLocationData?.geoCountryCode ?? "", "X-YK-ADDRESS": UserDeafultData.geoLocationData?.geoAddress ?? "", "X-SCREEN-TYPE": screenType,"X-APP-SESSION-ID":UserDeafultData.appSessionToken ?? "" ]
       
        switch self {
         
        case let .CategotyData(parentId):
            var parameterDict = JSONDictionary()
            parameterDict[APIKeys.kparentId] = parentId
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            //return resource
        
        case let .GetProductList(_ ,page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
       
        case .AddRemoveWishList( _ , _ ):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
           
       
        case let .GetWishList(uwlist_id,page):
            var parameterDict = JSONDictionary()
            parameterDict["uwlist_id"] = uwlist_id
            parameterDict["page"] = page
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
           
            
       
        case let .AddCart(selprod_id, quantity, addons):
             var parameterDict = JSONDictionary()
             parameterDict["selprod_id"] = selprod_id
             parameterDict["quantity"] = quantity
             parameterDict["addons"] = addons
             resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
          
           
        case let .ApplyPromoCode(coupon_code):
            var parameterDict = JSONDictionary()
            parameterDict["coupon_code"] = coupon_code
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
           
       
        case .RemovePromoCode:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
            
        case .GetCartList:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
       
        case let .CartQuantityUpdate(quantity, key):
            var parameterDict = JSONDictionary()
            parameterDict["quantity"] = quantity
             parameterDict["key"] = key
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case let .RemoveCart(key):
            var parameterDict = JSONDictionary()
            parameterDict["key"] = key
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        case let .ReportForm(selprod_name, spreport_title, spreport_comments, spreport_selprod_id):
            var parameterDict = JSONDictionary()
            parameterDict["selprod_name"] = selprod_name
            parameterDict["spreport_title"] = spreport_title
            parameterDict["spreport_comments"] = spreport_comments
            parameterDict["spreport_selprod_id"] = spreport_selprod_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case let .isNotified(spno_email, spno_phone, spno_phone_dcode, spno_selprod_id):
            var parameterDict = JSONDictionary()
            parameterDict["spno_email"] = spno_email
            parameterDict["spno_phone"] = spno_phone
            parameterDict["spno_phone_dcode"] = spno_phone_dcode
            parameterDict["spno_selprod_id"] = spno_selprod_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case .ShippingSummery:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
      
        case let  .OrderListing(page,status,search):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            parameterDict["status"] = status
            parameterDict["keyword"] = search
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case .ViewOrder(_,_):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case .CancelResons:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
       
        case let .CancelRequest(ocrequest_ocreason_id,ocrequest_message,op_id):
            var parameterDict = JSONDictionary()
            parameterDict["ocrequest_ocreason_id"] = ocrequest_ocreason_id
            parameterDict["ocrequest_message"] = ocrequest_message
            parameterDict["op_id"] = op_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case .ReturnResons(_):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        case .ExchnageResons(_):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
           
        
        case let.ReturnRequest(op_id, orrequest_qty, orrequest_returnreason_id,orrequest_type, orrmsg_msg):
            var parameterDict = JSONDictionary()
            parameterDict["orrequest_qty"] = orrequest_qty
            parameterDict["orrequest_returnreason_id"] = orrequest_returnreason_id
            parameterDict["op_id"] = op_id
            parameterDict["orrequest_type"] = orrequest_type
            parameterDict["orrmsg_msg"] = orrmsg_msg
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case let .AddRating(op_id,spreview_title, spreview_description, productrating, shippingRating, stockRating, packageRating):
            var parameterDict = JSONDictionary()
            parameterDict["review_rating[1]"] = productrating
            parameterDict["review_rating[2]"] = shippingRating
            parameterDict["oreview_rating[3]"] = stockRating
            parameterDict["review_rating[4]"] = packageRating
            parameterDict["op_id"] = op_id
            parameterDict["spreview_title"] = spreview_title
            parameterDict["spreview_description"] = spreview_description
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
      
        case  .ReOrder(_):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case let .GetCancelRequest(page):
             var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case let .GetReturnRequests(page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        case let .GetExchangeRequests(page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        case .OrderReceipt( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
       
        case let .FeatureCategoty(collection_id):
            var parameterDict = JSONDictionary()
            parameterDict["collection_id"] = collection_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
     
        case let .ProductNewDetails(_ , page):
            var parameterDict = JSONDictionary()
            
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        case .ProductDetails(_):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case let .ProductSearch(keyword):
            var parameterDict = JSONDictionary()
            parameterDict["keyword"] = keyword
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
      
        case let .ProductSorting(keyword, sortBy, brand, brand_id, out_of_stock, price_min_range, price_max_range, currency_id, pageSize, page , prodcat, condition, optionvalue, shop_id):
            var parameterDict = JSONDictionary()
            parameterDict["keyword"] = keyword
            parameterDict["sortBy"] = sortBy
            parameterDict["brand"] = brand
            parameterDict["brand_id"] = brand_id
            parameterDict["out_of_stock"] = out_of_stock
            parameterDict["price-min-range"] = price_min_range
            parameterDict["price-max-range"] = price_max_range
            parameterDict["currency_id"] = currency_id
            parameterDict["pageSize"] = pageSize
            parameterDict["page"] = page
            parameterDict["prodcat"] = prodcat
            parameterDict["condition"] = condition
            parameterDict["optionvalue"] = optionvalue
            parameterDict["shop_id"] = shop_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case let .SendMessageShop(thread_subject,message_text,shop_id):
            var parameterDict = JSONDictionary()
            parameterDict["thread_subject"] = thread_subject
            parameterDict["message_text"] = message_text
            parameterDict["shop_id"] = shop_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case let .ShopReviewList(shop_user_id,shop_id,page,orderBy,pageSize):
            var parameterDict = JSONDictionary()
            parameterDict["shop_user_id"] = shop_user_id
            parameterDict["shop_id"] = shop_id
            parameterDict["page"] = page
            parameterDict["orderBy"] = orderBy
            parameterDict["pageSize"] = pageSize
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case let .ReviewHelpful(reviewId,isHelpful):
            var parameterDict = JSONDictionary()
            parameterDict["reviewId"] = reviewId
            parameterDict["isHelpful"] = isHelpful
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case .Shopreview( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case let .SelectShippingAddres(billing_address_id,shipping_address_id):
            var parameterDict = JSONDictionary()
            parameterDict["billing_address_id"] = billing_address_id
            parameterDict["shipping_address_id"] = shipping_address_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case .CarrierServiceList( _, _):
             let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
       
        case .sumbitCarrierData(let data):
            var parameterDict = JSONDictionary()
            parameterDict["data"] = data
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case let .PaymentSummery(payFromWallet,orderId):
            var parameterDict = JSONDictionary()
            parameterDict["payFromWallet"] = payFromWallet
            parameterDict["orderId"] = orderId
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case let .Payment(order_type,order_id,pmethod_id):
            var parameterDict = JSONDictionary()
            parameterDict["order_type"] = order_type
            parameterDict["order_id"] = order_id
            parameterDict["plugin_id"] = pmethod_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case .WalletCharge( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case let .GetFilters(keyword,category,shop_id,featured,top_products,brand,brand_id):
            var parameterDict = JSONDictionary()
            parameterDict["keyword"] = keyword
            parameterDict["category"] = category
            parameterDict["shop_id"] = shop_id
            parameterDict["featured"] = featured
            parameterDict["top_products"] = top_products
          //  parameterDict["brand"] = brand
            parameterDict["brand_id"] = brand_id
            parameterDict["position"] = 1
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)

        case let .getFilterData(filter):
         let parameterDict = filter.getParams()
         resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        case let .getShopFilterData(filter):
         let parameterDict = filter.getParams()
         resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case let .MessageList(page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case let .SingleuserMessagesList(thread_id,page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            parameterDict["thread_id"] = thread_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case let .SendMessages(message_text, message_thread_id, message_id):
            var parameterDict = JSONDictionary()
            parameterDict["message_text"] = message_text
            parameterDict["message_thread_id"] = message_thread_id
            parameterDict["message_id"] = message_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case .OrderReturnRequestDetails( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        case .OrderExchangeRequestDetails( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case .WithdrawOrderReturnRequest( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
            
        case .WithdrawOrderExchangeRequest( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
            
            
            
        case let .ReturnOrderSendMesage(orrmsg_msg,orrmsg_orrequest_id):
            var parameterDict = JSONDictionary()
            parameterDict["orrmsg_msg"] = orrmsg_msg
            parameterDict["orrmsg_orrequest_id"] = orrmsg_orrequest_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case let .ExchangeOrderSendMesage(orrmsg_msg,orrmsg_orrequest_id):
            var parameterDict = JSONDictionary()
            parameterDict["oermsg_msg"] = orrmsg_msg
            parameterDict["oermsg_oerequest_id"] = orrmsg_orrequest_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
            
            
        case let .ReturnOrderMessages(page,orrequest_id):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            parameterDict["orrequest_id"] = orrequest_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case let .ExchangeOrderMessages(page,orrequest_id):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            parameterDict["oerequest_id"] = orrequest_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        
        case .PaymentReview:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
            
        case let .UseRewardsPoint(redeem_rewards,orderId):
            var parameterDict = JSONDictionary()
            parameterDict["redeem_rewards"] = redeem_rewards
            parameterDict["orderId"] = orderId
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case .RemoveRewardsPoint(let orderId):
            var parameterDict = JSONDictionary()
            parameterDict["orderid"] = orderId
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case let .UserNotification(page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case let .ReportShop(sreport_reportreason_id,sreport_message,shop_id):
            var parameterDict = JSONDictionary()
            parameterDict["sreport_reportreason_id"] = sreport_reportreason_id
            parameterDict["sreport_message"] = sreport_message
            parameterDict["shop_id"] = shop_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
       case .ReportReasons:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case let .ProductReview(selprod_id,page):
            var parameterDict = JSONDictionary()
            parameterDict["selprod_id"] = selprod_id
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case .ReadNotification:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case .SponsoredProduct:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case let .ShopCollectiions(page,featured):
            var parameterDict = JSONDictionary()
            parameterDict["featured"] = featured
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
      
        case .ShopCollectionItemsList( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case .CollectionProductListing:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case .BrandList:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
       
        case let .BlogListing(page,categoryId):
            var parameterDict = JSONDictionary()
            parameterDict["categoryId"] = categoryId
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case .BlogDetails( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case .AddRemoveFavourite( _, _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        
        case let .GetFavouriteList(page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
                      
       
        case .CustomPushNotification(let page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
       
        case .ReadAllNotifcations:
             let parameterDict = JSONDictionary()
             resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        case .trackBannerIds(bannerID: let bannerID):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        case .trackShopIds(shopID: let shopID):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        case .trackSlideShopIds(slideId: let slideId):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        case .trackProductsIds(productId: let productId):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict , headers: headerDict)
        case let .productsAutoCompleteVehicleMake(keyword):
            var parameterDict = JSONDictionary()
            parameterDict["keyword"] = keyword
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        case let .productsAutoCompleteVehicleModel(vmakeId, keyword, page):
            var parameterDict = JSONDictionary()
            parameterDict["vmake_id"] = vmakeId
            parameterDict["keyword"] = keyword
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)

        }
        return resource
     }
    
}

extension APIManager {

    class func getCategoryList(parentId: Int, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.CategotyData(parentId: parentId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    
    class func getProductList(categoryID: String,page : Int, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.GetProductList(categoryID: categoryID, page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func addRemoveWishList(productId: String,rowAction : String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.AddRemoveWishList(productId: productId, rowAction: rowAction).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getWishList(uwlist_id: Int, page: Int, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.GetWishList(uwlist_id: uwlist_id, page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func addtoCart(selprod_id: Int, quantity: Int, addons: String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.AddCart(selprod_id: selprod_id, quantity: quantity, addons: addons).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func applyPromoCode(coupon_code: String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ApplyPromoCode(coupon_code: coupon_code).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func removePromoCode(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.RemovePromoCode.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getCartList(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.GetCartList.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func cartUpdate(quantity: Int, key: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.CartQuantityUpdate(quantity: quantity, key: key).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func removeCartItem(key: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.RemoveCart(key: key).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func reportForm(selprod_name: String,spreport_title: String,spreport_comments: String,spreport_selprod_id: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReportForm(selprod_name: selprod_name, spreport_title: spreport_title, spreport_comments: spreport_comments, spreport_selprod_id: spreport_selprod_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func isNotified(spno_email: String,spno_phone: String,spno_phone_dcode: String,spno_selprod_id: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.isNotified(spno_email: spno_email, spno_phone: spno_phone, spno_phone_dcode: spno_phone_dcode, spno_selprod_id: spno_selprod_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func shippingSummery(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ShippingSummery.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func orderListing(page: Int,status: String,search:String ,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.OrderListing(page: page, status: status, serach: search).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }

    class func viewOrder(orderId: String, productId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ViewOrder(orderId: orderId, productId: productId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }

    class func cancelationResons (successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.CancelResons.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func cancelRequest(ocrequest_ocreason_id: Int, ocrequest_message: String, op_id: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.CancelRequest(ocrequest_ocreason_id: ocrequest_ocreason_id, ocrequest_message: ocrequest_message, op_id: op_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func returnResons(productId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReturnResons(productId: productId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func exchangeResons(productId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ExchnageResons(productId: productId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func returnRequest(op_id : Int,orrequest_qty : Int,orrequest_returnreason_id : Int,orrequest_type : Int,orrmsg_msg : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReturnRequest(op_id : op_id,orrequest_qty : orrequest_qty,orrequest_returnreason_id : orrequest_returnreason_id,orrequest_type : orrequest_type,orrmsg_msg : orrmsg_msg).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func addRating(op_id : Int,spreview_title : String,spreview_description : String,productrating : Int,shippingRating : Int,stockRating : Int,packageRating : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.AddRating(op_id : op_id,spreview_title : spreview_title,spreview_description : spreview_description,productrating : productrating,shippingRating : shippingRating,stockRating : stockRating,packageRating : packageRating).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func reOrder(productId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReOrder(productId: productId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getCancelRequestList(page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.GetCancelRequest(page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getReturnRequestList(page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.GetReturnRequests(page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func getExchangeRequestList(page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.GetExchangeRequests(page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    
    class func orderReceipt(orderId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.OrderReceipt(orderId: orderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func featureCategory(collection_id: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.FeatureCategoty(collection_id: collection_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func productDetail(productId: String,page:Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ProductNewDetails(productId : productId, page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    
    class func productSearch(keyword: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ProductSearch(keyword: keyword).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func productSorting(keyword : String,sortBy : String,brand : String,brand_id : Int,out_of_stock : Int,price_min_range : Int,price_max_range : Int,currency_id : Int,pageSize : Int,page : Int,prodcat : String,condition : String,optionvalue : String,shop_id : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ProductSorting(keyword: keyword, sortBy: sortBy, brand: brand, brand_id: brand_id, out_of_stock: out_of_stock, price_min_range: price_min_range, price_max_range: price_max_range, currency_id: currency_id, pageSize: pageSize, page: page, prodcat: prodcat, condition: condition, optionvalue: optionvalue, shop_id: shop_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func sendMessageShop(thread_subject : String,message_text : String,shop_id : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.SendMessageShop(thread_subject : thread_subject,message_text : message_text,shop_id : shop_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func shopReviewList(shop_user_id : Int,shop_id : Int,page : Int,orderBy : String,pageSize : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ShopReviewList(shop_user_id : shop_user_id,shop_id : shop_id,page : page,orderBy : orderBy,pageSize : pageSize).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func reviewHelpful(reviewId : Int,isHelpful : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReviewHelpful(reviewId : reviewId,isHelpful : isHelpful).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func shopView(shopId : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.Shopreview(shopId : shopId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func selectShippingAddres(billing_address_id : Int,shipping_address_id : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.SelectShippingAddres(billing_address_id : billing_address_id,shipping_address_id : shipping_address_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func carrierServiceList(productkey : String,carriertype : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.CarrierServiceList(productkey : productkey,carriertype : carriertype).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func sumbitCarrierdata(data : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.sumbitCarrierData(data : data).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func paymentSummery(payFromWallet : Int,orderId : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.PaymentSummery(payFromWallet : payFromWallet, orderId: orderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func payment(order_type : String,order_id : String,pmethod_id : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.Payment(order_type : order_type,order_id : order_id,pmethod_id : pmethod_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
//    class func productsAutoCompleteVehicleModel(vmakeId:  String, keyword: String, page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
//        PostServices.productsAutoCompleteVehicleModel(vmakeId: vmakeId, keyword: keyword, page: page).request(success: { (response) in
//            successCallback(response)
//        }, failure: failureCallback)
//    }
    class func productsAutoCompleteVehicleModel(vmakeId:  String, keyword: String, page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
    PostServices.productsAutoCompleteVehicleModel(vmakeId: vmakeId, keyword: keyword, page: page).request(success: { (response) in
            // Log the response for debugging
            print("API Request Successful: \(response)")
            successCallback(response)
        }, failure: { (errorReason, error) in
            // Log error details
            print("API Request Failed: \(String(describing: errorReason))")
            failureCallback(errorReason, error)
        })
    }
    class func productsAutoCompleteVehicleMake(keyword: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.productsAutoCompleteVehicleMake(keyword: keyword).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    
}
    
    class func walletCharge(orderId : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.WalletCharge(orderId: orderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getFilters(keyword : String,category : String,shop_id : Int,featured : Int,top_products : Int,brand : String,brand_id : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.GetFilters(keyword : keyword,category : category,shop_id : shop_id,featured : featured,top_products : top_products,brand : brand, brand_id: brand_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getseletedFilterData(withFilter: ProductListingFilterModel,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.getFilterData(withFilter: withFilter).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func getShopSeletedFilterData(withFilter: ShopDetailListingFilterModel,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.getShopFilterData(withFilter: withFilter).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func messageList(page : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.MessageList(page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func singleuserMessagesList(thread_id: Int, page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.SingleuserMessagesList(thread_id: thread_id, page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func sendMessages(message_text: String, message_thread_id: Int, message_id: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.SendMessages(message_text: message_text, message_thread_id: message_thread_id, message_id: message_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func orderReturnRequestDetails(returnOrderId : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.OrderReturnRequestDetails(returnOrderId : returnOrderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func OrderExchangeRequestDetails(returnOrderId : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.OrderExchangeRequestDetails(returnOrderId : returnOrderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func withdrawOrderReturnRequest(returnOrderId : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.WithdrawOrderReturnRequest(returnOrderId : returnOrderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func WithdrawOrderExchangeRequest(returnOrderId : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.WithdrawOrderExchangeRequest(returnOrderId : returnOrderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    
    class func returnOrderSendMesage(orrmsg_msg : String,orrmsg_orrequest_id : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReturnOrderSendMesage(orrmsg_msg : orrmsg_msg,orrmsg_orrequest_id : orrmsg_orrequest_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    
    class func exchangeOrderSendMesage(orrmsg_msg : String,orrmsg_orrequest_id : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ExchangeOrderSendMesage(oermsg_msg : orrmsg_msg,oermsg_oerequest_id : orrmsg_orrequest_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func returnOrderMessages(page : Int,orrequest_id : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReturnOrderMessages(page : page,orrequest_id : orrequest_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func exchangeOrderMessages(page : Int,orrequest_id : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ExchangeOrderMessages(page : page,oerequest_id : orrequest_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func paymentReview(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.PaymentReview.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func removeRewardsPoint(orderId : String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.RemoveRewardsPoint(orderId : orderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func useRewardsPoint(redeem_rewards : String,orderId : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.UseRewardsPoint(redeem_rewards : redeem_rewards,orderId : orderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func userNotification(page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.UserNotification(page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func readAllNotifcations(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReadAllNotifcations.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func trackBannerIds(id:String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.trackBannerIds(bannerID: id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func trackShopIds(id:String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.trackShopIds(shopID: id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func trackSlideShopIds(id:String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.trackSlideShopIds(slideId: id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func trackProductsIds(id:String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.trackProductsIds(productId: id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    class func customPushNotification(page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.CustomPushNotification(page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func reportShop(sreport_reportreason_id : Int,sreport_message : String,shop_id : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReportShop(sreport_reportreason_id : sreport_reportreason_id,sreport_message : sreport_message,shop_id : shop_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func reportReasons(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReportReasons.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func productReview(selprod_id: Int, page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ProductReview(selprod_id: selprod_id, page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func readNotification(notificationId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ReadNotification(notificationId: notificationId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func sponsoredProductList (successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.SponsoredProduct.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func shopCollectiions(page: Int, featured: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ShopCollectiions(page: page, featured: featured).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func shopCollectionItemsList(shopID: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.ShopCollectionItemsList(shopID: shopID).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func collectionProductListing(shopId: String, collectionId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.CollectionProductListing(shopId: shopId, collectionId: collectionId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func brandListing (successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.BrandList.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func blogListing(page: Int, categoryId: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.BlogListing(page: page, categoryId: categoryId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func blogDetails(blogID : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.BlogDetails(blogID: blogID).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func addRemoveFavourite(ProductId: String, rowAction: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
           PostServices.AddRemoveFavourite(ProductId: ProductId, rowAction: rowAction).request(success: { (response) in
               successCallback(response)
           }, failure: failureCallback)
       }
    
    class func getFavouriteList(page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        PostServices.GetFavouriteList(page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    


}




