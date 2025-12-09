import Foundation
import UIKit
import SKCountryPicker
import FirebaseAnalytics
import AuthenticationServices
import IQKeyboardManagerSwift
import GoogleSignIn
import FBSDKLoginKit
import FBSDKCoreKit
import InstagramLogin

class RegisterViewController : BaseVC {
    
    //MARK:- IBOutlets
    @IBOutlet weak var btnSignin: UIButton!
    @IBOutlet weak var lblAlreadyHaveAnAccount: UILabel!
    @IBOutlet private weak var headerLbl: UILabel!
    @IBOutlet private weak var signUpBtn: MSBButton!
    @IBOutlet private weak var subHeaderLbl: UILabel!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet private weak var tableView : ContentSizedTableView!
    
    @IBOutlet weak var orLbl: UILabel!
    @IBOutlet weak var loginWithLbl: UILabel!
    //sign in buttons
    @IBOutlet weak var googleBtn: MSBButton!
    @IBOutlet weak var appleBtn: MSBButton!
    @IBOutlet weak var fbBtn: MSBButton!
    @IBOutlet weak var instaBtn: MSBButton!
    @IBOutlet weak var tableHeight: NSLayoutConstraint!
    
    @IBOutlet weak var loginLbl: UILabel!
    
    
    // MARK:- VARIABLE'S
    var navigateMain:Bool?
    var emailId: String?
    var isComingFromLogin: Bool = false
    var isForMobileNumber = false
    var mobileNumber = ""
    var country:Country!
    var fromLogin = false
    lazy var viewModel : RegisterViewModel = {
        return RegisterViewModel(delegateVC: self, delegate: self)
    }()
    lazy var viewModelUser = { return UserVM() }()
    lazy private var socialViewModel = { return UserVM() }()
    var instagramLogin : InstagramLoginViewController!

    //MARK:- View_LIFE_Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.navigationBar.isHidden = true
        setupUI()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
        if self.isForMobileNumber{
            DispatchQueue.main.async {
                self.viewModel.controller.registerDataModel.signUpWithPhone = 0
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
                self.tableView.reloadData()
            }
        }
    }
    //MARK:- SetUI
    private func setupUI() {
        DispatchQueue.main.async {
            self.tableView.isScrollEnabled = false
            self.tableHeight.constant = self.tableView.contentSize.height
        }
        setupSocialLogin()
        backBtn.setImage(UIImage(named: "back"), for: .normal)
        lblAlreadyHaveAnAccount.attributedText = "app_alerady_have_account".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        loginLbl.attributedText = "app_login".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor).addUnderline()
        
//        btnSignin.setAttributedTitle("app_login".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
        if UserDeafultData.isLoginWithMobileEnable == "1" {
           // viewModel.controller.registerDataModel.signUpWithPhone = 1
            let locale = Locale.current
            let code = locale.regionCode
            let country = Country(countryCode: code ?? "In")
            viewModel.updateDialCode("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())", countryISO: country.countryCode.lowercased())
            
        } else {
            viewModel.controller.registerDataModel.signUpWithPhone = 0
        }
        
        if let email = emailId?.emptyIsNIL {
            viewModel.controller.registerDataModel.email = email
            
        }
        if let phone = self.mobileNumber.emptyIsNIL {
            viewModel.controller.registerDataModel.phone = phone
        }
        

        if UserDeafultData.isLoginWithMobileEnable == "1" {
            let locale = Locale.current
            let code = locale.regionCode
            let country = Country(countryCode: code ?? "IN")
            viewModel.updateDialCode("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())", countryISO: country.countryCode.lowercased())
        } else {
            viewModel.controller.registerDataModel.signUpWithPhone = 0
        }
        
        // Tableview setup
        tableView.backgroundColor = UIColor.white
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "SignupCell", bundle: nil), forCellReuseIdentifier: "SignupCell")
        tableView.register(UINib(nibName: "SignupTermsCell", bundle: nil), forCellReuseIdentifier: "SignupTermsCell")
        tableView.register(UINib(nibName: "RegisterUserCustomCell", bundle: nil), forCellReuseIdentifier: "RegisterUserCustomCell")
        self.tableView.sizeToFit()
        
        if tableView?.isCellVisible(indexPath: IndexPath(row: viewModel.numberOfRows(), section: 0)) ?? false {
            tableView.isScrollEnabled = false
        } else {
            tableView.isScrollEnabled = true
        }
        viewModel.isComingFromLogin = isComingFromLogin
        viewModel.addFieldsForSignupForm()
        
        headerLbl.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size:16.0)
        headerLbl.text = isComingFromLogin ? "app_add_your_information".localized : "app_create_account".localized
        signUpBtn.setTitle("app_create_an_account".localized, for: .normal)
        
        subHeaderLbl.attributedText = "app_lets_create_your_account".localized.toAttributedString().addForgroundColor(UIColor.gray)
        subHeaderLbl.font =  UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)

        //Set up colors
        signUpBtn.backgroundColor = UIColor.buttonbagroundColor
        signUpBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        signUpBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        
        orLbl.attributedText = "app_or".localized.toAttributedString()
        orLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13)
        loginWithLbl.attributedText = "app_login_with".localized.toAttributedString()
        loginWithLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13)
        
    }
    
    
    private func setupSocialLogin() {
        let pulginModel = UserDeafultData.socialEnablePulgins
        if pulginModel?.googleLogin == "0" {
            googleBtn.isHidden = true
        }
        if pulginModel?.facebookLogin == "0" {
            fbBtn.isHidden = true
        }
        if pulginModel?.instagramLogin == "0" {
            instaBtn.isHidden = true
        }
        
        if pulginModel?.appleLogin == "0" {
            appleBtn.isHidden = true
        }
        if pulginModel?.instagramLogin == "0" && pulginModel?.instagramLogin == "0" && pulginModel?.googleLogin == "0" {
            appleBtn.isHidden = true
        }
    }

    
    @IBAction func actionSignIn(_ sender: Any) {
        if let vc = self.navigationController?.hasViewController(ofKind: LoginVC.self) {
            self.navigationController?.popToViewController(vc, animated: true)
        }else {
            self.openLoginVC()
        }
        
    }
    
    func formDidGetError() {
        self.tableView.reloadData()
    }
    
    // MARK:- IBACTION'S
    @objc func btnSignMeUpCheckmarkTapped(_ sender : UIButton) {
        sender.isSelected = !sender.isSelected
        let index = IndexPath(row: sender.tag, section: 0)
        let cell = tableView.cellForRow(at: index) as? SignupTermsCell
        let selectedImage = sender.isSelected ? UIImage(named: "checkbox") : UIImage(named: "uncheck_box")
        cell?.btnSignMeUpCheckmark.setImage(selectedImage, for: .normal)
        cell?.btnSignMeUpCheckmark.tintColor = UIColor.radioSelect
       
        
        // UPDATE VALUE IN VIEW MODEL
        if sender.isSelected {
            viewModel.updateSignMeUp(1)
        } else {
            viewModel.updateSignMeUp(0)
        }
    }
    
    @objc func btnTermsConditionsCheckmarkTapped(_ sender : UIButton) {
        sender.isSelected = !sender.isSelected
        let index = IndexPath(row: sender.tag, section: 0)
        let cell = tableView.cellForRow(at: index) as? SignupTermsCell
        let selectedImage = sender.isSelected ? UIImage(named: "checkbox") : UIImage(named: "uncheck_box")
        cell?.btnTermsCheckmark.setImage(selectedImage, for: .normal)
        cell?.btnTermsCheckmark.tintColor = UIColor.radioSelect
        
        // UPDATE VALUE IN VIEW MODEL
        if sender.isSelected {
            viewModel.updateAgreeToTerms(1)
        } else {
            viewModel.updateAgreeToTerms(0)
        }
    }
    
    
    @IBAction func btnRegisterTapped(_sender: UIButton) {
            viewModel.tryValidateSignupForm()
    }
    
//    @IBAction func socialLoginBtn(_ sender: Any) {
    
//    if navigateMain == true {
//               let storyboard = AppStoryboard.UserAuthentication.instance
//               let VC = storyboard.instantiateViewController(withIdentifier: "SocialLoginVC") as! SocialLoginVC
//               self.navigationController?.pushViewController(VC, animated: true)
//
//           } else {
//               self.navigationController?.popViewController(animated: true)
//           }
//        let storyboard = AppStoryboard.UserAuthentication.instance
//        let VC = storyboard.instantiateViewController(withIdentifier: "SocialLoginVC") as! SocialLoginVC
//        self.navigationController?.pushViewController(VC, animated: true)
//    }
    
    @IBAction func btnSigninWithEmail(_ sender: Any) {
        if let vc = self.navigationController?.hasViewController(ofKind: LoginVC.self) {
            self.navigationController?.popToViewController(vc, animated: true)
        }else {
            self.openLoginVC()
        }
    }
    
    @IBAction func backBtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func goggleSignInBtn(_ sender: UIButton) {
        if Reachability.isConnectedToNetwork(){
            GIDSignIn.sharedInstance.signOut()
            let signInConfig = GIDConfiguration.init(clientID: GOOGLE_SIGNIN_CLIENT_ID)
            GIDSignIn.sharedInstance.signIn(with: signInConfig, presenting: self) { user, error in
                guard error == nil else { return }

                // If sign in succeeded, display the app's main content View.
                let token = user!.authentication.accessToken
                self.googleLoginapi(googleToken: token)
              }
        }
        else{
            self.showAlert(message: "app_internet_connection".localized)
        }
    }
    
    @IBAction func appleSignInBtn(_ sender: UIButton) {
        handleLogInWithAppleIDButtonPress()
    }
    
    @IBAction func fbSignInBtn(_ sender: UIButton) {
        
    }
    
    @IBAction func instaSignInBtn(_ sender: UIButton) {
        
    }
}

// MARK: - UITABLE_VIEW_DELEGATE
extension RegisterViewController : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let cellVM = viewModel.registerFieldType[indexPath.row]
        let fieldType = cellVM.fieldType
        
        switch fieldType {
        case .terms_and_conditions, .email, .phone:
            return UITableView.automaticDimension
        case .password :
            return UITableView.automaticDimension // updated value for display long error
        default:
            return UITableView.automaticDimension
        }
    }
}

// MARK: - UITABLE_VIEW_DATA_SOURCE
extension RegisterViewController : UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfRows()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cellVM = viewModel.registerFieldType[indexPath.row]
        let fieldType = cellVM.fieldType
        
        
        switch fieldType {
        case .terms_and_conditions:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "SignupTermsCell", for: indexPath) as? SignupTermsCell else { return UITableViewCell() }
            cell.selectionStyle = .none
            cell.btnSignMeUpCheckmark.tag = indexPath.row
            cell.btnSignMeUpCheckmark.addTarget(self, action: #selector(btnSignMeUpCheckmarkTapped(_:)), for: .touchUpInside)
            
            cell.btnTermsCheckmark.tag = indexPath.row
            cell.btnTermsCheckmark.addTarget(self, action: #selector(btnTermsConditionsCheckmarkTapped(_:)), for: .touchUpInside)
            
            if viewModel.controller.registerDataModel.signUpWithPhone == 1 || UserDeafultData.isNewsLetterEnabled?.toBoolValue == false {
                cell.newsLetterStackView.isHidden = true
                cell.btnSignMeUpCheckmark.isHidden = true
                cell.lblSignMeUp.isHidden = true
            } else {
                cell.newsLetterStackView.isHidden = false
                cell.btnSignMeUpCheckmark.isHidden = false
                cell.lblSignMeUp.isHidden = false
            }
            cell.layoutIfNeeded()
            self.tableView.layoutIfNeeded()
            return cell
            
        case .email, .phone:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "RegisterUserCustomCell", for: indexPath) as? RegisterUserCustomCell else { return UITableViewCell() }
            cell.selectionStyle = .none
            cell.delegate = self
            cell.reloadDelegate = self
            //self.viewModel.registerFieldType[indexPath.row].textValue = self.mobileNumber
            cell.isPhoneTypeSelected = viewModel.controller.registerDataModel.signUpWithPhone
            cell.setCellData(withCellViewModel: cellVM)
            if self.isForMobileNumber{
                DispatchQueue.main.async {
                    cell.countryImage.image = self.country.flag
                    cell.countryCodeLbl.text = self.country.dialingCode
                    cell.selectedCountry = self.country
                    cell.phoneTF.text = self.mobileNumber
                    cell.phoneTitle.isHidden = true
                    cell.phoneStack.isHidden = false
                    cell.didToggleView()
                    self.updateSelectedCountry(country: self.country)
                    self.isForMobileNumber = false
                }
            }

            return cell
            
        default:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "SignupCell", for: indexPath) as? SignupCell else { return UITableViewCell() }
            
            if fieldType == .password {
//                cell.txtFldSignupDetail.leadingUnderlineLabel.numberOfLines = 0
//                cell.txtFldSignupDetail.leadingUnderlineLabel.lineBreakMode = .byWordWrapping
              let confirmPasswordCellVM = viewModel.registerFieldType[indexPath.row + 1]
            cell.setCellData(withCellViewModel: cellVM, confirmPasswordCellVM: confirmPasswordCellVM)
            } else {
                cell.setCellData(withCellViewModel: cellVM)
            }
            cell.delegate = self
            
            return cell
        }
    }
}

// MARK: - RegisterViewModelDelegate
extension RegisterViewController : RegisterViewModelDelegate {
    
    func signupManger(_manager: RegisterViewModel, didSignupSuccessfully message: String) {
        UserDeafultData.referalToken  = nil
        if viewModel.controller.registerDataModel.signUpWithPhone == 0{
            self.showAlert(message: message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
                if let model = self.viewModel.controller.regiterResponseModel{
                    //Analytics.logEvent("LoginViewController", parameters: nil)
                    if model.token == nil || model.token == ""{
                        if let vc = self.navigationController?.hasViewController(ofKind: LoginVC.self) {
                            self.navigationController?.popToViewController(vc, animated: true)
                        }else {
                            self.openLoginVC()
                        }
                        return
                    }
                    UserDeafultData.loginToken = model.token
                    UserDeafultData.UserID = model.userId
                    UserDeafultData.userEmail = model.credential_email
                    UserDeafultData.userImage = model.user_image
                    UserDeafultData.userPhone = model.user_phone
                    UserDeafultData.dialCode = model.user_phone_dcode
                    UserDeafultData.Username = model.user_name
                    
                     let updateTokenModel = UpdateTokenModel()
                    updateTokenModel.deviceToken = UserDeafultData.firebaseToken ?? ""
                    updateTokenModel.deviceOs = 2
                    updateTokenModel.userType = "1"
                    self.UpdateFireBaseToken(updateTokenModel: updateTokenModel)
                    
                    
                }else{
                    if let vc = self.navigationController?.hasViewController(ofKind: LoginVC.self) {
                        self.navigationController?.popToViewController(vc, animated: true)
                    }else {
                        self.openLoginVC()
                    }
                }
            })
        } else {
            self.openOtpVerificationVC(phoneNo: viewModel.controller.registerDataModel.user_dial_code ?? "" + (viewModel.controller.registerDataModel.phone ?? ""), phoneStr: viewModel.controller.registerDataModel.phone  ?? "", dialCode: viewModel.controller.registerDataModel.user_dial_code  ?? "")
        }
    }
    func UpdateFireBaseToken(updateTokenModel:UpdateTokenModel) {
        YKNetworkHelper().makeAPIRequest(forAPI: .updateFirebaseToken(params: updateTokenModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
            if let vc = self.navigationController?.hasViewController(ofKind: ProfileViewController.self) {
                
                self.navigationController?.popToViewController(vc, animated: true)
            }else {
                self.openLoginVC()
            }
            //self.delegate?.updateFirebaseToken(_manager: self, updatedSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.showToast(withMessage: error.localizedDescription)
            //self.delegate?.updateFirebaseToken(_manager: self, firebaseDidGetErrorWithMessage: error)
        }
    }
    func signupManger(_manager: RegisterViewModel, didGetErrorWithMessage error: YKApiError) {
        self.showAlert(message: error.localizedDescription)
    }
}

// MARK: - RegisterUserCustomCellDelegate
extension RegisterViewController : RegisterUserCustomCellDelegate {
    func updateSelectedCountry(country: Country) {
        viewModel.updateDialCode("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())", countryISO: country.countryCode.lowercased())
    }
    
    func updateSelectedType(type: Int) {
        viewModel.controller.registerDataModel.signUpWithPhone = type
        viewModel.addFieldsForSignupForm()
        self.tableView.reloadData()
        
        if tableView?.isCellVisible(indexPath: IndexPath(row: viewModel.numberOfRows(), section: 0)) ?? false {
            tableView.isScrollEnabled = false
        } else {
            tableView.isScrollEnabled = true
        }
    }
}

//MARK:- Facebook Integration Method
extension RegisterViewController {
   func facebookLogin() {
       let fbLoginManager : LoginManager = LoginManager()
       fbLoginManager.logOut()
       fbLoginManager.logIn(permissions: ["email", "public_profile"],from: self) { (loginResult, error) in
           if let error = error {
               print(error)
           } else if let _ = loginResult {
               if loginResult!.isCancelled {
               } else {
                   self.facebookLoginApi(token : loginResult!.token?.tokenString ?? "")
               }
           }
       }
   }
   
   func facebookLoginApi(token : String){
       Utils.showLoading(forTargetVC: self)
       socialViewModel.facebookLogin(accessToken : token,type : 1, referralToken: UserDeafultData.referalToken ?? "") { (success, message, error) in
           Utils.hideLoading(forTargetVC: self)
           if error == nil{
               if success{
                   UserDeafultData.isLogInSocial = true
                   if UserDeafultData.userEmail == "" {
                        let storyboard = AppStoryboard.UserAuthentication.instance
                       let VC = storyboard.instantiateViewController(withIdentifier: "ConfigureDetailsVC") as! ConfigureDetailsVC
                        self.navigationController?.pushViewController(VC, animated: true)
                   } else {
                    NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
                    self.updateFirebaseToken()
                   }
               }else{
                   self.showAlert(message: message)
               }
           }else{
               if error?.code == -1009{
                   
               }
               //self.showAlert(message: error?.domain)
           }
       }
   }
}

//Apple Login
extension RegisterViewController {
   func appleSignInApi(token : String){
       Utils.showLoading(forTargetVC: self)
       socialViewModel.appleSigIn(id_token: token, type: 1,referralToken: UserDeafultData.referalToken ?? "") { (success, message, error) in
           if error == nil{
               if success {
                   UserDeafultData.referalToken  = nil
                   UserDeafultData.isLogInSocial = true
                   self.updateFirebaseToken()
                } else {
                    Utils.hideLoading(forTargetVC: self)
                   self.showAlert(message: message)
               }
           } else{
                Utils.hideLoading(forTargetVC: self)
               if error?.code == -1009{
                   
               }
               //self.showAlert(message: error?.domain)
           }
       }
   }
}

//Google SignIn
extension RegisterViewController {
   func googleLoginapi(googleToken : String){
       Utils.showLoading(forTargetVC: self)
       socialViewModel.googleLogin(accessToken : googleToken,type : 1, referralToken: UserDeafultData.referalToken ?? "") { (success, message, error) in
           Utils.hideLoading(forTargetVC: self)
           if error == nil{
               if success{
                   UserDeafultData.referalToken  = nil
                   UserDeafultData.isLogInSocial = true
                   NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
                   self.updateFirebaseToken()
               } else {
                   self.showAlert(message: message)
               }
           }else{
               if error?.code == -1009{
               }
               //self.showAlert(message: error?.domain)
           }
       }
   }

}

//initial setup instagram
extension RegisterViewController {
   func instgramlogin() {
       instagramLogin = InstagramLoginViewController(clientId: INSTAGRAM_IDS.INSTAGRAM_CLIENT_ID, redirectUri: INSTAGRAM_IDS.INSTAGRAM_REDIRECT_URI)
       instagramLogin.delegate = self
       instagramLogin.navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .stop, target: self, action: #selector(dismissLoginViewController))
       instagramLogin.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .refresh, target: self, action: #selector(refreshPage))
       present(UINavigationController(rootViewController: instagramLogin), animated: true)
   }
   
   @objc func dismissLoginViewController() {
          instagramLogin.dismiss(animated: true)
      }

      @objc func refreshPage() {
          instagramLogin.reloadPage()
      }

}


//Instagram Login
extension RegisterViewController {
   func instagramLoginApi(token : String){
       Utils.showLoading(forTargetVC: self)
       socialViewModel.instagramLogin(accessToken : token,type : 1, referralToken: UserDeafultData.referalToken ?? "") {[weak self] (success, message, error) in
           Utils.hideLoading(forTargetVC: self)
            guard let _self = self else {return}
           if error == nil{
               if success{
                   UserDeafultData.referalToken  = nil
                   UserDeafultData.isLogInSocial = true
                  if UserDeafultData.userEmail == "" {
                       let storyboard = AppStoryboard.UserAuthentication.instance
                       let VC = storyboard.instantiateViewController(withIdentifier: "VerifyEmailVC") as! VerifyEmailVC
                   _self.navigationController?.pushViewController(VC, animated: true)
                  } else {
                   _self.updateFirebaseToken()
                  }
                   //
               }else{
                   _self.showAlert(message: message)
               }
           }else{
               if error?.code == -1009{
                   
               }
               //self.showAlert(message: error?.domain)
           }
       }
   }
}

// MARK: - InstagramLoginViewControllerDelegate
extension RegisterViewController: InstagramLoginViewControllerDelegate {

   func instagramLoginDidFinish(accessToken: String?, error: InstagramError?) {
       dismissLoginViewController()
       if accessToken != nil {
           instagramLoginApi(token : accessToken ?? "")
       } else {
           self.showAlert(message: error.debugDescription)
       }
   }
}



//Firebase
extension RegisterViewController {
   func updateFirebaseToken(){
       
       Utils.showLoading(forTargetVC: self)
       socialViewModel.updateFirebaseToken(deviceToken: UserDeafultData.firebaseToken ?? "", deviceOs: 2, userType: "1") { (success, message, error) in
           Utils.hideLoading(forTargetVC: self)
           if error == nil{
               if success {
                   self.presentingViewController?.dismiss(animated: true, completion: nil)
                  // self.navigationController?.popViewController(animated: true)
                   NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
                   if let appDelegate = UIApplication.shared.delegate as?AppDelegate{
                       appDelegate.setMainRootView()
                   }
                } else {
                   self.showAlert(message: message)
               }
           } else {
               self.showAlert(message: message)
           }
       }
   }
}


//MARK:- Apple_Login_Delegate_Methods
extension RegisterViewController: ASAuthorizationControllerDelegate {
   
   @available(iOS 13.0, *)
   func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
       guard authorization.credential is ASAuthorizationAppleIDCredential else {
           return
       }
       
       if let userData = authorization.credential as? ASAuthorizationAppleIDCredential {
           
           if let authordata = userData.authorizationCode,
               let identityTokenString = String(data: authordata, encoding: .utf8) {
               print("AuthorizationCode \(identityTokenString)")
           }
           
           let userInfo = userData.user
           print("userInfo \(userInfo)")
           
           if let identityTokenData = userData.identityToken,
               let identityTokenString = String(data: identityTokenData, encoding: .utf8) {
               print("Identity Token \(identityTokenString)")
               appleSignInApi(token : identityTokenString)
               //viewModel.appleSignin(token : identityTokenString)
           }
       }
   }
   @available(iOS 13.0, *)
   func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
       print("AppleID Credential failed with error:\(ASAuthorizationError.Code.unknown)")
   }
}

extension RegisterViewController {
   @objc private func handleLogInWithAppleIDButtonPress() {
       if #available(iOS 13.0, *) {
           let appleIDProvider = ASAuthorizationAppleIDProvider()
           let request = appleIDProvider.createRequest()
           request.requestedScopes = [.fullName, .email]
           
           let authorizationController = ASAuthorizationController(authorizationRequests: [request])
           authorizationController.delegate = self
           authorizationController.presentationContextProvider = self
           authorizationController.performRequests()
       }
   }

}

extension RegisterViewController : ASAuthorizationControllerPresentationContextProviding {
   @available(iOS 13.0, *)
   func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
       return self.view.window!
   }
}

extension RegisterViewController: UpdateTableviewDelegate {
    func tableviewReload() {
        DispatchQueue.main.async {
            self.tableHeight.constant = self.tableView.contentSize.height
            self.view.layoutIfNeeded()
            self.view.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.tableView.layoutSubviews()
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
        }
    }
}
