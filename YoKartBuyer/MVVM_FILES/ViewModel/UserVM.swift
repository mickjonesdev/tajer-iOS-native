//
//  UserVM.swift
//  YoKartBuyer
//
//  Created by Mac on 6/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import UIKit
//import RecaptchaEnterprise

class UserVM {
    
    var CountryDataArr = [LocationData]()
    var AddressDataArr = [AddressDataModel]()
    var userInfoData = UserProfileData()
    var homepageData : HomeDataModel?
    var ShareUrl = ""
    var couponsList : CouponsModel?
    var rewardsPointList : RewardsDataModel?
    var transactionList : WalletTransactionsModel?
    var downloadfileList : DownloadDataModel?
    var downloadlinkList : DownloadDataModel?
    var walletRechargeId : String?
    var walletRechargeResponse : PaymentSummeryModel?
    var aggrementUrl : AggrementPolicyDataModel?
    var getCurrencyList : CurrencyDataModel?
    var getLanguageLabelsList : [YKLanguageModel]?
    
    var isAccountVerfied = Int()
    var verficationUserId = String()
    var tempTokenForResetPswrd = String()

    //    var recaptchaClient: RecaptchaClient?

    //var userInfoData : UserInfoClass?
    
    //MARK: User Methods
    
    func login(model: LoginModel,response: @escaping ResponseCallBack) {
        APIManager.login(model: model, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1", let responseDict = responseDict {
                self.userDataResponse(responseDict:responseDict)
                response(true, message, nil)
              } else {
                if let userID = responseDict?["userId"].string {
                    self.verficationUserId = userID
                }
                self.isAccountVerfied = responseDict?["notVerified"].int ?? 0
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
  
    
    func userRegister(user_name : String,user_username : String,user_email : String,user_password: String,password1: String, agree: Int, user_newsletter_signup: Int,signUpWithPhone: Int, user_phone: String,user_dial_code: String,user_country_iso: String,response: @escaping ResponseCallBack) {
        APIManager.userRegister(user_name : user_name,user_username : user_username,user_email : user_email,user_password: user_password, password1: password1, agree: agree, user_newsletter_signup: user_newsletter_signup,signUpWithPhone: signUpWithPhone, user_phone: user_phone, user_dial_code: user_dial_code, user_country_iso: user_country_iso, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1", let responseDict = responseDict {
                self.parseRegisterResponse(responseDict:responseDict)
                //let registerResponse = responseDict?["data"] as? ResponseJSON
                //UserDeafultData.UserID = registerResponse?["userId"].string
                response(true, message, nil)
            } else {
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func verifyOTP(flge: String, user_id: Int, upv_otp: Int,isUpdateNumber: Bool,recoverPwd: Int,response: @escaping ResponseCallBack) {
//        getRecaptchaToken { [self] token in
//            guard let recaptchaToken = token else { return }
            APIManager.verifyOTP(flge: flge, user_id: user_id, upv_otp: upv_otp, isUpdateNumber: isUpdateNumber, recoverPwd: recoverPwd/*,token: recaptchaToken*/, successCallback: { (responseDict) in
                let success = responseDict?[APIKeys.kStatus].string
                let message = responseDict?[APIKeys.kMsg].string
                if success == "1", let responseDict = responseDict {
                     if recoverPwd == 1 {
                        let responsedata = responseDict["data"]
                        self.tempTokenForResetPswrd = responsedata["token"].string ?? ""
                     }
                    if isUpdateNumber == false {
                        self.userDataResponse(responseDict:responseDict)
                    }
                    response(true, message, nil)
                } else {
                    response(false, message, nil)
                }
            }) { (errorReason, error) in
                response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
            }
//        }
        
        
    }
    
//    func getRecaptchaToken(completion: @escaping (String?) -> ()) {
//        Task {
//            do {
//                self.recaptchaClient = try await Recaptcha.fetchClient(withSiteKey: "6LdTt0srAAAAAItpIKX54itniWEHx8zuabkSJCdk")
//                guard let recaptchaClient = recaptchaClient else {
//                    print("RecaptchaClient creation failed.")
//                    return
//                }
//                Task {
//                    do {
//                        let token = try await recaptchaClient.execute(withAction: RecaptchaAction.login)
//                        print(token)
//                        completion(token)
//                    } catch let error as RecaptchaError {
//                        print(error.errorMessage)
//                        completion(nil)
//                    }
//                }
//            } catch let error as RecaptchaError {
//                print("RecaptchaClient creation error: \(String(describing: error.errorMessage)).")
//            }
//        }
//    }

    func resendOTP(userId: String,response: @escaping ResponseCallBack) {
        APIManager.resendOTP(userId: userId, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1" {
                response(true, message, nil)
            } else {
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func resendLink(userEmail: String,response: @escaping ResponseCallBack) {
        APIManager.resendLink(userEmail: userEmail, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1" {
                response(true, message, nil)
            } else {
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    //
    
    func forgotPswrd(user_email_username : String,withPhone: Int, user_phone: String, user_dial_code: String, user_country_iso: String,response: @escaping ResponseCallBack) {

        //        getRecaptchaToken {  token in
//            guard let recaptchaToken = token else { return }
            APIManager.forgotPswrd(user_email_username : user_email_username, withPhone: withPhone, user_phone: user_phone, user_dial_code: user_dial_code, user_country_iso: user_country_iso/*,captchaToken: recaptchaToken*/, successCallback: { (responseDict) in
                let success = responseDict?[APIKeys.kStatus].string
                let message = responseDict?[APIKeys.kMsg].string
                if success == "1"{
                    if withPhone == 1 {
                       let responsedata = responseDict?["data"]
                       UserDeafultData.UserID = responsedata?["user_id"].string
                     }
                    response(true, message, nil)
                }else{
                    response(false, message, nil)
                }
            }) { (errorReason, error) in
                response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
            }
//        }
    }
    
   
    func googleLogin(accessToken : String,type : Int,referralToken: String,response: @escaping ResponseCallBack) {
        APIManager.googleLogin(accessToken : accessToken,type : type, referralToken: referralToken, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1", let responseDict = responseDict {
                self.userDataResponse(responseDict:responseDict)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    func facebookLogin(accessToken : String,type : Int, referralToken: String,response: @escaping ResponseCallBack) {
        APIManager.facebookLogin(accessToken : accessToken,type : type, referralToken: referralToken, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1", let responseDict = responseDict {
                self.userDataResponse(responseDict:responseDict)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func instagramLogin(accessToken: String, type : Int,referralToken: String,response: @escaping ResponseCallBack) {
        APIManager.instagramLogin(accessToken: accessToken, type: type, referralToken: referralToken, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1", let responseDict = responseDict {
                self.userDataResponse(responseDict:responseDict)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    
    func appleSigIn(id_token: String, type: Int,referralToken: String,response: @escaping ResponseCallBack) {
        APIManager.appleSigIn(id_token: id_token, type: type, referralToken: referralToken,successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1", let responseDict = responseDict {
                self.userDataResponse(responseDict:responseDict)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    
    func getUserInfo(currency : Int,response: @escaping ResponseCallBack) {
        APIManager.getUserInfo(currency : currency, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1" {
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func homeDataApi(response: @escaping ResponseCallBack) {
        APIManager.homeDataApi(successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1" ,let responseDict = responseDict {
                self.parseHomePage(responseDict : responseDict)
                response(true, message, nil)
            }else if (success?.toInt == 0){
                response(false, message, nil)
            } else {
                response(false, "-1", nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
//    func homeDataApi(response: @escaping ResponseCallBack) {
//        APIManager.homeDataApi(successCallback: { (responseDict) in
//            let success = responseDict?[APIKeys.kStatus].string
//            let message = responseDict?[APIKeys.kMsg].string
//            if success == "1" ,let responseDict = responseDict {
//                 self.parseHomePage(responseDict : responseDict)
//                response(true, message, nil)
//            }else{
//                response(false, message, nil)
//            }
//        }) { (errorReason, error) in
//            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
//        }
//    }
   
    

    func addAddress(ua_state_id : Int,ua_identifier : String,ua_name : String,ua_address1 : String,ua_address2 : String,ua_country_id : Int,ua_city : String,ua_zip : String,ua_phone : String,ua_id : String,isDefault:Int,response: @escaping ResponseCallBack) {
        APIManager.addAddress(ua_state_id : ua_state_id,ua_identifier : ua_identifier,ua_name : ua_name,ua_address1 : ua_address1,ua_address2 : ua_address2,ua_country_id : ua_country_id,ua_city : ua_city,ua_zip : ua_zip,ua_phone : ua_phone,ua_id : ua_id, isDefault: isDefault, successCallback: { (responseDict) in
        let success = responseDict?[APIKeys.kStatus].string
        let message = responseDict?[APIKeys.kMsg].string
        if success == "1"{
            
            response(true, message, nil)
        }else{
            response(false, message, nil)
        }
    }) { (errorReason, error) in
        response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
    }
}
   
    func getAddressList(response: @escaping ResponseCallBack) {
        APIManager.getAddressList(successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1", let responseDict = responseDict{
             self.addressListDataResponse(responseDict : responseDict)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func deleteAddress(id : Int,response: @escaping ResponseCallBack) {
        APIManager.deleteAddress(id : id, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func setdefaultAddress(id : Int,response: @escaping ResponseCallBack) {
        APIManager.setdefaultAddress(id : id, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func changePswrd(current_password: String, new_password: String, conf_new_password: String,response: @escaping ResponseCallBack) {
        APIManager.changePswrd(current_password: current_password, new_password: new_password, conf_new_password: conf_new_password, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func resetPassword(new_pwd: String, confirm_pwd: String, user_id: String, token: String,response: @escaping ResponseCallBack) {
        APIManager.resetPassword(new_pwd: new_pwd, confirm_pwd: confirm_pwd, user_id: user_id, token: token, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func updateBankDetails(ub_bank_name : String,ub_account_holder_name : String,ub_account_number : Int,ub_ifsc_swift_code : String,ub_bank_address : String,response: @escaping ResponseCallBack) {
        APIManager.updateBankDetails(ub_bank_name : ub_bank_name,ub_account_holder_name : ub_account_holder_name,ub_account_number : ub_account_number,ub_ifsc_swift_code : ub_ifsc_swift_code,ub_bank_address : ub_bank_address, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }

    func removeProfileImg(response: @escaping ResponseCallBack) {
        APIManager.removeProfileImg(successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
           // let jsonData = responseDict?["data"] as? JSON
            if success == "1"{
                let responsedata = responseDict?["data"]
                let profileImg = responsedata?["userImage"].string
                UserDeafultData.userImage = profileImg
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getUserProfileInfo(response: @escaping ResponseCallBack) {
        UserServices.GetUserProfile.request(success: { (responseJSON) in
            let success = responseJSON[APIKeys.kStatus].string
            let message = responseJSON[APIKeys.kMsg].string
            if success == "1"{
                self.userProfileDataResponse(responseDict : responseJSON)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    func deleteAccontInfo(response: @escaping ResponseCallBack) {
        UserServices.deleteAccount.request(success: { (responseJSON) in
            let success = responseJSON[APIKeys.kStatus].string
            let message = responseJSON[APIKeys.kMsg].string
            if success == "1"{
//                self.userProfileDataResponse(responseDict : responseJSON)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }


    func userLogout(fcmToken : String,userType: String,response: @escaping ResponseCallBack) {
        APIManager.userLogout(fcmToken : fcmToken,userType: userType,successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1"{
               
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func  updateUserProfile(user_country_id : Int,user_state_id : Int,user_name : String,user_phone : String,user_city : String,user_comapny : String,user_profile_info : String,user_products_services : String,user_dob : String,response: @escaping ResponseCallBack) {
        APIManager.updateUserProfile(user_country_id : user_country_id,user_state_id : user_state_id,user_name : user_name,user_phone : user_phone,user_city : user_city,user_comapny : user_comapny,user_profile_info : user_profile_info,user_products_services : user_products_services,user_dob : user_dob, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
   
    func updateEmail(new_email : String,conf_new_email : String,current_password : String,response: @escaping ResponseCallBack) {
        APIManager.updateEmail(new_email : new_email,conf_new_email : conf_new_email,current_password : current_password, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1"{
                
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func shareEarnUrl(response: @escaping ResponseCallBack) {
        APIManager.shareEarnUrl(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                let data = responseData["data"]
                self.ShareUrl = data["trackingUrl"].string ?? ""
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func offersCoupons(response: @escaping ResponseCallBack) {
        APIManager.offersCoupons(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                 self.couponsOffersData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func rewardsPoints(page: Int,response: @escaping ResponseCallBack) {
        APIManager.rewardsPoints(page: page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.rewardssOffersData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func contactUs(name : String,email : String,phone : String,message : String,response: @escaping ResponseCallBack) {
        APIManager.contactUs(name : name,email : email,phone : phone,message : message,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.rewardssOffersData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func userTranscations(page : Int,debit_credit_type : Int,response: @escaping ResponseCallBack) {
        APIManager.userTranscations(page : page,debit_credit_type : debit_credit_type,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
              self.walletTransactionsData(responseDict : responseData)
                response(true, message, nil)
            }else{
                self.walletTransactionsData(responseDict : responseData)
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func setupWalletRecharge(amount: Float,response: @escaping ResponseCallBack) {
        APIManager.setupWalletRecharge(amount: amount,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.walletChargeResponse(responseDict : responseData)
                //let walletData = responseData["data"].dictionaryValue
               // self.walletRechargeId = walletData["order_id"]?.string ?? ""
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    //
    
    func withdrawalRequest(withdrawal_amount : Float,ub_bank_name : String,ub_account_holder_name : String,ub_account_number : String,ub_ifsc_swift_code : String,ub_bank_address : String,withdrawal_comments : String,response: @escaping ResponseCallBack) {
        APIManager.withdrawalRequest(withdrawal_amount : withdrawal_amount,ub_bank_name : ub_bank_name,ub_account_holder_name : ub_account_holder_name,ub_account_number : ub_account_number,ub_ifsc_swift_code : ub_ifsc_swift_code,ub_bank_address : ub_bank_address,withdrawal_comments : withdrawal_comments,successCallback: { (responseDict) in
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
    
    func downloadFile(page : Int,response: @escaping ResponseCallBack) {
        APIManager.downloadFile(page : page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.downloadFileData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func downloadLink(page : Int,response: @escaping ResponseCallBack) {
        APIManager.downloadLink(page : page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
             self.downloadlinkData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func updateFirebaseToken(deviceToken : String,deviceOs : Int,userType: String,response: @escaping ResponseCallBack) {
        APIManager.updateFirebaseToken(deviceToken : deviceToken, deviceOs: deviceOs,userType: userType,successCallback: { (responseDict) in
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
    
    func agreementUrl(response: @escaping ResponseCallBack) {
        APIManager.agreementUrl(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.aggrementUrls(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getCurrency(response: @escaping ResponseCallBack) {
        APIManager.getCurrency(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.getCurrencyList(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getTempToken(response: @escaping ResponseCallBack) {
        APIManager.getTempToken(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.aggrementUrls(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }

    func getDownloadLink(linkId: String, orderId: String,response: @escaping ResponseCallBack) {
        APIManager.getDownloadLink(linkId: linkId, orderId: orderId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.aggrementUrls(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getAllLanguage(response: @escaping ResponseCallBack) {
        APIManager.getAllLanguage(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.getlanguageList(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getLanguageFile(response: @escaping ResponseCallBack) {
        APIManager.getLanguageFile(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.getlanguageList(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func verifyEmail(new_email: String, conf_new_email: String,response: @escaping ResponseCallBack) {
        APIManager.verifyEmail(new_email: new_email, conf_new_email: conf_new_email,successCallback: { (responseDict) in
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
    
    func socialPulginEnable(response: @escaping ResponseCallBack) {
        APIManager.socialPulginEnable(successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.socialEnableResponse(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func getOTP(flag: String,user_phone: String, user_dial_code: String, user_country_iso: String,response: @escaping ResponseCallBack) {
        APIManager.getOTP(flag: flag,user_phone: user_phone, user_dial_code: user_dial_code, user_country_iso: user_country_iso,successCallback: { (responseDict) in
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
    
    func resendOTPUpdateNumber(user_phone: String, user_dial_code: String, user_country_iso: String,response: @escaping ResponseCallBack) {
        APIManager.resendOTPUpdateNumber(user_phone: user_phone, user_dial_code: user_dial_code, user_country_iso: user_country_iso,successCallback: { (responseDict) in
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
    
    
    
    
  
}//

