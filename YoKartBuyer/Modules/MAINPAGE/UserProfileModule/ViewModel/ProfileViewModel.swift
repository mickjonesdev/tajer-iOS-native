
import Foundation

enum ProfileOptions : Int {
    case orders
    case downloads
    case cancelationRequest
    case returnRequest
    case tajerCredit
    case wishList
    case myOffer
    case rewardsPoint
    case share_and_earn
    case messages
    case wallet
    case giftCard
    case exchange
//    case wishlist
//    case saveSearches
//    case myaccount
    
//    case editProfile
    case changeEmail
    case bankaccount
    case requestMyData
    case deleteMyAccount
//    case cookiesPrefrences
    case manageAddress
//    case updateCredential
    case country
    case language
    case contactUs
    case faq
    case privacy_policy
    case term_condition
    case make_suggestion
    
//    case order_requests
//    case wallet
//    case addresses
//    case payment_methods
//    case rewards_and_offers
//    case share_and_earn
//    case contact_us
////    case faq
    case logout
    case signup
    case changePhoneNumber
    case ChangePassword

    
    var title : String {
        
        switch self {
        case .orders:
            return "app_orders".localized
        case .downloads:
            return "app_downloads".localized
        case .tajerCredit:
            return "app_tajer_Credits".localized
        case .wishList:
            return "app_wishlist".localized
//        case .order_requests:
//            return "app_order_requests".localized
//        case .wallet:
//            return "app_wallet".localized
//        case .addresses:
//            return "app_addresses".localized
//        case .payment_methods:
//            return "app_card_list".localized
        case .messages:
            return "app_btn_messages".localized
//        case . rewards_and_offers:
//            return "app_rewards_offer".localized
//       /  return "app_share_earn".localized
//        case .contact_us:
//            return "app_contact_us".localized
        case .faq:
            return "app_faq".localized
        case .privacy_policy:
            return "app_privacy_policy".localized
        case .logout:
            return "app_logout_from_device".localized
        case .signup:
            return "app_login".localized
        case .cancelationRequest:
            return "app_cancellation_requests".localized
        case .returnRequest:
            return "app_return_requests".localized
        case .myOffer:
            return "app_my_offers".localized
        case .rewardsPoint:
            return "app_my_rewards".localized
        case .share_and_earn:
            return "app_share_earn".localized
        case .wallet:
            return "app_wallet".localized
//        case .wishlist:
//            return "Wishlist".localized
//        case .saveSearches:
//            return "Save Searches".localized
//        case .myaccount:
//            return "My Account".localized
        case .bankaccount:
            return "app_bank_info".localized
//        case .cookiesPrefrences:
//            return "Cookies Prefrences".localized
        case .manageAddress:
            return "app_shipping_address".localized
//        case .updateCredential:
//            return "Update Credential".localized
        case .country:
            return "app_currency".localized
        case .language:
            return "app_language".localized
        case .contactUs:
            return "app_contact_us".localized
//        case .editProfile:
//            return "Edit Profile".localized
        case .changeEmail:
            return    UserDeafultData.userEmail == nil || UserDeafultData.userEmail == "" ? "app_update_email".localized : "app_change_email".localized
        case .deleteMyAccount:
            return "app_account_delete".localized
        case .requestMyData:
            return "app_request_my_data".localized
        case .changePhoneNumber:
            return "app_change_phone".localized
        case .ChangePassword:
            return "app_change_password".localized
        case .giftCard:
            return "app_gift_card".localized
        case .term_condition:
            return "app_term_condition".localized
        case .make_suggestion:
            return "app_make_suggestion".localized
        case .exchange:
            return "app_exchange_requests".localized
            //return "app_make_suggestion".localized
        }
    }
    
    var subTitle: String? {
        switch self {
            
        case .orders:
            return "app_manage_track".localized
        case .downloads:
            return ""
        case .cancelationRequest:
            return ""
        case .returnRequest:
            return ""
        case .tajerCredit:
            return "-"
        case .wishList:
            return ""
        case .myOffer:
            return ""
        case .rewardsPoint:
            return ""
        case .share_and_earn:
            return ""
        case .messages:
            return ""
        case .wallet:
            return ""
        case .giftCard:
            return ""
        case .exchange:
            return ""
        case .changeEmail:
            return ""
        case .bankaccount:
            return ""
        case .requestMyData:
            return ""
        case .deleteMyAccount:
            return ""
        case .manageAddress:
            return ""
        case .country:
            return ""
        case .language:
            return ""
        case .contactUs:
            return ""
        case .faq:
            return ""
        case .privacy_policy:
            return ""
        case .term_condition:
            return ""
        case .make_suggestion:
            return ""
        case .logout:
            return ""
        case .signup:
            return ""
        case .changePhoneNumber:
            return ""
        case .ChangePassword:
            return ""
        }
    }
    
    var imageName : String {
        
        switch self {
        case .orders:
            return "orders_img"
        case .downloads:
            return "download_img"
        case .tajerCredit:
            return "TajerCredit"
        case .wishList:
            return "icon_heart_wishlist"
        case .messages:
            return "message_img"

        case .faq:
            return "faq_Img"
        case .privacy_policy:
            return "privacyPolicy_Img"
        case .logout:
            return ""
        case .signup:
            return ""
        case .cancelationRequest:
            return "cancelReq_img"
        case .returnRequest:
            return "Return_Request"
        case .myOffer:
            return "offer_img"
        case .rewardsPoint:
            return "Rewards_img"
        case .share_and_earn:
            return "ShareEran_Img"
        case .wallet:
            return "credit_Image"
//        case .wishlist:
//            return "wishlist_img"
//        case .saveSearches:
//            return "saveserach_Img"
//        case .myaccount:
//            return "account_Img"
        case .bankaccount:
            return "bankAccount_Img"
//        case .cookiesPrefrences:
//            return "cookies_Img"
        case .manageAddress:
            return "manageAdress_Img"
//        case .updateCredential:
//            return "updateCredential_Img"
        case .country:
            return "country_Img"
        case .language:
            return "language_Img"
        case .contactUs:
            return "contactus_Img"
//        case .editProfile:
//            return "edit_profile"
        case .changeEmail:
            return "change_email"
        case .requestMyData:
            return "requestmy_Data"
        case .deleteMyAccount:
            return "deletemyAccount"
        case .changePhoneNumber:
            return "change_PhoneNumber"
        case .ChangePassword:
            return "edit_pswrd"
        case .giftCard:
            return "giftcards"
        case .term_condition:
            return "privacyPolicy_Img"
        case .make_suggestion:
            return "privacyPolicy_Img"
        case .exchange:
            return "exchange"

        }
    }
}


enum ReachOptions : Int {
   
    case contactUs
    case faq
    case privacy_policy
    case term_condition
    case app_warranty_exchange
    case all_Tajer_User_Agreement

    var title : String {
        
        switch self {
        
//        case .contact_us:
//            return "app_contact_us".localized
        case .faq:
            return "app_faq".localized
        case .privacy_policy:
            return "app_privacy_policy".localized

        case .contactUs:
            return "app_contact_us".localized
        case .term_condition:
            return "app_term_condition".localized
        case .app_warranty_exchange:
            return "app_warranty_exchange".localized
            
        case .all_Tajer_User_Agreement:
            return "app_all_tajer_user_agreement".localized
     
        }
        
    }
  
    
    var imageName : String {
        
        switch self {
        case .faq:
            return "faq_Img"
        case .privacy_policy:
            return "privacyPolicy_Img"
        case .contactUs:
            return "contactus_Img"
        case .term_condition:
            return "privacyPolicy_Img"
        case .app_warranty_exchange:
            return "Return_Request"
        case .all_Tajer_User_Agreement:
            return "privacyPolicy_Img"
       
        }
    }
}
enum MemberExclive : Int {
   
    case myOffer
    case rewardsPoint
    case share_and_earn
    case giftCard
    case wallet
    case make_suggestion
    
    var title : String {
        
        switch self {
        case .myOffer:
            return "app_my_offers".localized
        case .rewardsPoint:
            return "app_my_rewards".localized
        case .share_and_earn:
            return "app_share_earn".localized
        case .wallet:
            return "app_wallet".localized
        case .giftCard:
            return "app_gift_card".localized
        case .make_suggestion:
            return "app_make_suggestion".localized
        }
        
    }
  
    
    var imageName : String {
        
        switch self {
        case .myOffer:
            return "offer_img"
        case .rewardsPoint:
            return "Rewards_img"
        case .share_and_earn:
            return "ShareEran_Img"
        case .wallet:
            return "credit_Image"
        case .giftCard:
            return "giftcards"
       
        case .make_suggestion:
            return "make_suggestion"
        }
    }
}

enum settingOption : Int {

    case country
    case language
    case changeEmail
    case changePhoneNumber
    case ChangePassword
    case bankaccount
    case requestMyData
    case deleteMyAccount



    
    var title : String {
        
        switch self {
        case .deleteMyAccount:
            return "app_account_delete".localized
        case .requestMyData:
            return "app_request_my_data".localized
        case .changePhoneNumber:
            return "app_change_phone".localized
        case .ChangePassword:
            return "app_change_password".localized
        case .bankaccount:
                return "app_bank_info".localized
        case .changeEmail:
            return "app_change_email".localized
        case .country:
            return "app_currency".localized
        case .language:
            return "app_language".localized
        }
        
    }
  
    
    var imageName : String {
        
        switch self {
        case .changeEmail:
            return "change_email"
        case .requestMyData:
            return "requestmy_Data"
        case .deleteMyAccount:
            return "deletemyAccount"
        case .changePhoneNumber:
            return "change_PhoneNumber"
        case .ChangePassword:
            return "edit_pswrd"
        case .country:
            return "country_Img"
        case .language:
            return "language_Img"
        case .bankaccount:
            return "bankAccount_Img"
       
        }
    }
}

class ProfileOptionsType {
    
    var optionType : ProfileOptions
    init(_ type : ProfileOptions) {
        self.optionType = type
    }
}

class ReachOptionsType {
    
    var optionType : ReachOptions
    init(_ type : ReachOptions) {
        self.optionType = type
    }
}

class ProfileViewModel  {
    
    //MARK:- VARIABLE'S
    var profileSectionVM: [ProfileOptions] = []
    var orderStatusSectionVM: [ProfileOptions] = []
  //  lazy var profileSectionVM: [ProfileOptions] = []
    
    lazy var reachSectionVM: [ReachOptions] = []
    lazy var memberExclusiveSectionVM: [MemberExclive] = []
    lazy var settingsSectionVM: [settingOption] = []
    func createAccountSectionsVM() {
        profileSectionVM = []
        orderStatusSectionVM = []
        if UserDeafultData.loginToken != nil  {
            let accountSection: [ProfileOptions] = [
                .manageAddress, .exchange, .cancelationRequest,.downloads,.messages
                   ]
            
            var settingsSection = [settingOption]()
            
            let orderStatusSection: [ProfileOptions] = [
                .orders, .returnRequest,.tajerCredit, .wishList
            ]
                   
                   let memberExclusiveSection = [MemberExclive
                       .myOffer, .rewardsPoint, .share_and_earn, .giftCard ,.make_suggestion
                   ]
            
            if UserDeafultData.CONF_ENABLE_WITHDRAWALS == "1" {
                settingsSection = [settingOption
                           .country, .language, .changeEmail, .changePhoneNumber, .ChangePassword, .bankaccount, .requestMyData, .deleteMyAccount]
            }
            else {
                settingsSection = [settingOption
                           .country, .language, .changeEmail, .changePhoneNumber, .ChangePassword, .requestMyData, .deleteMyAccount]
            }
        
                   
                   // Assign nested array (3 sections)
            profileSectionVM = accountSection
            orderStatusSectionVM = orderStatusSection
            memberExclusiveSectionVM =  memberExclusiveSection
            settingsSectionVM = settingsSection
        
            let sectionSecond = [ReachOptions.contactUs, .faq, .privacy_policy,.term_condition,.app_warranty_exchange,.all_Tajer_User_Agreement]
            reachSectionVM = sectionSecond
        } else {
            let accountSection = [ProfileOptions.country, .language]
            profileSectionVM = accountSection
            orderStatusSectionVM = []
            let memberExclusiveSection = [MemberExclive.make_suggestion]
            memberExclusiveSectionVM = memberExclusiveSection
            let sectionSecond = [ReachOptions.contactUs, .faq, .privacy_policy,.term_condition,.app_warranty_exchange,.all_Tajer_User_Agreement]
            reachSectionVM = sectionSecond
        }
    }
    
    
    
    private weak var delegateVC : ProfileViewController?
    var editProfileModel = EditProfileModel()
    
    //MARK:- INIT
    init(delegate : ProfileViewController) {
        self.delegateVC = delegate
    }
    
}
