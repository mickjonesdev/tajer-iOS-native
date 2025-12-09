//
//  UserDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 6/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//


import Foundation


// Main Data Model
struct MainModel : Codable {
    var currencySymbol : String?
    var totalFavouriteItems : String?
    var totalUnreadMessageCount : String?
    var totalUnreadNotificationCount : String?
    var cartItemsCount : String?
    var privacyPolicyLink : String?
    var suggestionLink: String?
    var userAggrementLink: String?
    var termsAndConditionsLink: String?
    var warrantyExchangeLink: String?
    var faqLink           : String?
    var referralModuleIsEnabled : String?
    var hasDigitalProducts : String?
    var splitPaymentMethods: [PaymentMethods]?
}

//MARK:-  Login Data
struct UserData {
    var currencySymbol : String!
    var totalFavouriteItems : String!
    var totalUnreadMessageCount : String
    var cartItemsCount : String!
    var token : String!
    var user_name : String!
    var user_phone : String!
    var credential_email : String!
    var user_id : String!
    var user_image : String!
}

struct SocialEnableModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let status : EnableStatus?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case status = "status"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        status = try values.decodeIfPresent(EnableStatus.self, forKey: .status)
    }

}

struct EnableStatus : Codable {
    let facebookLogin : String?
    let googleLogin : String?
    let instagramLogin : String?
    let appleLogin : String?

    enum CodingKeys: String, CodingKey {

        case facebookLogin = "FacebookLogin"
        case googleLogin = "GoogleLogin"
        case instagramLogin = "InstagramLogin"
        case appleLogin = "AppleLogin"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        facebookLogin = try values.decodeIfPresent(String.self, forKey: .facebookLogin)
        googleLogin = try values.decodeIfPresent(String.self, forKey: .googleLogin)
        instagramLogin = try values.decodeIfPresent(String.self, forKey: .instagramLogin)
        appleLogin = try values.decodeIfPresent(String.self, forKey: .appleLogin)
    }

}



// MARK:- Location Data Model

struct Countries: Codable {
    var data : MainModel?
    var countries : [LocationData]
}

struct LocationData : Codable{
    var id : String!
    var name : String!
}



// MARK:- Address Data Model

struct AddressDataModel {
    var constantData : MainModel
    var addressData : [AddressList]
}

struct AddressList: Codable {
    var ua_id: String?
    var ua_user_id: String?
    var ua_identifier: String?
    var ua_name: String?
    var ua_address1: String?
    var ua_address2: String?
    var ua_city: String?
    var ua_state_id: String?
    var ua_country_id: String?
    var ua_phone: String?
    var ua_zip : String?
    var ua_is_default: String?
    var ua_deleted : String?
    var state_code :String?
    var country_code :String?
    var country_name : String?
    var state_name : String?
    var isShippingAddress : String?
    var addr_phone_dcode: String?
    
}

// MARK:- UserProfile Data Model
struct UserProfileData {
    var constantData : MainModel?
    var personalInfo : UserPersonalDataModel?
    var bankInfo : BankInfoModel?
    var splitPaymentMethod: [PaymentMethods] = []
    
}

//MARK:- Personal Info Data Model

struct UserPersonalDataModel : Codable{
    var user_id : String?
    var user_name : String?
    var user_phone : String?
    var credential_email : String?
    var userImage : String?
    var credential_username : String?
    var user_country_id : String?
    var user_state_id : String?
    var user_city : String?
    var user_dob : String?
    var country_name : String?
    var state_name : String?
    var user_phone_dcode : String?
    var user_wishlist_count : String?
    var user_order_return_request_count : String?
    var user_ballance : String?

}

//MARK:- BankInfo Data Model

struct BankInfoModel : Codable{
    var ub_user_id : String?
    var ub_bank_name : String?
    var ub_account_holder_name : String?
    var ub_account_number : String?
    var ub_ifsc_swift_code : String?
    var ub_bank_address : String?
}


extension UserVM{
  
    //MARK:-  Parse Login Data
     func userDataResponse(responseDict : ResponseJSON){
            let userData = responseDict["data"]
//            let currencySymbol = userData[APIKeys.kcurrencySymbol].string ?? ""
//            let totalFavouriteItems = userData[APIKeys.ktotalFavouriteItems].string ?? ""
//            let totalUnreadMessageCount = userData[APIKeys.ktotalUnreadMessageCount].string ?? ""
//            let totalUnreadNotificationCount = userData[APIKeys.ktotalUnreadMessageCount].string ?? ""
//            let cartItemsCount = userData[APIKeys.kcartItemsCount].string ?? ""
            let token = userData[APIKeys.ktoken].string ?? ""
            let user_name = userData[APIKeys.kuser_name].string ?? ""
            let user_id = userData[APIKeys.kuser_id].string ?? ""
            let user_image = userData[APIKeys.kuser_image].string ?? ""
            let user_email = userData[APIKeys.kcredential_email].string ?? ""
            let user_phone = userData[APIKeys.kuser_phone].string ?? ""
            let user_dial_code = userData[APIKeys.kuser_phone_dcode].string ?? ""
            
            UserDeafultData.loginToken = token
            UserDeafultData.UserID = user_id
            UserDeafultData.userEmail = user_email
            UserDeafultData.userImage = user_image
            UserDeafultData.userPhone = user_phone
            UserDeafultData.dialCode = user_dial_code
            UserDeafultData.Username = user_name
    }
    
    func parseRegisterResponse(responseDict : ResponseJSON) {
        let userData = responseDict["data"]
        let user_id = userData["userId"].string ?? ""
        UserDeafultData.UserID = user_id
    }
    
    func socialEnableResponse(responseDict : ResponseJSON){
               let userData = responseDict["data"]
              if let addressesArrayData = try? userData["status"].rawData() {
               do {
                   let socialEnableModel = try JSONDecoder().decode(EnableStatus.self, from: addressesArrayData)
                UserDeafultData.socialEnablePulgins = socialEnableModel
               } catch let error {
                   print("Error: Parsing Addresses error ", error)
               }
           }
        }
    
    
    //MARK:- USer Address List Parsing
   
    func addressListDataResponse(responseDict : ResponseJSON){
        let userData = responseDict["data"]
        let currencySymbol = userData[APIKeys.kcurrencySymbol].string ?? ""
        let totalFavouriteItems = userData[APIKeys.ktotalFavouriteItems].string ?? ""
        let totalUnreadMessageCount = userData[APIKeys.ktotalUnreadMessageCount].string ?? ""
        let totalUnreadNotificationCount = userData[APIKeys.ktotalUnreadMessageCount].string ?? ""
        let cartItemsCount = userData[APIKeys.kcartItemsCount].string ?? ""
        var Adresess = [AddressList]()
        if let addressesArrayData = try? userData["addresses"].rawData() {
            do {
                Adresess = try JSONDecoder().decode([AddressList].self, from: addressesArrayData)
            } catch let error {
                print("Error: Parsing Addresses error ", error)
                Adresess = []
            }
        }
        AddressDataArr.append(AddressDataModel.init(constantData: MainModel.init(currencySymbol: currencySymbol, totalFavouriteItems: totalFavouriteItems, totalUnreadMessageCount: totalUnreadMessageCount, totalUnreadNotificationCount: totalUnreadNotificationCount, cartItemsCount: cartItemsCount,privacyPolicyLink : "",faqLink : ""), addressData: Adresess))
        
        
        
    }

    
    
    //MARK:- User Profile Parsing
    func userProfileDataResponse(responseDict : ResponseJSON){
        let userData = responseDict["data"]
        var personalInfoData = UserPersonalDataModel()
        var bankInfoData = BankInfoModel()
        var splitPayments: [PaymentMethods] = []
        var constantData = MainModel()
        let currencySymbol = userData[APIKeys.kcurrencySymbol].string ?? ""
        let totalFavouriteItems = userData[APIKeys.ktotalFavouriteItems].string ?? ""
        let totalUnreadMessageCount = userData[APIKeys.ktotalUnreadMessageCount].string ?? ""
        let totalUnreadNotificationCount = userData["totalUnreadNotificationCount"].string ?? ""
        let cartItemsCount = userData[APIKeys.kcartItemsCount].string ?? ""
        let privacyPolicyLink = userData["privacyPolicyLink"].string ?? ""
        let suggestionLink = userData["suggestionLink"].string ?? ""
        let warrantyExchangeLink = userData["warrantyExchangeLink"].string ?? ""
        let termsAndConditionsLink = userData["termsAndConditionsLink"].string ?? ""
        let userAggrementLink = userData["userAggrementLink"].string ?? ""
        let faqLink = userData["faqLink"].string ?? ""
        let referralModuleIsEnabled = userData["referralModuleIsEnabled"].string ?? ""
        let hasDigitalProducts = userData["hasDigitalProducts"].string ?? ""
        constantData = MainModel.init(currencySymbol: currencySymbol, totalFavouriteItems: totalFavouriteItems, totalUnreadMessageCount: totalUnreadMessageCount, totalUnreadNotificationCount: totalUnreadNotificationCount, cartItemsCount: cartItemsCount, privacyPolicyLink: privacyPolicyLink, suggestionLink: suggestionLink, userAggrementLink:userAggrementLink, termsAndConditionsLink: termsAndConditionsLink, warrantyExchangeLink:warrantyExchangeLink, faqLink: faqLink, referralModuleIsEnabled: referralModuleIsEnabled, hasDigitalProducts: hasDigitalProducts)
//        constantData = MainModel.init(currencySymbol: currencySymbol, totalFavouriteItems: totalFavouriteItems, totalUnreadMessageCount: totalUnreadMessageCount, totalUnreadNotificationCount: totalUnreadNotificationCount, cartItemsCount: cartItemsCount, privacyPolicyLink: privacyPolicyLink,privacyPolicyLink: privacyPolicyLink,privacyPolicyLink: privacyPolicyLink, faqLink: faqLink, referralModuleIsEnabled: referralModuleIsEnabled, hasDigitalProducts: hasDigitalProducts)
        
      // constantData = MainModel.init(currencySymbol: currencySymbol, totalFavouriteItems: totalFavouriteItems, totalUnreadMessageCount: totalUnreadMessageCount, totalUnreadNotificationCount: totalUnreadNotificationCount, cartItemsCount: cartItemsCount, privacyPolicyLink: privacyPolicyLink, faqLink: faqLink)
      
        
        if let bankinfo = try? userData["bankInfo"].rawData() {
            do {
                bankInfoData = try JSONDecoder().decode(BankInfoModel.self, from: bankinfo)
            } catch let error {
                print("Error: Parsing Addresses error ", error)
            }
        }
        
        if let splitPaymentGateways = try? userData["splitPaymentMethods"].rawData() {
            do {
                splitPayments = try JSONDecoder().decode([PaymentMethods].self, from: splitPaymentGateways)
            } catch let error {
                print("Error: Parsing Addresses error ", error)
            }
        }
        
        
        //
        
        if let personalinfo = try? userData["personalInfo"].rawData() {
            do {
                personalInfoData = try JSONDecoder().decode(UserPersonalDataModel.self, from: personalinfo)
            } catch let error {
                print("Error: Parsing Addresses error ", error)
                
            }
        }  //SetupData  in Userdeafult
        UserDeafultData.userEmail = personalInfoData.credential_email
        UserDeafultData.userImage = personalInfoData.userImage
        UserDeafultData.Username = personalInfoData.user_name
        UserDeafultData.userPhone = personalInfoData.user_phone
        UserDeafultData.dialCode = personalInfoData.user_phone_dcode
        userInfoData = UserProfileData.init(constantData: constantData, personalInfo: personalInfoData, bankInfo: bankInfoData, splitPaymentMethod: splitPayments)
    }    
}

