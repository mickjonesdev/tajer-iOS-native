//
//  SocialLoginVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/4/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import GoogleSignIn
import FBSDKLoginKit
import FBSDKCoreKit
import Alamofire
import InstagramLogin
import AuthenticationServices

class SocialLoginVC: BaseVC,UITextViewDelegate {
    
    @IBOutlet weak var headerLblTxt: UILabel!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var stackViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var facebokBtn: MSBButton!
    @IBOutlet weak var googleBtn: MSBButton!
    @IBOutlet weak var instgramBtn: MSBButton!
    @IBOutlet weak var btnLoginWithPhone: MSBButton!
    @IBOutlet weak var btnLoginWithEmail: MSBButton!
    @IBOutlet weak var btnAppleLogin: MSBButton!
    @IBOutlet weak var lblHaveAnAccount: UILabel!
    @IBOutlet weak var btnForgotPassword: MSBButton!
    @IBOutlet weak var btnRegisterNow: MSBButton!
    
    //MARK:- Variables
    var instagramLogin : InstagramLoginViewController!
    
    lazy private var viewModel = { return UserVM() }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
//    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?)
//    {
//        let touch = touches.first
//        if touch?.view != self.containerView
//        { self.dismiss(animated: true, completion: nil) }
//    }
    
    private func setupUI(){
        headerLblTxt.attributedText = "app_signin_to_your_yokart_account".localized.toAttributedString().addForgroundColor(.userAunteticationPageColor).setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!)
        lblHaveAnAccount.attributedText = "app_alerady_have_account".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.userAunteticationPageColor)
        
        let btnAttributes : [NSAttributedString.Key: Any] = [
            NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!,
            NSAttributedString.Key.foregroundColor: UIColor.appThemeNavigationColor,
            NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue
         ]
       
        btnRegisterNow.setAttributedTitle(NSMutableAttributedString(
            string: "app_register_now".localized, attributes: btnAttributes).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
        btnForgotPassword.setAttributedTitle(NSMutableAttributedString(
            string: "app_forgot_pass".localized, attributes: btnAttributes).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
        
        btnLoginWithEmail.setTitleColor(.black, for: .normal)
        btnLoginWithEmail.setTitle("app_signin_with_email".localized, for: .normal)
        btnLoginWithEmail.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        btnLoginWithEmail.setImage(UIImage(named: "email_icon"), for: .normal)
        btnLoginWithEmail.moveImageLeftTextCenter()

        btnLoginWithPhone.setTitleColor(.black, for: .normal)
        btnLoginWithPhone.setTitle("app_signin_with_phone".localized, for: .normal)
        btnLoginWithPhone.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        btnLoginWithPhone.setImage(UIImage(named: "phone_icon"), for: .normal)
        btnLoginWithPhone.moveImageLeftTextCenter()
        
        facebokBtn.setTitleColor(.black, for: .normal)
        facebokBtn.setTitle("app_signin_with_facebook".localized, for: .normal)
        facebokBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        facebokBtn.setImage(UIImage(named: "facebook_btn"), for: .normal)
        facebokBtn.moveImageLeftTextCenter()

        googleBtn.setTitleColor(.black, for: .normal)
        googleBtn.setTitle("app_signin_with_google".localized, for: .normal)
        googleBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        googleBtn.setImage(UIImage(named: "google_btn"), for: .normal)
        googleBtn.moveImageLeftTextCenter()
        
        instgramBtn.setTitleColor(.black, for: .normal)
        instgramBtn.setTitle("app_signin_with_instagram".localized, for: .normal)
        instgramBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        instgramBtn.setImage(UIImage(named: "instagram_btn"), for: .normal)
        instgramBtn.moveImageLeftTextCenter()
        
        btnAppleLogin.setTitleColor(.black, for: .normal)
        btnAppleLogin.setTitle("app_signin_with_apple".localized, for: .normal)
        btnAppleLogin.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        btnAppleLogin.setImage(UIImage(named: "apple_icon"), for: .normal)
        btnAppleLogin.moveImageLeftTextCenter()
        btnAppleLogin.addTarget(self, action: #selector(handleLogInWithAppleIDButtonPress), for: .touchUpInside)
        
     
        backBtn.setImage(UIImage(named: "back"), for: .normal)
        let pulginModel = UserDeafultData.socialEnablePulgins
        
        if pulginModel?.googleLogin == "0" {
            googleBtn.isHidden = true
            
        }
        if pulginModel?.facebookLogin == "0" {
            facebokBtn.isHidden = true
            
        }
        if pulginModel?.instagramLogin == "0" {
            instgramBtn.isHidden = true
        }
        
        if pulginModel?.appleLogin == "0" {
            btnAppleLogin.isHidden = true
        }
        
        if pulginModel?.instagramLogin == "0" && pulginModel?.instagramLogin == "0" && pulginModel?.googleLogin == "0" {
            btnAppleLogin.isHidden = true
        }
        
        if UserDeafultData.isLoginWithMobileEnable == "0" {
            btnLoginWithPhone.isHidden = true
        }
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        let isRTL = UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue

        // Set semantic content attribute for the entire view
        self.view.semanticContentAttribute = isRTL ? .forceRightToLeft : .forceLeftToRight

        // Update button alignment
        updateButtonAlignment(for: googleBtn, isRTL: isRTL)
        updateButtonAlignment(for: btnAppleLogin, isRTL: isRTL)
        updateButtonAlignment(for: btnLoginWithEmail, isRTL: isRTL)

        // Ensure label alignment is correct
        lblHaveAnAccount.textAlignment = isRTL ? .right : .left
    }

    func updateButtonAlignment(for button: UIButton, isRTL: Bool) {
        button.semanticContentAttribute = isRTL ? .forceRightToLeft : .forceLeftToRight
        button.contentHorizontalAlignment = isRTL ? .right : .left  // LTR → Left aligned, RTL → Right aligned

        let spacing: CGFloat = 8  // Space between icon and text
        let textShift: CGFloat = isRTL ? -5 : 80  // Shift text slightly for correct alignment

        button.imageView?.contentMode = .scaleAspectFit
        button.clipsToBounds = false
        button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 16, bottom: 8, right: 16)

        if isRTL {
            button.imageEdgeInsets = UIEdgeInsets(top: 0, left: spacing, bottom: 0, right: -spacing)
            button.titleEdgeInsets = UIEdgeInsets(top: 0, left: textShift, bottom: 0, right: spacing + 5)
        } else {
            button.imageEdgeInsets = UIEdgeInsets(top: 0, left: -spacing, bottom: 0, right: spacing)
            button.titleEdgeInsets = UIEdgeInsets(top: 0, left: spacing + 5, bottom: 0, right: textShift)
        }
    }


    func instgramlogin() {
        instagramLogin = InstagramLoginViewController(clientId: INSTAGRAM_IDS.INSTAGRAM_CLIENT_ID, redirectUri: INSTAGRAM_IDS.INSTAGRAM_REDIRECT_URI)
        instagramLogin.delegate = self
        instagramLogin.navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .stop, target: self, action: #selector(dismissLoginViewController))
        instagramLogin.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .refresh, target: self, action: #selector(refreshPage))
        present(UINavigationController(rootViewController: instagramLogin), animated: true)
    }
    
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
    
    @objc func dismissLoginViewController() {
           instagramLogin.dismiss(animated: true)
       }

       @objc func refreshPage() {
           instagramLogin.reloadPage()
       }
    
    @IBAction func faceBookLoginBtn(_ sender: Any) {
        if Reachability.isConnectedToNetwork(){
           facebookLogin()
        }
        else{
            self.showAlert(message: "app_internet_connection".localized)
        }
    }
    
   @IBAction func googleLoginBtn(_ sender: Any) {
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
    
    //MARK:- Instagram Login
    @IBAction func twitterLoginBtn(_ sender: Any) {
        instgramlogin()
    }
    
    @IBAction func btnLoginWithPhone(_ sender: Any) {
        if let vc = self.navigationController?.hasViewController(ofKind: LoginVC.self) as? LoginVC {
            if UserDeafultData.isLoginWithMobileEnable == "1" {
                vc.isLoginwithPhone = 1
                vc.isChooseLoginByMobile = false
                vc.isComingfromCatPage = false
                vc.isChooseLoginByMobile = true
            }
            self.navigationController?.popToViewController(vc, animated: true)
        }else {
            
            
            
            
            self.openLoginVCS(loginWithMobile: true)
        }
    }
    
    func openLoginVCS(loginWithMobile: Bool = false,isComingfromCatPage: Bool = false, hidesBottomBarWhenPushed: Bool = false) {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        loginVC.isComingfromCatPage = isComingfromCatPage
        loginVC.isChooseLoginByMobile = loginWithMobile
        loginVC.comeFromAllLogin = true
        loginVC.isChooseLoginByMobile = true
        loginVC.hidesBottomBarWhenPushed = hidesBottomBarWhenPushed
        
        self.navigationController?.pushViewController(loginVC, animated: true)
    }
    
    @IBAction func btnLoginWithEmail(_ sender: Any) {
        if let vc = self.navigationController?.hasViewController(ofKind: LoginVC.self) as? LoginVC {
            if UserDeafultData.isLoginWithMobileEnable == "1" {
                vc.isLoginwithPhone = 1
                vc.isChooseLoginByMobile = true
                vc.isComingfromCatPage = true
                vc.isChooseLoginByMobile = false
            }
            self.navigationController?.popToViewController(vc, animated: true)
        }else {
            self.openLoginVC()
        }
    }
    
    @IBAction func btnRegisterNow(_ sender: Any) {
        self.openRegisterView()
    }
    
    @IBAction func btnForgotPassword(_ sender: Any) {
        self.openForgotPasswordVC()
    }
    
    @IBAction func backBtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}


//MARK:- Apple_Login_Delegate_Methods
extension SocialLoginVC: ASAuthorizationControllerDelegate {
    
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

extension SocialLoginVC : ASAuthorizationControllerPresentationContextProviding {
    @available(iOS 13.0, *)
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return self.view.window!
    }
}

// MARK:- Facebook Integration Method
extension SocialLoginVC {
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
}

// MARK: - InstagramLoginViewControllerDelegate
extension SocialLoginVC: InstagramLoginViewControllerDelegate {

    func instagramLoginDidFinish(accessToken: String?, error: InstagramError?) {
        dismissLoginViewController()
        if accessToken != nil {
            instagramLoginApi(token : accessToken ?? "")
        } else {
            self.showAlert(message: error.debugDescription)
        }
    }
}

//MARK:- Social Integration Api Methods
extension SocialLoginVC {
    
    func googleLoginapi(googleToken : String){
        Utils.showLoading(forTargetVC: self)
        viewModel.googleLogin(accessToken : googleToken,type : 1, referralToken: UserDeafultData.referalToken ?? "") { (success, message, error) in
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
    
    func appleSignInApi(token : String){
        Utils.showLoading(forTargetVC: self)
        viewModel.appleSigIn(id_token: token, type: 1,referralToken: UserDeafultData.referalToken ?? "") { (success, message, error) in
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
        
    func facebookLoginApi(token : String){
        Utils.showLoading(forTargetVC: self)
        viewModel.facebookLogin(accessToken : token,type : 1, referralToken: UserDeafultData.referalToken ?? "") { (success, message, error) in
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
    
    func instagramLoginApi(token : String){
        Utils.showLoading(forTargetVC: self)
        viewModel.instagramLogin(accessToken : token,type : 1, referralToken: UserDeafultData.referalToken ?? "") {[weak self] (success, message, error) in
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
        
    func updateFirebaseToken(){
        
        Utils.showLoading(forTargetVC: self)
        viewModel.updateFirebaseToken(deviceToken: UserDeafultData.firebaseToken ?? "", deviceOs: 2, userType: "1") { (success, message, error) in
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

