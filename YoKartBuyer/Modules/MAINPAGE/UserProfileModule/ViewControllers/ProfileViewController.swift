import Foundation
import UIKit

enum ProfileSectionType: Int, CaseIterable {
    case orderStatus
    case user_detail
    case memberExclusive
    case settings
    case reachOutToUs
    case logout
    case app_version
    case app_versiod
}

enum LogoutSectionType: Int, CaseIterable {
    case user_detail
    case settings
    case app_version
    case memberExclusive
    case logout
    case build_Version
    
}

let appThreamColor = UIColor(red: 23.0 / 255.0, green: 34.0 / 255.0, blue: 77.0 / 255.0, alpha: 1)
let defaultBackgroundColor = UIColor.init(red: 235.0 / 255.0, green: 242.0 / 255.0 , blue: 245.0 / 255.0, alpha: 1)

let CELL_IDENTIFIER = "ProfileOptionsCell"
let HEADER_IDENTIFIER = "CustomHeaderCell"
let LOGOUT_INDETIFIER = "LogoutCell"
let TITLE_IDENTIFIER = "TitleheaderTblCell"
let TOP_HEADER_IDENTIFIER = "TopHeaderCell"
let REACH_OUT_IDENTIFIER = "ReachOutToUsCell"
//
class ProfileViewController : UIViewController {
    
    // MARK:- IBOUTLET's
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet private weak var tableView : UITableView! {
        didSet {
            guard let tableView = tableView else { return }
            if #available(iOS 15.0, *) {
                tableView.sectionHeaderTopPadding = 0
                tableView.sectionFooterHeight = 0
                tableView.estimatedSectionFooterHeight = 0
                tableView.estimatedSectionHeaderHeight = 0

            }
            tableView.delegate = self
            tableView.dataSource = self
            tableView.register(UINib(nibName: CELL_IDENTIFIER, bundle: nil), forCellReuseIdentifier: CELL_IDENTIFIER)
            tableView.register(UINib(nibName: LOGOUT_INDETIFIER, bundle: nil), forCellReuseIdentifier: LOGOUT_INDETIFIER)
            tableView.register(UINib(nibName: HEADER_IDENTIFIER, bundle: nil), forCellReuseIdentifier: HEADER_IDENTIFIER)
            tableView.register(UINib(nibName: TOP_HEADER_IDENTIFIER, bundle: nil), forCellReuseIdentifier: TOP_HEADER_IDENTIFIER)
            tableView.register(UINib(nibName: REACH_OUT_IDENTIFIER, bundle: nil), forCellReuseIdentifier: REACH_OUT_IDENTIFIER)
            tableView.register(UINib(nibName: TITLE_IDENTIFIER, bundle: nil), forCellReuseIdentifier: TITLE_IDENTIFIER)
            tableView.isScrollEnabled = true
            tableView.translatesAutoresizingMaskIntoConstraints = false
        }
    }
    
    @IBOutlet private weak var topContainerView : UIView! {
        didSet {
            guard let view = topContainerView else { return }
        }
    }

    // MARK:- VARIABLES
    var isAppearForTheFirstTime: Bool = true
    lazy var viewModel : ProfileViewModel = {
        return ProfileViewModel(delegate: self)
    }()
    lazy private var userInfoViewModel: UserVM = {
        return UserVM()
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        isAppearForTheFirstTime = false
        _callAPIs()
        notificationObservers()
        viewModel.createAccountSectionsVM()
        notificationObservers()
        self.setupView()
        tableView.separatorColor = .black
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
        
    override func viewDidAppear(_ animated: Bool) {
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = true
        navigationController?.setNavigationBarHidden(true, animated: animated)
        NotificationCenter.default.removeObserver(self)
    }
    
    func setupHeaderView(){
        headerView.viewBackButton.isHidden = true
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_my_Account")
    }
    
    func notificationObservers() {
        NotificationCenter.default.addObserver(self, selector: #selector(self.fetchprofileDetails), name: .profileTabBarSeleted, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.setUserLogoutUI), name: .YKUserLogedOut, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.setUserLogoutIN), name: .YKUserSucessLogin, object: nil)
    }
    
    @objc func fetchprofileDetails(notificationData: NSNotification) {
        _callAPIs()
    }
    
    // MARK:- GENERAL_METHODS
    func setupView() {
        _setNaviagtionSematic()
        _setupNaviagtionView()
    }
        
    private func _setupNaviagtionView() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .appThemeNavigationColor
        appearance.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.headerTextColor]
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.tintColor = .headerTextColor
        navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
    }
    
    private func _setNaviagtionSematic() {
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
            navigationController?.view.semanticContentAttribute = .forceRightToLeft
            UISearchBar.appearance().semanticContentAttribute = .forceRightToLeft
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .right
        } else {
            navigationController?.view.semanticContentAttribute = .forceLeftToRight
            UISearchBar.appearance().semanticContentAttribute = .forceLeftToRight
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .left
        }
        let langaugeCode: LocalLanguage = UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue ? .arabic : .english
        LocalLanguage.language = langaugeCode
    }
    
    
    private func _callAPIs() {
        if UserDeafultData.loginToken != nil {
            userInfoAPI()
        } else {
            getPrivacyPolicyUrlAPI()
        }
    }
    
    
    @objc func setUserLogoutUI() {
        _userLogout()
    }
    
    @objc func setUserLogoutIN() {
        _userLogIn()
        tabBarController?.selectedIndex = 0
    }
    
    
    private func _userLogout() {
        UserDeafultData.UserID = nil
        UserDeafultData.loginToken = nil
        UserDeafultData.isLoginSkipped = nil
        UserDeafultData.isLogInSocial = nil
        viewModel.createAccountSectionsVM()
        self.tableView.reloadData()
    }
    
    private func _userLogIn() {
        viewModel.createAccountSectionsVM()
        self.tableView.reloadData()
    }
    
    private func _setupUserDeafultData() {
        guard let userInfo = userInfoViewModel.userInfoData.personalInfo else { return }
        viewModel.editProfileModel.email = userInfo.credential_email
        viewModel.editProfileModel.profileImgUrl = UserDeafultData.userImage ?? userInfo.userImage
        viewModel.editProfileModel.phone = userInfo.user_phone
        viewModel.editProfileModel.name = userInfo.user_name
        viewModel.editProfileModel.dateOfBirth = userInfo.user_dob
        viewModel.editProfileModel.country = LocationData(id: userInfo.user_country_id, name: userInfo.country_name)
        viewModel.editProfileModel.state = LocationData(id: userInfo.user_state_id, name: userInfo.state_name)
        viewModel.editProfileModel.city = userInfo.user_city
        viewModel.editProfileModel.User_phone_dcode = userInfo.user_phone_dcode
        setupTableViewData()
    }
    private func setupTableViewData() {
        viewModel.createAccountSectionsVM()
        let userInfo = userInfoViewModel.userInfoData.constantData

        // If the referral module is disabled, remove .share_and_earn
        if userInfo?.referralModuleIsEnabled == "0" {
            if let downloadIndex = viewModel.profileSectionVM.firstIndex(where: { $0 == .share_and_earn }) {
                viewModel.profileSectionVM.remove(at: downloadIndex)
            }
        }

        // If the user doesn't have digital products, remove .downloads
        if userInfo?.hasDigitalProducts == "0" {
            if let shareEarnIndex = viewModel.profileSectionVM.firstIndex(where: { $0 == .downloads }) {
                viewModel.profileSectionVM.remove(at: shareEarnIndex)
            }
        }

        // If there are no split payment methods, remove .payment_methods (currently commented out)
        if userInfoViewModel.userInfoData.splitPaymentMethod.isEmpty {
            // If you plan to add the payment method removal back in, uncomment the following:
            // if let paymentDetailsIndex = viewModel.profileSectionVM.firstIndex(where: { $0 == .payment_methods }) {
            //     viewModel.profileSectionVM.remove(at: paymentDetailsIndex)
            // }
        }

        // If social login is enabled, remove .ChangePassword
        if let isSocialLogin = UserDeafultData.isLogInSocial, isSocialLogin {
            if let changePasswordIndex = viewModel.profileSectionVM.firstIndex(where: { $0 == .ChangePassword }) {
                viewModel.profileSectionVM.remove(at: changePasswordIndex)
            }
        }

        // Reload the table view to reflect the changes
        tableView.reloadData()
    }

    
   
    // MARK:- IBACTION'S
    
    
    //    @IBAction func btnEditTapped(_ sender: Any)
    func editBtnTapped(){
        
        var emailTxts = ""
        var phoneTxt = ""
        
        if UserDeafultData.userPhone == nil || UserDeafultData.userPhone == "" {
            phoneTxt = "app_update_phone".localized
        } else {
            phoneTxt = "app_change_phone".localized
        }
        if UserDeafultData.userEmail == nil || UserDeafultData.userEmail == "" {
            emailTxts = "app_update_email".localized
        } else {
            emailTxts = "app_change_email".localized
        }
        let storyboard = AppStoryboard.Profile.instance
        let editProfileVC = storyboard.instantiateViewController(withIdentifier: "UserEditProfile") as! UserEditProfileViewController
        editProfileVC.viewModel.editProfileModel = self.viewModel.editProfileModel
        //            editProfileVC.hidesBottomBarWhenPushed = true
        //editProfileVC.modalPresentationStyle = .popover
        self.navigationController?.present(editProfileVC, animated: true, completion: nil)
        
        //
    }
    
    @IBAction func btnBackTapped(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @objc func versionTapped() {
        self.showToast(withMessage: BASE_URL)
    }
    
    @objc func logoutTapped(){
        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_want_to_logout".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: { (action) in
            self.userLogoutAPI()
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        self.present(alert, animated: true)
        
    }
    
    //MARK:- Delete Account Action
    func deleteAccount() {
        
        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_want_to_deleteAccount".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
            self.deleteAccountAPI()
            print("Yes")
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        self.present(alert, animated: true)
        
        
    }
}

// MARK:- UITABLE_VIEW_DELEGATE
extension ProfileViewController : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if UserDeafultData.loginToken != nil {
            // Logged in state
            if indexPath.section == 0 {
                // Account section
                return 160
            } else if indexPath.section == 1 {
                // Member Exclusive section
                return UITableView.automaticDimension
            } else if indexPath.section == 3 {
                // Settings section: check specific option
                let option = viewModel.settingsSectionVM[indexPath.row]
                if option == .changePhoneNumber {
                    return UserDeafultData.isLoginWithMobileEnable == "1" ? UITableView.automaticDimension : CGFloat.leastNonzeroMagnitude
                } else {
                    return UITableView.automaticDimension
                }
            }
            else {
                return UITableView.automaticDimension
            }
        } else {
            if indexPath.section == 0 {
                return UITableView.automaticDimension
            }else if indexPath.section == 1 {
                return UITableView.automaticDimension
            }else if indexPath.section == 2 {
                return UITableView.automaticDimension
            }else if indexPath.section == 3 {
                return UITableView.automaticDimension
            }
            else {
                return UITableView.automaticDimension
            }
        }
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if UserDeafultData.loginToken != nil{
            if section == 0 {
                return 240
            }
            else if section == 1 {
                return 20
            }
            else if section == 2  {
                return  50
            } else if section == 3 {
                return 50
            } else if section == 4 {
                return 50
            } else if section == 5 {
                return CGFloat.leastNonzeroMagnitude
            } else if section == 6 {
                return CGFloat.leastNonzeroMagnitude
            } else if section == 7 {
                return CGFloat.leastNonzeroMagnitude
                
            }else{
                return 50
            }
        }else{
            
            if section == 0 {
                return 280
            } else if section == 1  {
                return  50
            }
            else if section == 2  {
                return  50
            }
            else if section == 3  {
                return  50
            }
            else if section == 5  {
                return  50
                
            }else{
                return CGFloat.leastNonzeroMagnitude
            }
        }
    }
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if UserDeafultData.loginToken == nil{
            let cell = tableView.cellForRow(at: indexPath) as? ProfileOptionsCell
            var emailTxts = ""
            var phoneTxt = ""
            print(tableView.isCellVisible(indexPath: indexPath))
            
            if indexPath.section == 1{
                let reachUsCellVM = viewModel.reachSectionVM[indexPath.row]
                switch reachUsCellVM{
                    
                case .contactUs:
                    self.fetchCurrencyList()
                case .faq:
                    self.fetchLanguageList()
                case .privacy_policy:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.privacyPolicyLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.privacyPolicyLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                case .term_condition:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.termsAndConditionsLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.termsAndConditionsLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                case .all_Tajer_User_Agreement:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.userAggrementLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.userAggrementLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                case .app_warranty_exchange:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.warrantyExchangeLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.warrantyExchangeLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                }

            }else if indexPath.section == 2 {
                guard indexPath.row < viewModel.memberExclusiveSectionVM.count else {
                    print("Invalid index: memberExclusiveSectionVM is empty or out of bounds")
                    return
                }
                
                let memberVM = viewModel.memberExclusiveSectionVM[indexPath.row]
                var urlstring = ""

                if UserDeafultData.loginToken != nil {
                    urlstring = userInfoViewModel.userInfoData.constantData?.suggestionLink ?? ""
                } else {
                    urlstring = userInfoViewModel.aggrementUrl?.suggestionLink ?? ""
                }

                if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode),
                   UIApplication.shared.canOpenURL(url) {
                    
                    let storyboard = AppStoryboard.ShopReview.instance
                    let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                    socialLinkVC.urlString = url
                    socialLinkVC.headerName = "app_make_suggestion".localized
                    socialLinkVC.comeFrom = true
                    socialLinkVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(socialLinkVC, animated: true)
            }
            }else if indexPath.section == 3{
                let reachUsCellVM = viewModel.reachSectionVM[indexPath.row]
                switch reachUsCellVM{
                    
                case .contactUs:
                    let storyboard = AppStoryboard.ContactUs.instance
                    let contactVC = storyboard.instantiateViewController(withIdentifier: "ContactUsViewController") as! ContactUsViewController
                    contactVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(contactVC, animated: true)
                case .faq:
                    let storyboard = AppStoryboard.FaQModule.instance
                    let faQVC = storyboard.instantiateViewController(withIdentifier: "FaQViewController") as! FaQViewController
                    faQVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(faQVC, animated: true)
                case .privacy_policy:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.privacyPolicyLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.privacyPolicyLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                case .term_condition:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.termsAndConditionsLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.termsAndConditionsLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.headerName = "app_term_condition".localized
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                case .all_Tajer_User_Agreement:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.userAggrementLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.userAggrementLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.headerName = "app_all_tajer_user_agreement".localized
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                case .app_warranty_exchange:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.warrantyExchangeLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.warrantyExchangeLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.headerName = "app_warranty_exchange".localized
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                }
            }
        }else{
            let cell = tableView.cellForRow(at: indexPath) as? ProfileOptionsCell
            var emailTxts = ""
            var phoneTxt = ""
            print(tableView.isCellVisible(indexPath: indexPath))
            
            
            if indexPath.section == 1{
                let profileCellVM = viewModel.profileSectionVM[indexPath.row]
                switch profileCellVM {
                    
                case .orders:
                    let storyboard = AppStoryboard.OrderDetails.instance
                    let orderListVC = storyboard.instantiateViewController(withIdentifier: "OrderListVC") as!  OrderListVC
                    orderListVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(orderListVC, animated: true)
                    
                case .downloads:
                    let storyboard = AppStoryboard.Downloads.instance
                    let downloadVC = storyboard.instantiateViewController(withIdentifier: "DownloadListViewController") as!  DownloadListViewController
                    downloadVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(downloadVC, animated: true)
                    
                case .cancelationRequest:
                    let storyboard = AppStoryboard.OrderRequest.instance
                    let orderListVC = storyboard.instantiateViewController(withIdentifier: "CancelRequestVC") as!  CancelRequestVC
                    orderListVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(orderListVC, animated: true)
                    
                case .wallet:
                    let storyboard = AppStoryboard.UserWallet.instance
                    let walletVC = storyboard.instantiateViewController(withIdentifier: "MainWalletTranstionVC") as!  MainWalletTranstionVC
                    walletVC.hidesBottomBarWhenPushed = true
                    if let splitPayment = userInfoViewModel.userInfoData.constantData?.splitPaymentMethods , splitPayment.count != 0 {
                        walletVC.isUsingSplitPaymentMethod = true
                    }
                    self.navigationController?.pushViewController(walletVC, animated: true)
                    
                case .manageAddress:
                    let storyboard = AppStoryboard.ShippingAddress.instance
                    let addressListVC = storyboard.instantiateViewController(withIdentifier: "UserAddressListVC") as! UserAddressListVC
                    addressListVC.hidesBottomBarWhenPushed = true
                    addressListVC.type = .isComingFromAccount
                    self.navigationController?.pushViewController(addressListVC, animated: true)
                    
                case .returnRequest:
                    let storyboard = AppStoryboard.OrderRequest.instance
                    let cardListVC = storyboard.instantiateViewController(withIdentifier: "ReturnRequestVC") as! ReturnRequestVC
                    cardListVC.hidesBottomBarWhenPushed = true
                    //            cardListVC.isComingFromAccountPage = true
                    self.navigationController?.pushViewController(cardListVC, animated: true)
                    
                case .messages:
                    let storyboard = AppStoryboard.MessageView.instance
                    let messageListVC = storyboard.instantiateViewController(withIdentifier: "MessagesListVC") as! MessagesListVC
                    messageListVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(messageListVC, animated: true)
                    
                case .myOffer:
                    let storyboard = AppStoryboard.Offres.instance
                    let offersListVC = storyboard.instantiateViewController(withIdentifier: "CouponsListVC") as! CouponsListVC
                    offersListVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(offersListVC, animated: true)
                    
                case .rewardsPoint:
                    let storyboard = AppStoryboard.Offres.instance
                    let offersListVC = storyboard.instantiateViewController(withIdentifier: "RewardsListVC") as! RewardsListVC
                    offersListVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(offersListVC, animated: true)
                    
                case .share_and_earn:
                    let storyboard = AppStoryboard.ShareandEarn.instance
                    let shareVC = storyboard.instantiateViewController(withIdentifier: "ShareEarnVC") as! ShareEarnVC
                    shareVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.present(shareVC, animated: true, completion: nil)
                    
                case .signup:
                    if let vc = self.navigationController?.hasViewController(ofKind: LoginVC.self) {
                        self.navigationController?.popToViewController(vc, animated: true)
                    }else {
                        self.presentLoginPage()
                    }
                    
                case .logout:
                    return
                    
                case .changeEmail:
                    let storyboard = AppStoryboard.Profile.instance
                    let emailVC = storyboard.instantiateViewController(withIdentifier: "ResetEmailVC") as! ResetEmailVC
                    emailVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(emailVC, animated: true)
                case .bankaccount:
                    let storyboard = AppStoryboard.Profile.instance
                    let bankDetailVC = storyboard.instantiateViewController(withIdentifier: "BankInfoVC") as! BankInfoVC
                    bankDetailVC.hidesBottomBarWhenPushed = true
                    bankDetailVC.bankDetails = self.userInfoViewModel.userInfoData.bankInfo
                    
                    bankDetailVC.isUpdateBankInfo = {refreshDatatype in
                        self._callAPIs()
                    }
                    
                    self.navigationController?.pushViewController(bankDetailVC, animated: true)
                    
                case .requestMyData:
                    let storyboard = AppStoryboard.RequestData.instance
                    let  requestDataVC = storyboard.instantiateViewController(withIdentifier: "ReauestDataVC") as! ReauestDataVC
                    requestDataVC.hidesBottomBarWhenPushed = true
                    
                    if UserDeafultData.loginToken != nil {
                        requestDataVC.urlstring  = self.userInfoViewModel.userInfoData.constantData?.privacyPolicyLink ?? ""
                    } else {
                        requestDataVC.urlstring = self.userInfoViewModel.aggrementUrl?.privacyPolicyLink ?? ""
                    }
                    self.navigationController?.pushViewController(requestDataVC, animated: true)
                    
                case .deleteMyAccount:
                    self.deleteAccount()
                    
                case .country:
                    self.fetchCurrencyList()
                    
                case .language:
                    self.fetchLanguageList()
                    
                case .changePhoneNumber:
                    let storyboard = AppStoryboard.Profile.instance
                    let editPhoneVC = storyboard.instantiateViewController(withIdentifier: "UpdateMobileNumberVC") as! UpdateMobileNumberVC
                    editPhoneVC.hidesBottomBarWhenPushed = true
                    if UserDeafultData.userPhone == nil || UserDeafultData.userPhone == "" {
                        editPhoneVC.isUpdateMobileNumber = true
                    }
                    self.navigationController?.pushViewController(editPhoneVC, animated: true)
                    
                case .ChangePassword:
                    let storyboard = AppStoryboard.Profile.instance
                    let pswrdResetVC = storyboard.instantiateViewController(withIdentifier: "ResetPasswordVC") as! ResetPasswordVC
                    pswrdResetVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(pswrdResetVC, animated: true)
                    //            }
                case .contactUs:
                    return
                case .faq:
                    return
                case .privacy_policy:
                    return
                case .giftCard:
                    self.navigateTOGiftCard()
                case .term_condition:
                    return
                case .make_suggestion:
                    return
                    
                case .exchange:
                    let storyboard = AppStoryboard.OrderRequest.instance
                    let cardListVC = storyboard.instantiateViewController(withIdentifier: "ExchangeRequestVC") as! ExchangeRequestVC
                    cardListVC.hidesBottomBarWhenPushed = true
                    //            cardListVC.isComingFromAccountPage = true
                    self.navigationController?.pushViewController(cardListVC, animated: true)
                case .tajerCredit:
                    return
                case .wishList:
                    return
                }
            }else if indexPath.section == 2{
                let reachUsCellVM = viewModel.memberExclusiveSectionVM[indexPath.row]
                switch reachUsCellVM{
                case .myOffer:
                    let storyboard = AppStoryboard.Offres.instance
                    let offersListVC = storyboard.instantiateViewController(withIdentifier: "CouponsListVC") as! CouponsListVC
                    offersListVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(offersListVC, animated: true)
                    
                case .rewardsPoint:
                    let storyboard = AppStoryboard.Offres.instance
                    let offersListVC = storyboard.instantiateViewController(withIdentifier: "RewardsListVC") as! RewardsListVC
                    offersListVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(offersListVC, animated: true)
                    
                case .share_and_earn:
                    let storyboard = AppStoryboard.ShareandEarn.instance
                    let shareVC = storyboard.instantiateViewController(withIdentifier: "ShareEarnVC") as! ShareEarnVC
                    shareVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.present(shareVC, animated: true, completion: nil)
                case .giftCard:
                    navigateTOGiftCard()
                    
                case .wallet:
                    let storyboard = AppStoryboard.UserWallet.instance
                    let walletVC = storyboard.instantiateViewController(withIdentifier: "MainWalletTranstionVC") as!  MainWalletTranstionVC
                    walletVC.hidesBottomBarWhenPushed = true
                    if let splitPayment = userInfoViewModel.userInfoData.constantData?.splitPaymentMethods , splitPayment.count != 0 {
                        walletVC.isUsingSplitPaymentMethod = true
                    }
                    self.navigationController?.pushViewController(walletVC, animated: true)
                    
                case .make_suggestion:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.suggestionLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.suggestionLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.headerName = "app_make_suggestion".localized
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                }
                
            }else if indexPath.section == 3{
                let settingCellVM = viewModel.settingsSectionVM[indexPath.row]
                switch settingCellVM{
                    
                case .country:
                    self.fetchCurrencyList()
                case .language:
                    self.fetchLanguageList()
                case .changeEmail:
                    let storyboard = AppStoryboard.Profile.instance
                    let emailVC = storyboard.instantiateViewController(withIdentifier: "ResetEmailVC") as! ResetEmailVC
                    emailVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(emailVC, animated: true)
                case .changePhoneNumber:
                    let storyboard = AppStoryboard.Profile.instance
                    let editPhoneVC = storyboard.instantiateViewController(withIdentifier: "UpdateMobileNumberVC") as! UpdateMobileNumberVC
                    editPhoneVC.hidesBottomBarWhenPushed = true
                    if UserDeafultData.userPhone == nil || UserDeafultData.userPhone == "" {
                        editPhoneVC.isUpdateMobileNumber = true
                    }
                    self.navigationController?.pushViewController(editPhoneVC, animated: true)
                case .ChangePassword:
                    let storyboard = AppStoryboard.Profile.instance
                    let pswrdResetVC = storyboard.instantiateViewController(withIdentifier: "ResetPasswordVC") as! ResetPasswordVC
                    pswrdResetVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(pswrdResetVC, animated: true)
                case .bankaccount:
                    let storyboard = AppStoryboard.Profile.instance
                    let bankDetailVC = storyboard.instantiateViewController(withIdentifier: "BankInfoVC") as! BankInfoVC
                    bankDetailVC.hidesBottomBarWhenPushed = true
                    bankDetailVC.bankDetails = self.userInfoViewModel.userInfoData.bankInfo
                    
                    bankDetailVC.isUpdateBankInfo = {refreshDatatype in
                        self._callAPIs()
                    }
                    
                    self.navigationController?.pushViewController(bankDetailVC, animated: true)
                    
                case .requestMyData:
                    let storyboard = AppStoryboard.RequestData.instance
                    let  requestDataVC = storyboard.instantiateViewController(withIdentifier: "ReauestDataVC") as! ReauestDataVC
                    requestDataVC.hidesBottomBarWhenPushed = true
                    
                    if UserDeafultData.loginToken != nil {
                        requestDataVC.urlstring  = self.userInfoViewModel.userInfoData.constantData?.privacyPolicyLink ?? ""
                    } else {
                        requestDataVC.urlstring = self.userInfoViewModel.aggrementUrl?.privacyPolicyLink ?? ""
                    }
                    self.navigationController?.pushViewController(requestDataVC, animated: true)
                case .deleteMyAccount:
                    self.deleteAccount()
                }
            
            }else if indexPath.section == 4{
                let reachUsCellVM = viewModel.reachSectionVM[indexPath.row]
                switch reachUsCellVM{
                    
                case .contactUs:
                    let storyboard = AppStoryboard.ContactUs.instance
                    let contactVC = storyboard.instantiateViewController(withIdentifier: "ContactUsViewController") as! ContactUsViewController
                    contactVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(contactVC, animated: true)
                case .faq:
                    let storyboard = AppStoryboard.FaQModule.instance
                    let faQVC = storyboard.instantiateViewController(withIdentifier: "FaQViewController") as! FaQViewController
                    faQVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(faQVC, animated: true)
                case .privacy_policy:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.privacyPolicyLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.privacyPolicyLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                case .term_condition:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.termsAndConditionsLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.termsAndConditionsLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.comeFrom = true
                        socialLinkVC.headerName = "app_term_condition".localized
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                case .all_Tajer_User_Agreement:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.userAggrementLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.userAggrementLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.headerName = "app_all_tajer_user_agreement".localized
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                case .app_warranty_exchange:
                    var urlstring = ""
                    if UserDeafultData.loginToken != nil {
                        urlstring = userInfoViewModel.userInfoData.constantData?.warrantyExchangeLink ?? ""
                    } else {
                        urlstring = userInfoViewModel.aggrementUrl?.warrantyExchangeLink ?? ""
                    }
                    if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
                        let storyboard = AppStoryboard.ShopReview.instance
                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                        socialLinkVC.urlString = url
                        socialLinkVC.headerName = "app_warranty_exchange".localized
                        socialLinkVC.comeFrom = true
                        socialLinkVC.hidesBottomBarWhenPushed = true
                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
                    }
                }
            }
        }
    }
    
     func navigateTOGiftCard(){
        let storyboard = AppStoryboard.GiftCards.instance
        let giftCardListViewController = storyboard.instantiateViewController(withIdentifier: "GiftCardListViewController") as! GiftCardListViewController
        giftCardListViewController.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(giftCardListViewController, animated: true)
    }
}

// MARK: - UITableView DataSource
extension ProfileViewController: UITableViewDataSource {

    // Number of rows in each section
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if UserDeafultData.loginToken != nil {
            switch section {
            case 0:
                return 1
            case 1:
                return viewModel.profileSectionVM.count
            case 2:
                return viewModel.memberExclusiveSectionVM.count
            case 3:
                return viewModel.settingsSectionVM.count
            case 4:
                return 1
            case 5:
                return 1
            case 6:
                return 1
            default:
                return 0
            }
        } else {
            switch section {
            case 0:
                return 0
            case 1:
                return viewModel.profileSectionVM.count
            case 2:
                return viewModel.memberExclusiveSectionVM.count
            case 3:
                return 1
            default:
                return 0
            }
        }
    }

    // Cell configuration
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let isLoggedIn = UserDeafultData.loginToken != nil

        if isLoggedIn && indexPath.section == 0 {
            guard let topCell = tableView.dequeueReusableCell(withIdentifier: "TopHeaderCell", for: indexPath) as? TopHeaderCell else {
                return UITableViewCell()
            }
            topCell.setDataFor(optionType: viewModel.orderStatusSectionVM, userInfo: userInfoViewModel)
            topCell.collectionView.layoutIfNeeded()
            return topCell
        }
        else if (isLoggedIn && indexPath.section == 4) || (isLoggedIn == false && indexPath.section == 3) {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "ReachOutToUsCell", for: indexPath) as? ReachOutToUsCell else {
                return UITableViewCell()
            }
            cell.userInfoViewModel = userInfoViewModel
            
            return cell
        }
        else if (isLoggedIn && indexPath.section == 6) || (isLoggedIn == false && indexPath.section == 3) {
            
            print("-------------------------")
            print("section:-\(indexPath.section)row:-\(indexPath.row)")
            print("-------------------------")
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "ProfileOptionsCell", for: indexPath) as? ProfileOptionsCell else {
                return UITableViewCell() }
                let view = UIView(frame: CGRect(x: 0, y: 0, width: tableView.frame.size.width, height: 40))
            view.tag = 999
                let button = UIButton(frame: CGRect(x: 0, y: 10, width: tableView.frame.size.width, height: 30))
                if let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String {
                    button.setTitle("\("app_version".localized) v\(version)\n 2025 Tajer.com All rights reserved.", for: .normal)
                    button.titleLabel?.textAlignment = .center
                    button.titleLabel?.font = UIFont.appFont(.NunitoSansMedium, size: 10)
                    button.titleLabel?.numberOfLines = 2
                }
                button.setTitleColor(.gray.withAlphaComponent(0.6), for: .normal)
                button.addTarget(self, action: #selector(versionTapped), for: .touchUpInside)
                view.addSubview(button)
                view.backgroundColor = .clear
                cell.mainView.isHidden = true
                cell.mainViewTop.constant = 0
                cell.mainView.backgroundColor = UIColor.clear
                cell.addSubview(view)
            return cell
            }
        else {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "ProfileOptionsCell", for: indexPath) as? ProfileOptionsCell else {
                return UITableViewCell()
            }
            // Cleanup or reset cell for reuse
            for subview in cell.subviews {
                if subview.tag == 999 {
                    subview.removeFromSuperview()
                }
            }
            cell.mainView.isHidden = false
            cell.mainView.backgroundColor = UIColor.white
            cell.mainViewTop.constant = 0
            configureCell(cell, at: indexPath, isLoggedIn: isLoggedIn)
            applyCornerRadius(to: cell, at: indexPath)
            return cell

        }
    }

    private func configureCell(_ cell: ProfileOptionsCell, at indexPath: IndexPath, isLoggedIn: Bool) {
        cell.mainView.gestureRecognizers?.forEach{
            cell.mainView.removeGestureRecognizer($0)
        }
        cell.imgView.tintColor = .black
        cell.lblTitle.textColor = .userAunteticationPageColor

        switch indexPath.section {
        case 1:
            let option = viewModel.profileSectionVM[indexPath.row]
            cell.setDataFor(optionType: option, title: option.title)
            cell.bottomView.isHidden = indexPath.row == viewModel.profileSectionVM.count - 1

        case 2:
            let option = viewModel.memberExclusiveSectionVM[indexPath.row]
            cell.setDataMember(optionType: option, title: option.title)
            cell.bottomView.isHidden = indexPath.row == viewModel.memberExclusiveSectionVM.count - 1

        case 3:
            guard indexPath.row < viewModel.settingsSectionVM.count else {
                print("IndexPath row is out of bounds for settingsSectionVM")
                return
            }
            let option = viewModel.settingsSectionVM[indexPath.row]
            cell.setDataSetting(optionType: option, title: option.title)
            cell.bottomView.isHidden = indexPath.row == viewModel.settingsSectionVM.count - 1
        case 5:
            cell.imgView.image = UIImage(named: "logout")?.withRenderingMode(.alwaysTemplate)
            cell.lblTitle.text = "app_logout".localized
            cell.imgView.tintColor = .red
            cell.lblTitle.textColor = .red
            cell.mainView.layer.cornerRadius = 10
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(logoutTapped))
            cell.mainView.addGestureRecognizer(tapGesture)
            cell.mainView.tag = indexPath.section  // Tag to identify section
            cell.bottomView.isHidden = true
        default:
            break
        }
    }

    private func applyCornerRadius(to cell: ProfileOptionsCell, at indexPath: IndexPath) {
        let itemCount: Int = {
            switch indexPath.section {
            case 1: return viewModel.profileSectionVM.count
            case 2: return viewModel.memberExclusiveSectionVM.count
            case 3: return viewModel.settingsSectionVM.count
            case 5: return 1
            default: return 0
            }
        }()

        let isFirst = indexPath.row == 0
        let isLast = indexPath.row == itemCount - 1
        if isFirst && isLast {
            cell.mainView.layer.cornerRadius = 10
            cell.mainView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner,
                                                 .layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        } else if isFirst {
            cell.mainView.layer.cornerRadius = 10
            cell.mainView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        } else if isLast {
            cell.mainView.layer.cornerRadius = 10
            cell.mainView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        } else {
            cell.mainView.layer.cornerRadius = 0
            cell.mainView.layer.maskedCorners = []
        }
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if let loginToken = UserDeafultData.loginToken {
            // Logged-in case
            if section == 0 {
                guard let headerCell = tableView.dequeueReusableCell(withIdentifier: HEADER_IDENTIFIER) as? CustomHeaderCell else { return UIView() }
                headerCell.signInView.isHidden = true
                headerCell.editProfileBtn.isHidden = false
                
                headerCell.editBtnPress = { index in
                    self.editBtnTapped()
                }
                
                headerCell.loginBtnPress = { index in
                    let storyboard = AppStoryboard.UserAuthentication.instance
                    let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
                    loginVC.isComingfromFavPage = true
                    loginVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(loginVC, animated: true)
                }
                headerCell.setupCellData()
                return headerCell
            }
            else if section == 1 {
                return UIView()
            }
            else if section == 2 {
                guard let headerCell = tableView.dequeueReusableCell(withIdentifier: LOGOUT_INDETIFIER) as? LogoutCell else { return UIView() }
                headerCell.logoutLbl.text = "app_member_exclusive".localized
                return headerCell
            }
            else if section == 3 {
                guard let headerCell = tableView.dequeueReusableCell(withIdentifier: LOGOUT_INDETIFIER) as? LogoutCell else { return UIView() }
                headerCell.logoutLbl.text = "app_settings".localized
                return headerCell
            }
            else if section == 4 {
                guard let headerCell = tableView.dequeueReusableCell(withIdentifier: LOGOUT_INDETIFIER) as? LogoutCell else { return UIView() }
                headerCell.logoutLbl.text = "app_reach_out_to_us".localized
                return headerCell
            }
            
            else if section == 5 {
                // Logout button for logged-in users
                return UITableViewCell().contentView
            }
            else {
                // version
                return UITableViewCell().contentView
            }
        } else {
            // Non-logged-in case
            if section == 0 {
                guard let headerCell = tableView.dequeueReusableCell(withIdentifier: HEADER_IDENTIFIER) as? CustomHeaderCell else { return UIView() }
                headerCell.signInView.isHidden = false
                headerCell.editProfileBtn.isHidden = true
                
                headerCell.loginBtnPress = { index in
                    let storyboard = AppStoryboard.UserAuthentication.instance
                    let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
                    loginVC.isComingfromFavPage = true
                    loginVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(loginVC, animated: true)
                }
                headerCell.setupCellData()
                return headerCell
            }
            else if section == 1 {
                guard let headerCell = tableView.dequeueReusableCell(withIdentifier: LOGOUT_INDETIFIER) as? LogoutCell else { return UIView() }
                headerCell.logoutLbl.text = "app_settings".localized
                return headerCell
            }
            else if section == 2 {
                guard let headerCell = tableView.dequeueReusableCell(withIdentifier: LOGOUT_INDETIFIER) as? LogoutCell else { return UIView() }
                headerCell.logoutLbl.text = "app_member_exclusive".localized
                return headerCell
            }
            else if section == 3 {
                guard let headerCell = tableView.dequeueReusableCell(withIdentifier: LOGOUT_INDETIFIER) as? LogoutCell else { return UIView() }
                headerCell.logoutLbl.text = "app_reach_out_to_us".localized
//                headerCell.logoutLbl.text = ""
                return headerCell
            }
            else if section == 4 {
                let view = UIView(frame: CGRect(x: 0, y: 0, width: tableView.frame.size.width, height: 40))
                let imageView = UIImageView(frame: CGRect(x: 0, y: 30, width: tableView.frame.size.width, height: 25))
                // imageView.image = UIImage(named: "brandsTag")
                imageView.contentMode = .center
                view.addSubview(imageView)
                view.backgroundColor = .clear
                return view
            }
            else {
                // Version display for logged-in users
                let view = UIView(frame: CGRect(x: 0, y: 0, width: tableView.frame.size.width, height: 40))
                let button = UIButton(frame: CGRect(x: 0, y: 10, width: tableView.frame.size.width, height: 30))
                if let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String {
                    button.setTitle("\("app_version".localized) v\(version)\n 2025 Tajer.com All rights reserved.", for: .normal)
                    button.titleLabel?.textAlignment = .center
                    button.titleLabel?.font = UIFont.appFont(.NunitoSansMedium, size: 10)
                    button.titleLabel?.numberOfLines = 2
                }
                button.setTitleColor(.gray.withAlphaComponent(0.6), for: .normal)
                button.addTarget(self, action: #selector(versionTapped), for: .touchUpInside)
                
                view.addSubview(button)
                view.backgroundColor = .clear
                return view
            }
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        if UserDeafultData.loginToken != nil{
            return ProfileSectionType.allCases.count
        }else{
            return LogoutSectionType.allCases.count
        }
    }
}


//MARK:- API METHODs
extension ProfileViewController {
    //MARK:- UserInfo API
    func deleteAccountAPI() {
        Utils.showLoading(forTargetVC: self)
        userInfoViewModel.deleteAccontInfo { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    //  self.setEditBtn()
                    self.showToast(withMessage: message ?? "")
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    
    
    
    func userInfoAPI() {
        if isAppearForTheFirstTime == true {
            Utils.showLoading(forTargetVC: self)
        }
        userInfoViewModel.getUserProfileInfo { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    self._setupUserDeafultData()
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    
    func userLogoutAPI() {
        Utils.showLoading(forTargetVC: self)
        userInfoViewModel.userLogout(fcmToken: UserDeafultData.loginToken ?? "", userType: "1") { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            self._userLogout()
            if error == nil {
                if success {
                    self._userLogout()
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    func getPrivacyPolicyUrlAPI() {
        userInfoViewModel.agreementUrl { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    
                } else {
                }
            } else {
                // self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    
    func fetchCurrencyList() {
        Utils.showLoading(forTargetVC: self)
        userInfoViewModel.getCurrency { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    self.gotoCurrencyViewController(isLanguage: false)
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    
    func fetchLanguageList() {
        Utils.showLoading(forTargetVC: self)
        userInfoViewModel.getAllLanguage { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    self.gotoCurrencyViewController(isLanguage: true)
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    func gotoCurrencyViewController(isLanguage : Bool) {
        let storyboard = AppStoryboard.Main.instance
        let popVc = storyboard.instantiateViewController(withIdentifier: "GetCurrencyViewController") as!  GetCurrencyViewController
        popVc.currencyDelegate = self
        popVc.currencyList = userInfoViewModel.getCurrencyList?.currencies ?? []
        popVc.languageList = userInfoViewModel.getLanguageLabelsList ?? []
        popVc.isChangeLanguage = isLanguage
        popVc.modalPresentationStyle = .overFullScreen
        self.navigationController?.present(popVc, animated: true, completion: nil)
    }
}

extension ProfileViewController : showMessageDelegate {
    func showCurrencyChangeMessage(_ currencyVC: GetCurrencyViewController) {
        NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
        currentViewController?.showToast(withMessage: "app_currency_updated_successfully".localized)
        
    }
    
    func updateLanguage() {
        self.tabBarController?.selectedIndex = 0
        let appdelegate = UIApplication.shared.delegate as? AppDelegate
        appdelegate?.setMainRootView()
    }
}
extension ProfileViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
    
extension ProfileViewController: LoginSuccess {
    func loginSuccess() {
        _callAPIs()
    }
}

