//
//  AppDelegate.swift
//  YoKartBuyer
//
//  Created by Mac on 6/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//


import Foundation
import UIKit
import Alamofire

enum UserServices: APIService{
    
    //MARK:- User Login Signup Module
    case Login(model: LoginModel)
    case UserRegister(user_name : String,user_username : String,user_email : String,user_password: String,password1 : String,agree : Int,user_newsletter_signup : Int,signUpWithPhone : Int,user_phone : String,user_dial_code : String,user_country_iso : String)
    
    case ReviewDetail(selprod_id:String,withImage : String,withoutImage : String,page : String)
    
    case ForgotPassword(user_email_username : String,withPhone : Int,user_phone : String,user_dial_code : String,user_country_iso : String/*,captchaToken: String*/)
    case VerifyEmail(new_email : String,conf_new_email : String)
    case ResendLink(userEmail : String)
   
    //MARK:- Login with OTP Module
    case VerifyOTP(flge :String,user_id : Int,upv_otp : Int,isUpdateNumber : Bool,recoverPwd : Int/*,recaptchaToken : String*/)
    case ResendOTP(userId : String)
    case GetOTP(flag : String,user_phone : String,user_dial_code : String,user_country_iso : String)
    case ResendOTPUpdateNumber(user_phone : String,user_dial_code : String,user_country_iso : String)
    
    //MARK:- Social Logins
    case GoogleLogin(accessToken : String,type : Int, referralToken: String)
    case FacebookLogin(accessToken : String,type : Int,referralToken: String)
    case InstagramLogin(accessToken : String,type : Int,referralToken: String)
    case AppleSigIn(id_token : String,type : Int,referralToken: String)
    case SocialPulginEnable
   
    //MARK:- Home Data Module
    case HomeData
    
    //MARK:- Get Currency
    case GetCurrency
    
    //MARK:- Language Labels
    case GetAllLanguages
    case GetLanguageFile
    
    //MARK:- Address Module
    case GetAddressList
    case DeleteAddress(id : Int)
    case SetDefaultAddress(id : Int)
    case AddAddress(ua_state_id : Int,ua_identifier : String,ua_name : String,ua_address1 : String,ua_address2 : String,ua_country_id : Int,ua_city : String,ua_zip : String,ua_phone : String,ua_id : String,isDefault:Int)
    case GetCountriesList
    case GetStateList(countryID: String)
   
    //MARK:- User Account Module
    case ChangePassword(current_password : String,new_password : String,conf_new_password : String)
    case ResetPassword (new_pwd : String,confirm_pwd : String,user_id : String,token : String)
    case UpdateBankDetails(ub_bank_name : String,ub_account_holder_name : String,ub_account_number : Int,ub_ifsc_swift_code : String,ub_bank_address : String)
    case RemoveProfileImage
    case GetUserProfile
    case Logout(fcmToken : String,userType: String)
    case UpdateUserProfile(user_country_id : Int,user_state_id : Int,user_name : String,user_phone : String,user_city : String,user_comapny : String,user_profile_info : String,user_products_services : String,user_dob : String)
    case UpdateEmail(new_email : String,conf_new_email : String,current_password : String)
    case GetUserInfo(currency : Int)
    case ContactUs(name : String,email : String,phone : String,message : String)
    case UpdateFirebaseToken(deviceToken : String,deviceOs : Int,userType : String)
   
    //MARK:- Offers Module
    case ShareEarn
    case OffersCoupons
    case RewardsPoint(page : Int)
   
    //MARK:- Payment Module
    case UserTranscations(page : Int,debit_credit_type : Int)
    case WithdrawalRequest(withdrawal_amount : Float,ub_bank_name : String,ub_account_holder_name : String,ub_account_number : String,ub_ifsc_swift_code : String,ub_bank_address : String,withdrawal_comments : String)
    case SetupWalletRecharge(amount : Float)
   
    //MARK:- Get Temp Token
    case GetTempToken
    
    //MARK:- Download Module
    case DownloadFile(page : Int)
    case DownloadLink(page : Int)
    case GetDownloadLink(linkId : String,orderId : String)
    
    
    //MARK:- Stripe Payment Module
    case GetStripeCardList
    case RemoveStripeCard(cardId: String)
    case SetDefaultCard(source: String)
    case StripeConnectChargeInfo(orderID: String)
    case StripeConnectChargePayment(orderID: String,card_id: String)
    case DistributepaymentAPI(orderID: String,paymentIntentID: String)
    case paymentSucessAPI(orderID: String)
    case deleteAccount
    
   //Get Aggrement Urls
    case AgreementUrl
     var path: String {
        var path = ""
        
         switch self {
             
         case .Login:
             path = BASE_API_URL.appending("guest-user/login")
             
         case .UserRegister:
             path = BASE_API_URL.appending("guest-user/register")
             
         case .ForgotPassword:
             path = BASE_API_URL.appending("guest-user/forgot-password")
             
         case .GoogleLogin:
             path = BASE_API_URL.appending("google-login")
             
         case .FacebookLogin:
             path = BASE_API_URL.appending("facebook-login")
             
         case .InstagramLogin(let accessToken, _, _):
             path = BASE_API_URL.appending("instagram-login?code=\(accessToken)")
             
         case .AppleSigIn:
             path = BASE_API_URL.appending("apple-login")
             
         case .GetUserInfo:
             path = BASE_API_URL.appending("profile_info")
             
         case .HomeData:
             path = BASE_API_URL.appending("home")
             
         case .GetCountriesList:
             path = BASE_API_URL.appending("home/countries")
             
         case .AddAddress:
             path = BASE_API_URL_FOR_DASHBOARD.appending("addresses/set-up-address")
             
         case .GetAddressList:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/search-addresses")
             
         case .DeleteAddress:
             path = BASE_API_URL_FOR_DASHBOARD.appending("addresses/delete-record")
             
         case .SetDefaultAddress:
             path = BASE_API_URL_FOR_DASHBOARD.appending("addresses/set-default")
             
         case .ChangePassword:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/update-password")
             
         case .ResetPassword:
             path = BASE_API_URL.appending("guest-user/reset-password-setup")
             
         case .UpdateBankDetails:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/update-bank-info")
             
         case .RemoveProfileImage:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/remove-profile-image")
             
         case .GetUserProfile:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/profile-info")
             
         case .Logout:
             path = BASE_API_URL.appending("guest-user/logout")
             
         case .UpdateUserProfile:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/update-profile-info")
             
         case .UpdateEmail:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/update-email")
             
         case .ShareEarn:
             path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/share-earn-url")
             
         case .OffersCoupons:
             path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/search-offers")
             
         case .RewardsPoint:
             path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/reward-points-search")
             
         case .ContactUs:
             path = BASE_API_URL.appending("custom/contact-submit")
             
         case .UserTranscations:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/credit-search")
             
         case .WithdrawalRequest:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/setup-request-withdrawal")
             
         case .DownloadFile:
             path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/download-search")
             
         case .DownloadLink:
             path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/download-links-search")
             
         case .SetupWalletRecharge:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/set-up-wallet-recharge")
             
         case .UpdateFirebaseToken:
             path = BASE_API_URL.appending("guest-user/set-user-push-notification-token")
             
         case .AgreementUrl:
             path = BASE_API_URL.appending("custom/signup-agreement-urls")
             
         case .GetCurrency:
             path = BASE_API_URL.appending("home/currencies")
             
         case .GetTempToken:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/get-temp-token")
             
         case .GetDownloadLink(let linkId, let orderId):
             path = BASE_API_URL_FOR_DASHBOARD.appending("buyer/download-digital-product-from-link/\(linkId)/\(orderId)")
             
         case .GetAllLanguages:
             path = BASE_API_URL.appending("home/languages")
             
         case .GetLanguageFile:
             path = BASE_API_URL.appending("home/language-labels")
             
         case .VerifyEmail:
             path = BASE_API_URL.appending("guest-user/update-email")
             
         case .SocialPulginEnable:
             path = BASE_API_URL.appending("social-media-auth/get-status")
             
         case .VerifyOTP(let flge, _, _, _,_):
             if flge == "" {
                 path = BASE_API_URL.appending("guest-user/validate-otp-api")
             } else {
                 path = BASE_API_URL.appending("guest-user/validate-otp-api/\(flge)")
             }
         case .ResendOTP(let userId):
             path = BASE_API_URL.appending("guest-user/resend-otp/\(userId)")
             
         case .ResendLink(let userEmail):
             path = BASE_API_URL.appending("guest-user/resend-verification/\(userEmail)")
             
         case .GetOTP(let flag,_,_,_):
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/get-otp/\(flag)")
             
         case .ResendOTPUpdateNumber:
             path = BASE_API_URL.appending("account/resend-otp")
             
         case .GetStripeCardList:
             path = BASE_API_URL.appending("stripe-connect-pay/get-customer")
             
         case .RemoveStripeCard:
             path = BASE_API_URL.appending("stripe-connect-pay/remove-card")
             
         case .SetDefaultCard:
             path = BASE_API_URL.appending("stripe-connect-pay/mark-card-as-default")
             
         case .StripeConnectChargeInfo(let orderID):
             path = BASE_API_URL.appending("stripe-connect-pay/charge/\(orderID)")
             
         case .StripeConnectChargePayment(let orderID, _):
             path = BASE_API_URL.appending("stripe-connect-pay/charge/\(orderID)")
             
         case .DistributepaymentAPI(let orderID, let paymentIntentID):
             path = BASE_API_URL.appending("stripe-connect-pay/distribute/\(orderID)/\(paymentIntentID)")
             
         case .GetStateList(let countryID):
             path = BASE_API_URL.appending("home/states/\(countryID)")
             
         case .paymentSucessAPI(let orderID):
             path = BASE_API_URL_FOR_DASHBOARD.appending("custom/payment-success/\(orderID)")
             
         case .deleteAccount:
             path = BASE_API_URL_FOR_DASHBOARD.appending("account/send-truncate-request")
         case .ReviewDetail :
             path = BASE_API_URL.appending("reviews/search-for-product")
         }
        
       
       print(path)
        return path
    }
    
    var resource: Resource {
        let resource: Resource
        
        var headerDict:HTTPHeaders = []
        
        var screenType = "3"
        
        if Device.IS_IPAD {
            screenType = "2"
        }
        headerDict =  ["X-USER-TYPE" : "1","X-TOKEN": UserDeafultData.loginToken ?? "","X-LANGUAGE-ID" : UserDeafultData.languageId ?? "","X-CURRENCY-ID" : UserDeafultData.currencyCode ?? "","X-TEMP-USER-ID" : UserDeafultData.tempUserId ?? "","X-YK-LAT": UserDeafultData.geoLocationData?.geoLat ?? "","X-YK-LNG": UserDeafultData.geoLocationData?.geoLong ?? "","X-YK-ZIP": UserDeafultData.geoLocationData?.geoZipCode ?? "",
                       "X-YK-COUNTRY-CODE": UserDeafultData.geoLocationData?.geoCountryCode ?? "", "X-YK-ADDRESS": UserDeafultData.geoLocationData?.geoAddress ?? "", "X-SCREEN-TYPE": screenType,"X-APP-SESSION-ID":UserDeafultData.appSessionToken ?? "" ]
        
        switch self {
         
        case let .Login(model):
            var parameterDict = JSONDictionary()
            parameterDict = model.loginRequestParameters()
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case let .UserRegister(user_name,user_username, user_email,user_password,password1,agree,user_newsletter_signup,signUpWithPhone,user_phone,user_dial_code,user_country_iso):
            var parameterDict = JSONDictionary()
            parameterDict[APIKeys.ksignupFullname] = user_name
            parameterDict[APIKeys.ksignupUsername] = user_username
            parameterDict[APIKeys.ksignupEmail] = user_email
            parameterDict[APIKeys.ksignupPswrd] = user_password
            parameterDict[APIKeys.kpassword1] = password1
            parameterDict[APIKeys.kagree] = agree
            parameterDict["signUpWithPhone"] = signUpWithPhone
            parameterDict["user_phone"] = user_phone
            parameterDict["user_dial_code"] = user_dial_code
            parameterDict["user_country_iso"] = user_country_iso
             parameterDict[APIKeys.kuser_newsletter_signup] = user_newsletter_signup
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case let .ForgotPassword(user_email_username,withPhone,user_phone,user_dial_code,user_country_iso):
            var parameterDict = JSONDictionary()
            parameterDict[APIKeys.kforgotUseremail] = user_email_username
            parameterDict["withPhone"] = withPhone
            parameterDict["user_phone"] = user_phone
            parameterDict["user_phone_dcode"] = user_dial_code
            parameterDict["user_country_iso"] = user_country_iso
//            parameterDict["g-recaptcha-response"] = captchaToken
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
            
        case let .GoogleLogin(accessToken,type,referralToken):
            var parameterDict = JSONDictionary()
            parameterDict["accessToken"] = accessToken
            parameterDict["type"] = type
            parameterDict["referralToken"] = referralToken
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case let .FacebookLogin(accessToken,type,referralToken):
            var parameterDict = JSONDictionary()
            parameterDict["accessToken"] = accessToken
            parameterDict["type"] = type
            parameterDict["referralToken"] = referralToken
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case let .GetUserInfo(currency):
            var parameterDict = JSONDictionary()
            parameterDict[APIKeys.kcurrency] = currency

            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
        case .HomeData:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case .GetCountriesList:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .AddAddress(ua_state_id, ua_identifier, ua_name, ua_address1, ua_address2, ua_country_id, ua_city, ua_zip, ua_phone, ua_id,isDefault):
            var parameterDict = JSONDictionary()
            parameterDict[APIKeys.kua_state_id] = ua_state_id
            parameterDict[APIKeys.kua_identifier] = ua_identifier
            parameterDict[APIKeys.kua_name] = ua_name
            parameterDict[APIKeys.kua_address1] = ua_address1
            parameterDict[APIKeys.kua_address2] = ua_address2
            parameterDict[APIKeys.kua_country_id] = ua_country_id
            parameterDict[APIKeys.kua_city] = ua_city
            parameterDict[APIKeys.kua_zip] = ua_zip
            parameterDict[APIKeys.kua_phone] = ua_phone
            parameterDict[APIKeys.kua_id] = ua_id
            parameterDict[APIKeys.kisDefault] = isDefault

            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
           
        case .GetAddressList:
            resource = Resource(method: .post, parameters: ["String": ""] , headers: headerDict)
      
        case let .DeleteAddress(id):
             var parameterDict = JSONDictionary()
             parameterDict[APIKeys.kid] = id
             resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
       
        case let .SetDefaultAddress(id):
            var parameterDict = JSONDictionary()
            parameterDict[APIKeys.kid] = id

            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
       
        case let .ChangePassword(current_password,new_password,conf_new_password):
            var parameterDict = JSONDictionary()
            parameterDict[APIKeys.kcurrent_password] = current_password
            parameterDict[APIKeys.knew_password] = new_password
            parameterDict[APIKeys.kconf_new_password] = conf_new_password

            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
            
            
        case let .ResetPassword(new_pwd,confirm_pwd,user_id,token):
             var parameterDict = JSONDictionary()
             parameterDict["new_pwd"] = new_pwd
             parameterDict["confirm_pwd"] = confirm_pwd
             parameterDict["user_id"] = user_id
             parameterDict["token"] = token
             resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
         case let .UpdateBankDetails(ub_bank_name,ub_account_holder_name,ub_account_number,ub_ifsc_swift_code,ub_bank_address):
            var parameterDict = JSONDictionary()
            parameterDict[APIKeys.kub_bank_name] = ub_bank_name
            parameterDict[APIKeys.kub_account_holder_name] = ub_account_holder_name
            parameterDict[APIKeys.kub_account_number] = ub_account_number
            parameterDict[APIKeys.kub_ifsc_swift_code] = ub_ifsc_swift_code
            parameterDict[APIKeys.kub_bank_address] = ub_bank_address

            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        
        case .RemoveProfileImage:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case .GetUserProfile:
            let parameterDict = JSONDictionary()

            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
        
        case let .Logout(fcmToken,userType):
             var parameterDict = JSONDictionary()
             parameterDict["fcmToken"] = fcmToken
             parameterDict["userType"] = userType
             resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
       
        case let .UpdateUserProfile(user_country_id, user_state_id, user_name, user_phone, user_city,user_comapny,  user_profile_info, user_products_services, user_dob):
            var parameterDict = JSONDictionary()
            parameterDict[APIKeys.kuser_country_id] = user_country_id
            parameterDict[APIKeys.kuser_state_id] = user_state_id
            parameterDict[APIKeys.kuser_name] = user_name
            parameterDict[APIKeys.kuser_phone] = user_phone
            parameterDict[APIKeys.kuser_city] = user_city
            parameterDict[APIKeys.kuser_company] = user_comapny
            parameterDict[APIKeys.kuser_profile_info] = user_profile_info
            parameterDict[APIKeys.kuser_dob] = user_dob
            parameterDict[APIKeys.kuser_products_services] = user_products_services

            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .UpdateEmail(new_email,conf_new_email,current_password):
             var parameterDict = JSONDictionary()
             parameterDict[APIKeys.knew_email] = new_email
             parameterDict[APIKeys.kconf_new_email] = conf_new_email
             parameterDict[APIKeys.kcurrent_password] = current_password

             resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
       
        case .ShareEarn:
            let parameterDict = JSONDictionary()

            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
      
        case .OffersCoupons:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case let .RewardsPoint(page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page

            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .ContactUs(name,email,phone,message):
            var parameterDict = JSONDictionary()
            parameterDict["name"] = name
            parameterDict["email"] = email
            parameterDict["phone"] = phone
            parameterDict["message"] = message

            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
       
        case let .UserTranscations(page,debit_credit_type):
             var parameterDict = JSONDictionary()
             parameterDict["page"] = page
             parameterDict["debit_credit_type"] = debit_credit_type

            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .WithdrawalRequest(withdrawal_amount, ub_bank_name,  ub_account_holder_name,  ub_account_number,ub_ifsc_swift_code,ub_bank_address,  withdrawal_comments):
            var parameterDict = JSONDictionary()
            parameterDict["withdrawal_amount"] = withdrawal_amount
            parameterDict["ub_bank_name"] = ub_bank_name
            parameterDict["ub_account_holder_name"] = ub_account_holder_name
            parameterDict["ub_account_number"] = ub_account_number
            parameterDict["ub_ifsc_swift_code"] = ub_ifsc_swift_code
            parameterDict["ub_bank_address"] = ub_bank_address
            parameterDict["withdrawal_comments"] = withdrawal_comments

            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
      
        case let .DownloadFile(page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page

            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .DownloadLink(page):
            var parameterDict = JSONDictionary()
            parameterDict["page"] = page
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .SetupWalletRecharge(amount):
            var parameterDict = JSONDictionary()
            parameterDict["amount"] = amount
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .UpdateFirebaseToken(deviceToken,deviceOs,userType):
            var parameterDict = JSONDictionary()
            parameterDict["deviceToken"] = deviceToken
            parameterDict["deviceOs"] = deviceOs
            parameterDict["userType"] = userType
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
       
        case .AgreementUrl:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
       
        case .GetCurrency:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
        
        case .GetTempToken:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case .GetDownloadLink( _, _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
        
        case .GetAllLanguages:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case .GetLanguageFile:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case let .AppleSigIn(id_token,type,referralToken):
            var parameterDict = JSONDictionary()
            parameterDict["id_token"] = id_token
            parameterDict["type"] = type
            parameterDict["referralToken"] = referralToken
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
            
        case let .InstagramLogin(_,type,referralToken):
            var parameterDict = JSONDictionary()
           // parameterDict["code"] = accessToken
            parameterDict["type"] = type
            parameterDict["referralToken"] = referralToken
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .VerifyEmail(new_email,conf_new_email):
            var parameterDict = JSONDictionary()
            parameterDict["new_email"] = new_email
            parameterDict["conf_new_email"] = conf_new_email
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
       
        case .SocialPulginEnable:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case let .VerifyOTP(_, user_id,upv_otp,_,recoverPwd):
             var parameterDict = JSONDictionary()
             parameterDict["user_id"] = user_id
             parameterDict["upv_otp"] = upv_otp
             parameterDict["recoverPwd"] = recoverPwd
//            parameterDict["g-recaptcha-response"] = token
             resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case .ResendOTP:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
        
        case .ResendLink(_):
             let parameterDict = JSONDictionary()
             resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case let.GetOTP(_,user_phone,user_dial_code,user_country_iso):
            var parameterDict = JSONDictionary()
            parameterDict["user_phone"] = user_phone
            parameterDict["user_phone_dcode"] = user_dial_code
            parameterDict["user_country_iso"] = user_country_iso
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .ResendOTPUpdateNumber(user_phone,user_dial_code,user_country_iso):
            var parameterDict = JSONDictionary()
            parameterDict["user_phone"] = user_phone
            parameterDict["user_phone_dcode"] = user_dial_code
            parameterDict["user_country_iso"] = user_country_iso
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case .GetStripeCardList:
             let parameterDict = JSONDictionary()
             resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case let .RemoveStripeCard(cardId):
            var parameterDict = JSONDictionary()
            parameterDict["cardId"] = cardId
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case let .SetDefaultCard(source):
            var parameterDict = JSONDictionary()
            parameterDict["source"] = source
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
       
        case .StripeConnectChargeInfo( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case .StripeConnectChargePayment(_, let card_id):
            var parameterDict = JSONDictionary()
            parameterDict["card_id"] = card_id
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        
        case .DistributepaymentAPI( _, _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
        
        case .GetStateList( _):
            let parameterDict = JSONDictionary()
            resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
       
        case .paymentSucessAPI( _):
             let parameterDict = JSONDictionary()
             resource = Resource(method: .get, parameters: parameterDict, headers: headerDict)
        case .deleteAccount:
            let parameterDict = JSONDictionary()
            resource = Resource(method: .post, parameters: parameterDict, headers: headerDict)
        case let .ReviewDetail(selprod_id,withImage, withoutImage, page):
            var parameterDict = JSONDictionary()
            parameterDict["withImages"] = withImage
            parameterDict["withoutImages"] = withoutImage
            parameterDict["page"] = page
            parameterDict["selprod_id"] = selprod_id
            resource = Resource(method: .post, parameters: parameterDict , headers: headerDict)
        }
        return resource
    }
}

extension APIManager {
    
    //MARK:- LOGIN
    class func login(model: LoginModel ,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.Login(model: model).request(success: { (response) in
                successCallback(response)
            }, failure: failureCallback)
    }
    
    
    //MARK:- REGISTER
    class func userRegister(user_name : String,user_username : String,user_email : String,user_password: String,password1: String, agree: Int, user_newsletter_signup: Int,signUpWithPhone: Int, user_phone: String,user_dial_code : String,user_country_iso: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.UserRegister(user_name : user_name,user_username : user_username,user_email : user_email,user_password: user_password, password1: password1, agree: agree, user_newsletter_signup: user_newsletter_signup,signUpWithPhone: signUpWithPhone, user_phone: user_phone, user_dial_code: user_dial_code, user_country_iso: user_country_iso).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    //MARK:- get review Detail
    class func getReviewDetail(selprod_id:String,withImage : String,withoutImage : String,page : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.ReviewDetail(selprod_id: selprod_id, withImage: withImage, withoutImage: withoutImage, page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
     //MARK:- FORGOT PASSWORD
    class func forgotPswrd(user_email_username : String,withPhone: Int, user_phone: String, user_dial_code: String, user_country_iso: String/*,captchaToken: String*/,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.ForgotPassword(user_email_username : user_email_username, withPhone: withPhone, user_phone: user_phone, user_dial_code: user_dial_code, user_country_iso: user_country_iso/*,captchaToken: captchaToken*/).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    //MARK:- GOOGLE LOGIN
    class func googleLogin(accessToken : String,type : Int,referralToken: String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GoogleLogin(accessToken : accessToken,type : type, referralToken: referralToken).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
     //MARK:- FACEBOOk LOGIN
    class func facebookLogin(accessToken : String,type : Int,referralToken: String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.FacebookLogin(accessToken : accessToken,type  : type, referralToken: referralToken).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    //MARK:- INSTAGRAM LOGIN
    class func instagramLogin(accessToken: String, type: Int,referralToken: String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.InstagramLogin(accessToken: accessToken, type: type, referralToken: referralToken).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    
    class func appleSigIn(id_token: String, type: Int,referralToken: String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.AppleSigIn(id_token: id_token, type: type, referralToken: referralToken).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
   
    class func getUserInfo(currency : Int, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetUserInfo(currency : currency).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    
    class func homeDataApi(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.HomeData.request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getCountries(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetCountriesList.request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
   
    class func addAddress(ua_state_id : Int,ua_identifier : String,ua_name : String,ua_address1 : String,ua_address2 : String,ua_country_id : Int,ua_city : String,ua_zip : String,ua_phone : String,ua_id : String,isDefault:Int, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.AddAddress(ua_state_id : ua_state_id,ua_identifier : ua_identifier,ua_name : ua_name,ua_address1 : ua_address1,ua_address2 : ua_address2,ua_country_id : ua_country_id,ua_city : ua_city,ua_zip : ua_zip,ua_phone : ua_phone, ua_id: ua_id, isDefault: isDefault).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getAddressList(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetAddressList.request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func deleteAddress(id : Int, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.DeleteAddress(id: id).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }

   
    class func setdefaultAddress(id : Int, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.SetDefaultAddress(id: id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
 
    class func changePswrd(current_password: String, new_password: String, conf_new_password: String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.ChangePassword(current_password: current_password, new_password: new_password, conf_new_password: conf_new_password).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func resetPassword(new_pwd: String, confirm_pwd: String, user_id: String, token: String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.ResetPassword(new_pwd: new_pwd, confirm_pwd: confirm_pwd, user_id: user_id, token: token).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func updateBankDetails(ub_bank_name : String,ub_account_holder_name : String,ub_account_number : Int,ub_ifsc_swift_code : String,ub_bank_address : String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.UpdateBankDetails(ub_bank_name : ub_bank_name,ub_account_holder_name : ub_account_holder_name,ub_account_number : ub_account_number,ub_ifsc_swift_code : ub_ifsc_swift_code,ub_bank_address : ub_bank_address).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func removeProfileImg(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.RemoveProfileImage.request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getUserProfileInfo(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetUserProfile.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }

    class func userLogout(fcmToken : String,userType: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.Logout(fcmToken : fcmToken, userType: userType).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }

    class func updateUserProfile(user_country_id : Int,user_state_id : Int,user_name : String,user_phone : String,user_city : String,user_comapny : String,user_profile_info : String,user_products_services : String,user_dob : String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.UpdateUserProfile(user_country_id : user_country_id,user_state_id : user_state_id,user_name : user_name,user_phone : user_phone,user_city : user_city,user_comapny : user_comapny,user_profile_info : user_profile_info,user_products_services : user_products_services,user_dob : user_dob).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func updateEmail(new_email : String,conf_new_email : String,current_password : String, successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.UpdateEmail(new_email : new_email,conf_new_email : conf_new_email,current_password : current_password).request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func shareEarnUrl(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.ShareEarn.request(success: { (response) in
            
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func offersCoupons(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.OffersCoupons.request(success: { (response) in
           successCallback(response)
        }, failure: failureCallback)
    }
    
    class func rewardsPoints(page: Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.RewardsPoint(page: page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func contactUs(name : String,email : String,phone : String,message : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.ContactUs(name : name,email : email,phone : phone,message : message).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func userTranscations(page : Int,debit_credit_type : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.UserTranscations(page : page,debit_credit_type : debit_credit_type).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func setupWalletRecharge(amount: Float,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.SetupWalletRecharge(amount: amount).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func withdrawalRequest(withdrawal_amount : Float,ub_bank_name : String,ub_account_holder_name : String,ub_account_number : String,ub_ifsc_swift_code : String,ub_bank_address : String,withdrawal_comments : String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.WithdrawalRequest(withdrawal_amount : withdrawal_amount,ub_bank_name : ub_bank_name,ub_account_holder_name : ub_account_holder_name,ub_account_number : ub_account_number,ub_ifsc_swift_code : ub_ifsc_swift_code,ub_bank_address : ub_bank_address,withdrawal_comments : withdrawal_comments).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func downloadFile(page : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.DownloadFile(page : page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func downloadLink(page : Int,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.DownloadLink(page : page).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func updateFirebaseToken(deviceToken : String,deviceOs : Int,userType: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.UpdateFirebaseToken(deviceToken : deviceToken, deviceOs: deviceOs, userType: userType).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func agreementUrl(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.AgreementUrl.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getCurrency(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetCurrency.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getTempToken(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetTempToken.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getDownloadLink(linkId: String, orderId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetDownloadLink(linkId: linkId, orderId: orderId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getAllLanguage(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetAllLanguages.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getLanguageFile(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetLanguageFile.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func verifyEmail(new_email: String, conf_new_email: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.VerifyEmail(new_email: new_email, conf_new_email: conf_new_email)  .request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func socialPulginEnable(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
           UserServices.SocialPulginEnable.request(success: { (response) in
               successCallback(response)
           }, failure: failureCallback)
       }
    
    class func verifyOTP(flge: String, user_id: Int, upv_otp: Int,isUpdateNumber: Bool,recoverPwd: Int/*,token: String*/,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.VerifyOTP(flge: flge, user_id: user_id, upv_otp: upv_otp, isUpdateNumber: isUpdateNumber, recoverPwd: recoverPwd).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func resendOTP(userId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.ResendOTP(userId: userId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func resendLink(userEmail: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
           UserServices.ResendLink(userEmail: userEmail).request(success: { (response) in
               successCallback(response)
           }, failure: failureCallback)
       }
    
    class func getOTP(flag: String,user_phone: String, user_dial_code: String, user_country_iso: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetOTP(flag: flag,user_phone: user_phone, user_dial_code: user_dial_code, user_country_iso: user_country_iso).request(success: { (response) in
            successCallback(response)
            }, failure: failureCallback)
        }
    
    class func resendOTPUpdateNumber(user_phone: String, user_dial_code: String, user_country_iso: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.ResendOTPUpdateNumber(user_phone: user_phone, user_dial_code: user_dial_code, user_country_iso: user_country_iso).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    
    //MARK:- Stripe Payments
    
    class func getStripeCardList(successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetStripeCardList.request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func removeStripeCard(cardId: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.RemoveStripeCard(cardId: cardId).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func setDefaultCard(source: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.SetDefaultCard(source: source).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func stripeConnectChargeInfo(orderID: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.StripeConnectChargeInfo(orderID: orderID).request(success: { (response) in
                successCallback(response)
            }, failure: failureCallback)
        }
    
    class func stripeConnectChargePayment(orderID: String, card_id: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.StripeConnectChargePayment(orderID: orderID, card_id: card_id).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func distributepaymentAPI(orderID: String, paymentIntentID: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.DistributepaymentAPI(orderID: orderID, paymentIntentID: paymentIntentID).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    class func getStateList(countryID: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
        UserServices.GetStateList(countryID: countryID).request(success: { (response) in
            successCallback(response)
        }, failure: failureCallback)
    }
    
    
    class func paymentSucessAPI(orderID: String,successCallback: @escaping JSONDictionaryResponseCallback, failureCallback: @escaping APIServiceFailureCallback) {
           UserServices.paymentSucessAPI(orderID: orderID).request(success: { (response) in
               successCallback(response)
           }, failure: failureCallback)
       }
    
    
    
    
    
    
    

}
  

//link





