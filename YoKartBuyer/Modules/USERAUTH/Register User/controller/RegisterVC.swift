//
//  RegisterVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 05/05/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit
import SKCountryPicker
import FirebaseAnalytics
import AuthenticationServices
import IQKeyboardManagerSwift
import GoogleSignIn
import FBSDKLoginKit
import FBSDKCoreKit
import InstagramLogin


class RegisterVC: BaseVC {
//    //Header
//    @IBOutlet weak var backBtn: UIButton!
//    @IBOutlet weak var headerLbl: UILabel!
//    @IBOutlet weak var subHeaderLbl: UILabel!
//    //Phone
//    @IBOutlet weak var countryCodeLbl: UILabel!
//    @IBOutlet weak var countryImage: UIImageView!
//    @IBOutlet weak var phoneStack: UIStackView!
//    @IBOutlet weak var phoneView: MSBView!
//    @IBOutlet weak var phoneValidationBtn: MSBButton!
//    @IBOutlet weak var phoneTF: UITextField!
//    @IBOutlet weak var phoneAlertLbl: UILabel!
//    //Title
//    @IBOutlet weak var phoneTitle: UILabel!
//    @IBOutlet weak var nameTitle: UILabel!
//    @IBOutlet weak var usernameTitle: UILabel!
//    @IBOutlet weak var emailTitle: UILabel!
//    @IBOutlet weak var passwordTitle: UILabel!
//    @IBOutlet weak var confirmPasswordTitle: UILabel!
//    //Email
//    @IBOutlet weak var emailStack: UIStackView!
//    @IBOutlet weak var emailView: MSBView!
//    @IBOutlet weak var emailValidationBtn: MSBButton!
//    @IBOutlet weak var emailTF: UITextField!
//    @IBOutlet weak var emailAlertLbl: UILabel!
//    //Username
//    @IBOutlet weak var usernameStack: UIStackView!
//    @IBOutlet weak var usernameView: MSBView!
//    @IBOutlet weak var usernameValidationBtn: MSBButton!
//    @IBOutlet weak var usernameTF: UITextField!
//    @IBOutlet weak var usernameAlertLbl: UILabel!
//    //password
//    @IBOutlet weak var passwordStack: UIStackView!
//    @IBOutlet weak var passwordView: MSBView!
//    @IBOutlet weak var passwordValidationBtn: MSBButton!
//    @IBOutlet weak var passwordTF: UITextField!
//    @IBOutlet weak var passwordAlertLbl: UILabel!
//    //confirm password
//    @IBOutlet weak var confirmPasswordStack: UIStackView!
//    @IBOutlet weak var confirmPasswordView: MSBView!
//    @IBOutlet weak var confirmPasswordValidationBtn: MSBButton!
//    @IBOutlet weak var confirmPasswordTF: UITextField!
//    @IBOutlet weak var confirmPasswordAlertLbl: UILabel!
//
//    @IBOutlet weak var createAnAccountBtn: MSBButton!
//    
//    //sign in buttons
//    @IBOutlet weak var googleBtn: MSBButton!
//    @IBOutlet weak var appleBtn: MSBButton!
//    @IBOutlet weak var fbBtn: MSBButton!
//    @IBOutlet weak var instaBtn: MSBButton!
//    
//    @IBOutlet weak var orLbl: UILabel!
//    @IBOutlet weak var loginWithLbl: UILabel!
//    
//    // already have account login
//    @IBOutlet weak var alreadyHaveAccountLbl: UILabel!
//    @IBOutlet weak var loginLbl: UILabel!
//    @IBOutlet weak var alreadyAccountLoginBtn: UIButton!
//    
//    //countryPicker Button
//    @IBOutlet weak var countryPickerBtn: UIButton!
//    
//    //MARK: Variables
//    lazy private var socialViewModel = { return UserVM() }()
//    lazy var viewModel : RegisterViewModel = {
//        return RegisterViewModel(delegateVC: self, delegate: self)
//    }()
//    var instagramLogin : InstagramLoginViewController!
//
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupUI()
//        // Do any additional setup after loading the view.
//    }
//    
//    private func setupUI() {
//        headerLbl.text = "app_welcome_to_yokart".localized
//        headerLbl.font =  UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 19.0)
//        subHeaderLbl.attributedText = "app_it's_great_to_see_you_again".localized.toAttributedString().addForgroundColor(UIColor.gray)
//        subHeaderLbl.font =  UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)
//        
//        createAnAccountBtn.setAttributedTitle("app_create_an_account".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.white), for: .normal)
//
//        //email setup
//        self.emailTF.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
//        self.emailTF.delegate = self
//        self.emailTF.text = ""
//        self.emailTF.textColor = .userAunteticationPageColor
//        self.emailTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)),for: .editingChanged)
//
//        //password setup
//        self.passwordTF.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
//        self.passwordTF.delegate = self
//        self.passwordTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
//                                           for: .editingChanged)
//        self.passwordTF.textColor = .userAunteticationPageColor
//
//        //phone setup
//        self.phoneTF.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
//        phoneTF.delegate = self
////        phoneTxtView.txtFldPhone.label.text = LoginFields.phone.title
//        phoneTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
//                                           for: .editingChanged)
//
//        
//        //title setup
//        phoneTitle.attributedText = LoginFields.phone.title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
//        emailTitle.attributedText = LoginFields.username.title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
//        passwordTitle.attributedText = LoginFields.password.title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
//
//        
//        
//        initialAlertSetup()
//        setupCountryPicker()
//        setupLoginType()
//        setupSocialLogin()
//        backBtn.setImage(UIImage(named: "back")?.imageFlippedForRightToLeftLayoutDirection(), for: .normal)
//        createAnAccountBtn.backgroundColor = UIColor.buttonbagroundColor
//        createAnAccountBtn.setTitleColor(UIColor.white, for: .normal)
//        let pulginModel = UserDeafultData.socialEnablePulgins
//
//        if pulginModel?.googleLogin != "1" {
//            googleBtn.isHidden = true
//        }
//        if pulginModel?.appleLogin != "1" {
//            appleBtn.isHidden = true
//        }
//        
//        //placeholder setup
//        emailTF.placeholder = "app_please_enter_your_email_address".localized
//        passwordTF.placeholder = "app_please_enter_your_password".localized
//        phoneTF.placeholder = "app_please_enter_phone_number".localized
//        self.emailTF.textAlignment = .left
//
//        
//        orLbl.attributedText = "app_or".localized.toAttributedString()
//        orLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13)
//        loginWithLbl.attributedText = "app_login_with".localized.toAttributedString()
//        loginWithLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13)
//        alreadyHaveAccountLbl.attributedText = "app_dont_have_an_account?".localized.toAttributedString()
//        alreadyHaveAccountLbl.font = UIFont.appFont(.NunitoSansRegular, size: 12)
//        loginLbl.attributedText = "app_join".localized.toAttributedString().addUnderline()
//        loginLbl.font = UIFont.appFont(.NunitoSansMedium, size: 13)
//
//    }
//    
//    private func setupLoginType() {
//        if UserDeafultData.isLoginWithMobileEnable != "1" {
//            self.btnContinueWithPhone.isHidden = true
//        } else {
//            self.btnContinueWithPhone.isHidden = false
//        }
//        self.btnContinueWithPhone.backgroundColor = UIColor.systemGray6
//        if isChooseLoginByMobile == false {
//            phoneStack.isHidden = true
//            emailStack.isHidden = false
//            passwordStack.isHidden = false
//            forgotStack.isHidden = false
//
//            self.btnContinueWithPhone.setAttributedTitle("app_continue_with_phone_number".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
//                
//        } else {
////            btnForgotPassword.isHidden = true
//            phoneStack.isHidden = false
//            emailStack.isHidden = true
//            passwordStack.isHidden = true
//            forgotStack.isHidden = true
//            
//            viewModel.controller.loginModel.isPhoneSelected = true
//            self.btnContinueWithPhone.setAttributedTitle("app_continue_with_email_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
//                
//            updateDialCode()
//        }
//
//    }
//    
//    private func setupSocialLogin() {
//        let pulginModel = UserDeafultData.socialEnablePulgins
//        if pulginModel?.googleLogin == "0" {
//            googleBtn.isHidden = true
//        }
//        if pulginModel?.facebookLogin == "0" {
//            fbBtn.isHidden = true
//        }
//        if pulginModel?.instagramLogin == "0" {
//            instaBtn.isHidden = true
//        }
//        
//        if pulginModel?.appleLogin == "0" {
//            appleBtn.isHidden = true
//        }
//        if pulginModel?.instagramLogin == "0" && pulginModel?.instagramLogin == "0" && pulginModel?.googleLogin == "0" {
//            appleBtn.isHidden = true
//        }
//    }
//    
//    private func initialAlertSetup() {
//        phoneAlertLbl.isHidden = true
//        emailAlertLbl.isHidden = true
//        passwordAlertLbl.isHidden = true
//        phoneValidationBtn.isHidden = true
//        emailValidationBtn.isHidden = true
//        passwordValidationBtn.isHidden = true
//    }
//    
//    private func setupCountryPicker() {
//        // Set Country Code
//        let locale = Locale.current
//        let code = locale.region?.identifier
//        // Check if the selected country code is Israel (IL)
//        let filteredCode = (code == "IL") ? "IN" : code // Default to "IN" if "IL" (Israel) is selected
//        let country = Country(countryCode: filteredCode ?? "IN")
//        self.countryCodeLbl.text = country.dialingCode
//        self.countryImage.image = country.flag
//        // If country is Israel, reset flag and code
//        if code == "IL" {
//            self.countryCodeLbl.text = "" // Remove country code
//            self.countryImage.image = nil // Remove flag image
//        }
//        updateDialCode(country: country)
//    }
//
//    private func updateDialCode(country: Country) {
//        if country.countryCode == "IL" {
//              // Avoid setting Israel details (can default to another country like India)
//              let defaultCountry = Country(countryCode: "IN") // Set India as default
//              if viewModel.controller.loginModel.isPhoneSelected {
//                  viewModel.controller.loginModel.countryCode = defaultCountry.dialingCode ?? "+91"
//                  viewModel.controller.loginModel.dialCode = "\(defaultCountry.dialingCode ?? "+91")-\(defaultCountry.countryCode.lowercased())"
//              }
//              return
//          }
//          
//          // Normal country selection
//          if viewModel.controller.loginModel.isPhoneSelected {
//              viewModel.controller.loginModel.countryCode = country.dialingCode ?? "+91"
//              viewModel.controller.loginModel.dialCode = "\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())"
//          }
//      }
//
//    
//    @IBAction func createAnAccountBtnAct(_ sender: UIButton) {
//        
//    }
//    
//    
//    @IBAction func goggleSignInBtn(_ sender: UIButton) {
//        if Reachability.isConnectedToNetwork(){
//            GIDSignIn.sharedInstance.signOut()
//            let signInConfig = GIDConfiguration.init(clientID: GOOGLE_SIGNIN_CLIENT_ID)
//            GIDSignIn.sharedInstance.signIn(with: signInConfig, presenting: self) { user, error in
//                guard error == nil else { return }
//
//                // If sign in succeeded, display the app's main content View.
//                let token = user!.authentication.accessToken
//                self.googleLoginapi(googleToken: token)
//              }
//        }
//        else{
//            self.showAlert(message: "app_internet_connection".localized)
//        }
//    }
//    
//    @IBAction func appleSignInBtn(_ sender: UIButton) {
//        handleLogInWithAppleIDButtonPress()
//    }
//    
//    @IBAction func fbSignInBtn(_ sender: UIButton) {
//        
//    }
//    
//    @IBAction func instaSignInBtn(_ sender: UIButton) {
//        
//    }
//
//    
//    @IBAction func alreadyAccountLoginBtnAct(_ sender: UIButton) {
//        self.openRegisterView()
//    }
}


 //MARK:- Facebook Integration Method
//extension RegisterVC {
//    func facebookLogin() {
//        let fbLoginManager : LoginManager = LoginManager()
//        fbLoginManager.logOut()
//        fbLoginManager.logIn(permissions: ["email", "public_profile"],from: self) { (loginResult, error) in
//            if let error = error {
//                print(error)
//            } else if let _ = loginResult {
//                if loginResult!.isCancelled {
//                } else {
//                    self.facebookLoginApi(token : loginResult!.token?.tokenString ?? "")
//                }
//            }
//        }
//    }
//    
//    func facebookLoginApi(token : String){
//        Utils.showLoading(forTargetVC: self)
//        socialViewModel.facebookLogin(accessToken : token,type : 1, referralToken: UserDeafultData.referalToken ?? "") { (success, message, error) in
//            Utils.hideLoading(forTargetVC: self)
//            if error == nil{
//                if success{
//                    UserDeafultData.isLogInSocial = true
//                    if UserDeafultData.userEmail == "" {
//                         let storyboard = AppStoryboard.UserAuthentication.instance
//                        let VC = storyboard.instantiateViewController(withIdentifier: "ConfigureDetailsVC") as! ConfigureDetailsVC
//                         self.navigationController?.pushViewController(VC, animated: true)
//                    } else {
//                     NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
//                     self.updateFirebaseToken()
//                    }
//                }else{
//                    self.showAlert(message: message)
//                }
//            }else{
//                if error?.code == -1009{
//                    
//                }
//                //self.showAlert(message: error?.domain)
//            }
//        }
//    }
//}
//
////Apple Login
//extension RegisterVC {
//    func appleSignInApi(token : String){
//        Utils.showLoading(forTargetVC: self)
//        socialViewModel.appleSigIn(id_token: token, type: 1,referralToken: UserDeafultData.referalToken ?? "") { (success, message, error) in
//            if error == nil{
//                if success {
//                    UserDeafultData.referalToken  = nil
//                    UserDeafultData.isLogInSocial = true
//                    self.updateFirebaseToken()
//                 } else {
//                     Utils.hideLoading(forTargetVC: self)
//                    self.showAlert(message: message)
//                }
//            } else{
//                 Utils.hideLoading(forTargetVC: self)
//                if error?.code == -1009{
//                    
//                }
//                //self.showAlert(message: error?.domain)
//            }
//        }
//    }
//}
//
////Google SignIn
//extension RegisterVC {
//    func googleLoginapi(googleToken : String){
//        Utils.showLoading(forTargetVC: self)
//        socialViewModel.googleLogin(accessToken : googleToken,type : 1, referralToken: UserDeafultData.referalToken ?? "") { (success, message, error) in
//            Utils.hideLoading(forTargetVC: self)
//            if error == nil{
//                if success{
//                    UserDeafultData.referalToken  = nil
//                    UserDeafultData.isLogInSocial = true
//                    NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
//                    self.updateFirebaseToken()
//                } else {
//                    self.showAlert(message: message)
//                }
//            }else{
//                if error?.code == -1009{
//                }
//                //self.showAlert(message: error?.domain)
//            }
//        }
//    }
//
//}
//
////initial setup instagram
//extension RegisterVC {
//    func instgramlogin() {
//        instagramLogin = InstagramLoginViewController(clientId: INSTAGRAM_IDS.INSTAGRAM_CLIENT_ID, redirectUri: INSTAGRAM_IDS.INSTAGRAM_REDIRECT_URI)
//        instagramLogin.delegate = self
//        instagramLogin.navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .stop, target: self, action: #selector(dismissLoginViewController))
//        instagramLogin.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .refresh, target: self, action: #selector(refreshPage))
//        present(UINavigationController(rootViewController: instagramLogin), animated: true)
//    }
//    
//    @objc func dismissLoginViewController() {
//           instagramLogin.dismiss(animated: true)
//       }
//
//       @objc func refreshPage() {
//           instagramLogin.reloadPage()
//       }
//
//}
//
//
////Instagram Login
//extension RegisterVC {
//    func instagramLoginApi(token : String){
//        Utils.showLoading(forTargetVC: self)
//        socialViewModel.instagramLogin(accessToken : token,type : 1, referralToken: UserDeafultData.referalToken ?? "") {[weak self] (success, message, error) in
//            Utils.hideLoading(forTargetVC: self)
//             guard let _self = self else {return}
//            if error == nil{
//                if success{
//                    UserDeafultData.referalToken  = nil
//                    UserDeafultData.isLogInSocial = true
//                   if UserDeafultData.userEmail == "" {
//                        let storyboard = AppStoryboard.UserAuthentication.instance
//                        let VC = storyboard.instantiateViewController(withIdentifier: "VerifyEmailVC") as! VerifyEmailVC
//                    _self.navigationController?.pushViewController(VC, animated: true)
//                   } else {
//                    _self.updateFirebaseToken()
//                   }
//                    //
//                }else{
//                    _self.showAlert(message: message)
//                }
//            }else{
//                if error?.code == -1009{
//                    
//                }
//                //self.showAlert(message: error?.domain)
//            }
//        }
//    }
//}
//
//// MARK: - InstagramLoginViewControllerDelegate
//extension RegisterVC: InstagramLoginViewControllerDelegate {
//
//    func instagramLoginDidFinish(accessToken: String?, error: InstagramError?) {
//        dismissLoginViewController()
//        if accessToken != nil {
//            instagramLoginApi(token : accessToken ?? "")
//        } else {
//            self.showAlert(message: error.debugDescription)
//        }
//    }
//}
//
//
//
////Firebase
//extension RegisterVC {
//    func updateFirebaseToken(){
//        
//        Utils.showLoading(forTargetVC: self)
//        socialViewModel.updateFirebaseToken(deviceToken: UserDeafultData.firebaseToken ?? "", deviceOs: 2, userType: "1") { (success, message, error) in
//            Utils.hideLoading(forTargetVC: self)
//            if error == nil{
//                if success {
//                    self.presentingViewController?.dismiss(animated: true, completion: nil)
//                   // self.navigationController?.popViewController(animated: true)
//                    NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
//                    if let appDelegate = UIApplication.shared.delegate as?AppDelegate{
//                        appDelegate.setMainRootView()
//                    }
//                 } else {
//                    self.showAlert(message: message)
//                }
//            } else {
//                self.showAlert(message: message)
//            }
//        }
//    }
//}
//
//
////MARK:- Apple_Login_Delegate_Methods
//extension RegisterVC: ASAuthorizationControllerDelegate {
//    
//    @available(iOS 13.0, *)
//    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
//        guard authorization.credential is ASAuthorizationAppleIDCredential else {
//            return
//        }
//        
//        if let userData = authorization.credential as? ASAuthorizationAppleIDCredential {
//            
//            if let authordata = userData.authorizationCode,
//                let identityTokenString = String(data: authordata, encoding: .utf8) {
//                print("AuthorizationCode \(identityTokenString)")
//            }
//            
//            let userInfo = userData.user
//            print("userInfo \(userInfo)")
//            
//            if let identityTokenData = userData.identityToken,
//                let identityTokenString = String(data: identityTokenData, encoding: .utf8) {
//                print("Identity Token \(identityTokenString)")
//                appleSignInApi(token : identityTokenString)
//                //viewModel.appleSignin(token : identityTokenString)
//            }
//        }
//    }
//    @available(iOS 13.0, *)
//    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
//        print("AppleID Credential failed with error:\(ASAuthorizationError.Code.unknown)")
//    }
//}
//
//extension RegisterVC {
//    @objc private func handleLogInWithAppleIDButtonPress() {
//        if #available(iOS 13.0, *) {
//            let appleIDProvider = ASAuthorizationAppleIDProvider()
//            let request = appleIDProvider.createRequest()
//            request.requestedScopes = [.fullName, .email]
//            
//            let authorizationController = ASAuthorizationController(authorizationRequests: [request])
//            authorizationController.delegate = self
//            authorizationController.presentationContextProvider = self
//            authorizationController.performRequests()
//        }
//    }
//
//}
//
//extension RegisterVC : ASAuthorizationControllerPresentationContextProviding {
//    @available(iOS 13.0, *)
//    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
//        return self.view.window!
//    }
//}
//
////MARK:- UITEXT_FIELD_DLEEGATE
//extension RegisterVC: UITextFieldDelegate {
//    @objc func textFieldDidChange(_ textField: UITextField) {
//        if textField == phoneTF {
//            phoneValidationBtn.isHidden = true
//            viewModel.registerFieldType[0].error = nil
//            viewModel.viewTextFieldPhone.error = nil
//            phoneAlertLbl.isHidden = true
//            phoneView.borderColor = .systemGray2
//            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .phone)
//            self.phoneAlertLbl.text = viewModel.viewTextFieldPhone.error?.localizedDescription
//        } else if textField == emailTF {
//            emailValidationBtn.isHidden = true
//            emailAlertLbl.isHidden = true
//            emailView.borderColor = .systemGray2
//            viewModel.viewTextFieldUserName.error = nil
//            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .username)
//            self.emailAlertLbl.text = viewModel.viewTextFieldUserName.error?.localizedDescription
//        } else if textField == passwordTF{
//            passwordAlertLbl.isHidden = true
//            passwordView.borderColor = .systemGray2
//            loginViewModel.viewTextFieldPassword.error = nil
//            loginViewModel.setupModelData(value: textField.text ?? "", txtFieldType: .password)
//            self.passwordAlertLbl.text = loginViewModel.viewTextFieldPassword.error?.localizedDescription
//            if let text = textField.text, text.count > 0 {
//                passwordValidationBtn.isHidden = false
//            } else {
//                passwordValidationBtn.isHidden = true
//            }
//
//        }
//    }
//    func textFieldDidBeginEditing(_ textField: UITextField) {
//        if textField == phoneTF {
//            phoneValidationBtn.isHidden = true
//            phoneAlertLbl.isHidden = true
//            phoneView.borderColor = .systemGray2
//            viewModel.viewTextFieldPhone.error = nil
//            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .phone)
//            self.phoneAlertLbl.text = viewModel.viewTextFieldPhone.error?.localizedDescription
//        } else if textField == emailTF {
//            emailValidationBtn.isHidden = true
//            emailAlertLbl.isHidden = true
//            emailView.borderColor = .systemGray2
//            viewModel.viewTextFieldUserName.error = nil
//            self.emailAlertLbl.text = viewModel.viewTextFieldUserName.error?.localizedDescription
//        } else if textField == passwordTF {
//            passwordAlertLbl.isHidden = true
//            passwordView.borderColor = .systemGray2
//            loginViewModel.viewTextFieldPassword.error = nil
//            self.passwordAlertLbl.text = loginViewModel.viewTextFieldPassword.error?.localizedDescription
//        }
//    }
//    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
//        if textField == emailTF{
//            textField.resignFirstResponder()
//            passwordTF.becomeFirstResponder()
//        }
//        if textField == passwordTF{
//            textField.resignFirstResponder()
//        }
//        return true
//    }
//    
//    func textFieldDidEndEditing(_ textField: UITextField) {
//        if textField == emailTF{
//            if emailTF.text != ""{
//               // viewModel.verifyEmail()
//            }
//        }
//    }
//}
