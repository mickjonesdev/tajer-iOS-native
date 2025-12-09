//
//  LoginVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 03/05/25.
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
import WebKit

protocol LoginSuccess {
    func loginSuccess()
}

class LoginVC: BaseVC {
    //Header
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var headerLbl: UILabel!
    @IBOutlet weak var subHeaderLbl: UILabel!
    //Phone
    @IBOutlet weak var countryCodeLbl: UILabel!
    @IBOutlet weak var countryImage: UIImageView!
    @IBOutlet weak var phoneStack: UIStackView!
    @IBOutlet weak var phoneView: MSBView!
    @IBOutlet weak var phoneValidationBtn: MSBButton!
    @IBOutlet weak var phoneTF: UITextField!
    @IBOutlet weak var phoneAlertLbl: UILabel!
    //Title
    @IBOutlet weak var phoneTitle: UILabel!
    @IBOutlet weak var emailTitle: UILabel!
    @IBOutlet weak var passwordTitle: UILabel!
    //Email
    @IBOutlet weak var emailStack: UIStackView!
    @IBOutlet weak var emailView: MSBView!
    @IBOutlet weak var emailValidationBtn: MSBButton!
    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var emailAlertLbl: UILabel!
    //Forgot
    @IBOutlet weak var forgotStack: UIStackView!
    @IBOutlet weak var forgotLbl: UILabel!
    @IBOutlet weak var resetLbl: UILabel!
    //Password
    @IBOutlet weak var passwordStack: UIStackView!
    @IBOutlet weak var passwordView: MSBView!
    @IBOutlet weak var passwordValidationBtn: MSBButton!
    @IBOutlet weak var passwordTF: UITextField!
    @IBOutlet weak var passwordAlertLbl: UILabel!
    //login buttion
    @IBOutlet weak var loginBtn: MSBButton!
    @IBOutlet weak var btnContinueWithPhone: MSBButton!
    //sign in buttons
    @IBOutlet weak var googleBtn: MSBButton!
    @IBOutlet weak var appleBtn: MSBButton!
    @IBOutlet weak var fbBtn: MSBButton!
    @IBOutlet weak var instaBtn: MSBButton!
    
    @IBOutlet weak var orLbl: UILabel!
    @IBOutlet weak var loginWithLbl: UILabel!
    
    @IBOutlet weak var dontHaveAccountLbl: UILabel!
    @IBOutlet weak var jpinLbl: UILabel!
    
    
    //forgot password and join button
    @IBOutlet weak var forgotPassBtn: UIButton!
    @IBOutlet weak var joinBtn: UIButton!
    
    @IBOutlet weak var countryPickerBtn: UIButton!
    
    
    //MARK: Variables
    lazy var viewModel : LoginViewModel = {
        return LoginViewModel(withDelegate: self, delegate: self)
    }()
    
    lazy private var socialViewModel = { return UserVM() }()

    lazy var loginViewModel : LoginWithEmailViewModel = {
        return LoginWithEmailViewModel(withDelegate: self, delegateVC: self)
    }()
    
    lazy private var loginManager = { return UserVM() }()
    var isChooseLoginByMobile = Bool()
    var selectedCountry: Country?
    var isLoginwithPhone = 0
    var isComingfromFavPage = false
    var isComingfromCatPage = false
    var comeFromAllLogin = false

    var instagramLogin : InstagramLoginViewController!
    var loginSuccessDelegate: LoginSuccess?
    var recaptchaToken = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        refreshView()
    }

    private func setupUI() {
        self.passwordTF.keyboardToolbar.doneBarButton.setTarget(self, action: #selector(doneButtonClicked))
        if isComingfromFavPage == true {
            navigationController?.navigationBar.isHidden = true
        }
        if isComingfromCatPage == true {
            navigationController?.navigationBar.isHidden = true
        }
        if comeFromAllLogin == true {
            navigationController?.navigationBar.isHidden = true
        }
        
        headerLbl.text = "app_welcome_to_yokart".localized
        headerLbl.font =  UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 19.0)
        subHeaderLbl.attributedText = "app_its_great_to_see_you_again".localized.toAttributedString().addForgroundColor(UIColor.gray)
        subHeaderLbl.font =  UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)

        
        loginBtn.setAttributedTitle("app_login".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 17.0)!).addForgroundColor(.white), for: .normal)

        //email setup
        self.emailTF.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        self.emailTF.delegate = self
        self.emailTF.text = ""
        self.emailTF.textColor = .userAunteticationPageColor
        self.emailTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)),for: .editingChanged)

        //password setup
        self.passwordTF.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        self.passwordTF.delegate = self
        self.passwordTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
                                           for: .editingChanged)
        self.passwordTF.textColor = .userAunteticationPageColor

        //phone setup
        self.phoneTF.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        phoneTF.delegate = self
//        phoneTxtView.txtFldPhone.label.text = LoginFields.phone.title
        phoneTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
                                           for: .editingChanged)

        
        //title setup
        phoneTitle.attributedText = LoginFields.phone.title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
        emailTitle.attributedText = LoginFields.username.title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
        passwordTitle.attributedText = LoginFields.password.title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)

        
        
        initialAlertSetup()
        setupCountryPicker()
        setupLoginType()
        setupSocialLogin()
        backBtn.setImage(UIImage(named: "back"), for: .normal)
        loginBtn.backgroundColor = UIColor.buttonbagroundColor
        loginBtn.setTitleColor(UIColor.white, for: .normal)
        let pulginModel = UserDeafultData.socialEnablePulgins

        if pulginModel?.googleLogin != "1" {
            googleBtn.isHidden = true
        }
        if pulginModel?.appleLogin != "1" {
            appleBtn.isHidden = true
        }
        
        //placeholder setup
        emailTF.placeholder = "app_please_enter_your_email_address".localized
        passwordTF.placeholder = "app_please_enter_your_password".localized
        phoneTF.placeholder = "app_please_enter_phone_number".localized
//        self.emailTF.textAlignment = .left
        
        resetLbl.attributedText = "app_reset_your_password".localized.toAttributedString().addUnderline()
        resetLbl.font = UIFont.appFont(.NunitoSansMedium, size: 13)
        forgotLbl.text = "app_forgot_password?".localized
        forgotLbl.font = UIFont.appFont(.NunitoSansRegular, size: 12)
        
        orLbl.attributedText = "app_or".localized.toAttributedString()
        orLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13)
        loginWithLbl.attributedText = "app_login_with".localized.toAttributedString()
        loginWithLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13)
        dontHaveAccountLbl.attributedText = "app_don_t_you_have_an_account".localized.toAttributedString()
        dontHaveAccountLbl.font = UIFont.appFont(.NunitoSansRegular, size: 12)
        jpinLbl.attributedText = "app_join".localized.toAttributedString().addUnderline()
        jpinLbl.font = UIFont.appFont(.NunitoSansMedium, size: 13)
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
    
    private func setupLoginType() {
        if UserDeafultData.isLoginWithMobileEnable != "1" {
            self.btnContinueWithPhone.isHidden = true
        } else {
            self.btnContinueWithPhone.isHidden = false
        }
        self.btnContinueWithPhone.backgroundColor = UIColor.systemGray6
        if isChooseLoginByMobile == false {
            phoneStack.isHidden = true
            emailStack.isHidden = false
            passwordStack.isHidden = false
            forgotStack.isHidden = false

            self.btnContinueWithPhone.setAttributedTitle("app_continue_with_phone_number".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
                
        } else {
//            btnForgotPassword.isHidden = true
            phoneStack.isHidden = false
            emailStack.isHidden = true
            passwordStack.isHidden = true
            forgotStack.isHidden = true
            
            viewModel.controller.loginModel.isPhoneSelected = true
            self.btnContinueWithPhone.setAttributedTitle("app_continue_with_email_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
                
            updateDialCode()
        }

    }
    
    private func initialAlertSetup() {
        phoneAlertLbl.isHidden = true
        emailAlertLbl.isHidden = true
        passwordAlertLbl.isHidden = true
        phoneValidationBtn.isHidden = true
        emailValidationBtn.isHidden = true
        passwordValidationBtn.isHidden = true
    }
    
    private func setupCountryPicker() {
        // Set Country Code
        let locale = Locale.current
        let code = locale.region?.identifier
        // Check if the selected country code is Israel (IL)
        let filteredCode = (code == "IL") ? "IN" : code // Default to "IN" if "IL" (Israel) is selected
        let country = Country(countryCode: filteredCode ?? "IN")
        self.countryCodeLbl.text = country.dialingCode
        self.countryImage.image = country.flag
        // If country is Israel, reset flag and code
        if code == "IL" {
            self.countryCodeLbl.text = "" // Remove country code
            self.countryImage.image = nil // Remove flag image
        }
        updateDialCode(country: country)
    }
    
    
    @IBAction func backBtnAct(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func countryBtnAct(_ sender: UIButton) {
        CountryPickerWithSectionViewController.presentController(on: self) { country in
            print("Selected Country: \(country.countryName)")
//            self.countryPickerBtn.setTitle(country.countryName, for: .normal)
            self.countryCodeLbl.text = country.dialingCode
            self.countryImage.image = country.flag
            self.updateDialCode(country: country)
        }
    }
    
    @IBAction func eyeBtnAct(_ sender: UIButton) {
        passwordTF.isSecureTextEntry.toggle()
        let imageName = passwordTF.isSecureTextEntry ? "eyeCross" : "eye"
        sender.setImage(UIImage(named: imageName), for: .normal)
    }
    
    @IBAction func forgotPassBtnAct(_ sender: UIButton) {
        self.openForgotPasswordVC()
    }
    
    
    @IBAction func loginBtnAct(_ sender: UIButton) {
        if isChooseLoginByMobile {
            self.viewModel.tryValidateLoginForm()
        }
        else {
            self.loginViewModel.manager.loginModel.username = self.viewModel.userName()
            self.loginViewModel.tryValidateLoginForm()
        }
    }
    
    @IBAction func usingByBtnPress(_ sender: Any) {
        
        
        isChooseLoginByMobile.toggle()
        if isChooseLoginByMobile {
            if phoneTF.isEmpty {
                phoneAlertLbl.isHidden = true
                phoneView.borderColor = .systemGray2
                phoneValidationBtn.isHidden = true
            }

            btnContinueWithPhone.setAttributedTitle("app_continue_with_email_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
            emailStack.isHidden = true
            //            btnForgotPassword.isHidden = true
            phoneStack.isHidden = false
            passwordStack.isHidden = true
            forgotStack.isHidden = true

            isLoginwithPhone = 1
            viewModel.controller.loginModel.isPhoneSelected = true
            updateDialCode()
        } else {
            if emailTF.isEmpty && passwordTF.isEmpty {
                emailAlertLbl.isHidden = true
                passwordAlertLbl.isHidden = true
                emailView.borderColor = .systemGray2
                passwordView.borderColor = .systemGray2
                emailValidationBtn.isHidden = true
                passwordValidationBtn.isHidden = true
            }
            btnContinueWithPhone.setAttributedTitle("app_continue_with_phone_number".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
            phoneStack.isHidden = true
            //            btnForgotPassword.isHidden = false
            emailStack.isHidden = false
            passwordStack.isHidden = false
            forgotStack.isHidden = false

            isLoginwithPhone = 0
            viewModel.controller.loginModel.isPhoneSelected = false
            viewModel.controller.loginModel.dialCode = nil
        }
        
        if let selecteCountry = self.selectedCountry {
            self.updateDialCode(country: selecteCountry)
        } else {
            let locale = Locale.current
            let code = locale.regionCode
            let country = Country(countryCode: code ?? "IN")
            self.updateDialCode(country: country)
        }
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

    
    @IBAction func joinBtnAct(_ sender: UIButton) {
        self.openRegisterView()
    }
}

// MARK:- LoginViewModelDelegate'S
extension LoginVC : LoginViewModelDelegate {
    
    func getLoginOtp(_manager: LoginViewModel, sentSuccessfully message: String) {
        self.openVerificationPage(phoneNoStr: viewModel.controller.loginModel.phone_number ?? "", countryCode: viewModel.controller.loginModel.countryCode ?? "")
    }
    
    func getLoginOtp(_manager: LoginViewModel, didGetErrorWithMessage error: YKApiError) {
        if apiResponseCode == ApiResponseCode.RC_NOT_FOUND {
            
            let alert = UIAlertController(title: "app_yo_kart".localized, message: UserDeafultData.CONF_SIGNUP_WITH_PHONE_ENABLE == "1" ? "app_your_phone_does_not_exist".localized : "app_your_phone_number_not_registered_with_us".localized, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
                //self.viewModel.isRegisterByPhone = 1 //
                //self.viewModel.tryValidateLoginForm()
                //self.openRegisterVC(emailId: self.viewModel.controller.loginModel.username ?? "")
                if self.selectedCountry == nil{
                    let locale = Locale.current
                    let code = locale.region?.identifier
                    let country = Country(countryCode: code ?? "IN")
                    self.selectedCountry = country
                }
                if UserDeafultData.CONF_SIGNUP_WITH_PHONE_ENABLE == "1" {
                    self.openRegisterVC(isForMobile: true,mobileNumber:self.phoneTF.text ?? "", country: self.selectedCountry,recaptchaToken: self.recaptchaToken)
                }
                else {
                    self.dismiss(animated: true)
                }
            }))
           // alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
            self.present(alert, animated: true)
        } else if apiResponseCode == ApiResponseCode.RC_UNAUTHORIZED {
            if UserDeafultData.CONF_SIGNUP_WITH_PHONE_ENABLE == "1" {
                let alert = UIAlertController(title: "app_yo_kart".localized, message: error.localizedDescription, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
                    self.viewModel.resendOtp()
                }))
                alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
                self.present(alert, animated: true)
            }
            else {
                let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_your_phone_number_not_registered_with_us".localized, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
                    self.dismiss(animated: true)
                }))
                self.present(alert, animated: true)
            }
            
        } else {
            self.showAlert(message: error.localizedDescription)
        }
    }
    
    func emailVerification(_viewModel: LoginViewModel, verifiedSuccessfully status: Int) {
        if status == 0 {
            let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_your_email_does_not_exist".localized, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
                self.openRegisterVC(emailId: self.viewModel.controller.loginModel.username ?? "")
            }))
            alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
            self.present(alert, animated: true)
        } else {
            if viewModel.verifiedEmailResponseModel?.verified?.toBoolean == false {
                let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_your_email_is_not_verified".localized, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
                    self.viewModel.resendLink()
                }))
                alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
                self.present(alert, animated: true)
            } else {
//                openEmailDetailPage()
            }
        }
    }
    
    func emailVerification(_viewModel: LoginViewModel, DidGetErrorWithMessage error: YKApiError) {
        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_your_email_does_not_exist".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
            self.openRegisterVC(emailId: self.viewModel.controller.loginModel.username ?? "")
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        self.present(alert, animated: true)
    }
    
    func resendLink(_viewModel: LoginViewModel, linkSentSuccessfully message: String) {
        self.showAlert(message: message)
    }
    
    func resendLink(_viewModel: LoginViewModel, DidGetErrorWithMessage error: YKApiError) {
        self.showAlert(message: error.localizedDescription)
    }
    
    func resendOtp(_viewModel: LoginViewModel, otpSentSuccessfully message: String)
    {
        self.showToast(withMessage: message)
        openVerificationPage()
    }
    
    func resendOtp(_viewModel: LoginViewModel, DidGetErrorWithMessage error: YKApiError) {
        self.showAlert(message: error.localizedDescription)
    }
    
    func login(_ viewModel: LoginViewModel, didLoginSuccessfully message: String) {
        Analytics.logEvent("LoginVC", parameters: nil)
        NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
        self._closeView()
    }
    
    func login(_ viewModel: LoginViewModel, didGetErrorWithMessage error: YKApiError, isUsingPhone: Int) {
            self.showAlert(message: error.localizedDescription)
    }
}

// MARK:- CustomPhoneNumberFieldDelegate'S
extension LoginVC : CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country) {
        self.selectedCountry = country
        self.countryPickerBtn.titleLabel?.text = country.dialingCode ?? "+91"
//        self.phoneTxtView.countryFlagImageView.image = country.flag
        
        if viewModel.controller.loginModel.isPhoneSelected {
            viewModel.controller.loginModel.countryCode = country.dialingCode
            viewModel.controller.loginModel.dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
        }
    }
}


extension LoginVC: LoginWithEmailViewModelDelegate {
    
    func login(_ viewModel: LoginWithEmailViewModel, didLoginSuccessfully message: String) {
        NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
        if let vc = self.navigationController?.hasViewController(ofKind: ProfileViewController.self) {
            self.navigationController?.popToViewController(vc, animated: true)
        }else {
            self._closeView()
            self.loginSuccessDelegate?.loginSuccess()
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    func login(_ viewModel: LoginWithEmailViewModel, didGetErrorWithMessage error: YKApiError, isUsingPhone: Int) {
        
        if isUsingPhone == 0 {
            self.showAlertForVerificationLink(message: error.localizedDescription)
        } else {
            self.showAlert(message: error.localizedDescription)
        }
    }
    
    func userLogin(_viewModel: LoginWithEmailViewModel, userLoginSucessfully message: String) {
        Utils.hideLoading()
     //   _openVerificationPage()
    }
    
    func userLogin(_viewModel: LoginWithEmailViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
    }
}




extension LoginVC {
    private func _closeView() {
        self.navigationController?.dismiss(animated: true)
    }
    
    fileprivate func showAlertForVerificationLink(message: String) {
        let alert = UIAlertController(title: "app_verification".localized, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: nil))
        alert.addAction(UIAlertAction(title: "app_click_here".localized, style: .default, handler: { (action) in
            self.viewModel.resendLink()
        }))
        self.present(alert, animated: true)
    }

    func openVerificationPage() {
        let storyBoard = AppStoryboard.UserAuthentication.instance
        let verficationVC = storyBoard.instantiateViewController(withIdentifier: "VerificationCodeVC") as! VerificationCodeVC
        verficationVC.userEmailPhoneStr = "\(countryPickerBtn.titleLabel?.text ?? "")\(phoneTF.text ?? "")"
        verficationVC.verficationTYPE = .phoneVerification
        verficationVC.phoneNumberStr = phoneTF.text ?? ""
        verficationVC.countryCode = countryPickerBtn.titleLabel?.text ?? "IN"
        self.navigationController?.pushViewController(verficationVC, animated: true)
    }
    
    // MARK:- General_Method's
    private func _setNaviagtionSematic() {
        
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == "rtl" {
            navigationController?.view.semanticContentAttribute = .forceRightToLeft
            navigationController?.navigationBar.semanticContentAttribute = .forceRightToLeft
            UIView.appearance().semanticContentAttribute = .forceRightToLeft
            UISearchBar.appearance().semanticContentAttribute = .forceRightToLeft
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .right
            
        } else {
            navigationController?.view.semanticContentAttribute = .forceLeftToRight
            navigationController?.navigationBar.semanticContentAttribute = .forceLeftToRight
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
            UISearchBar.appearance().semanticContentAttribute = .forceLeftToRight
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .left
        }
        
        let langaugeCode: LocalLanguage = UserDeafultData.currentLanguage?.language_layout_direction.rawValue == "rtl" ? .arabic : .english
        LocalLanguage.language = langaugeCode
    }

    
    private func updateDialCode(country: Country) {
        if country.countryCode == "IL" {
              // Avoid setting Israel details (can default to another country like India)
              let defaultCountry = Country(countryCode: "IN") // Set India as default
              if viewModel.controller.loginModel.isPhoneSelected {
                  viewModel.controller.loginModel.countryCode = defaultCountry.dialingCode ?? "+91"
                  viewModel.controller.loginModel.dialCode = "\(defaultCountry.dialingCode ?? "+91")-\(defaultCountry.countryCode.lowercased())"
              }
              return
          }
          
          // Normal country selection
          if viewModel.controller.loginModel.isPhoneSelected {
              viewModel.controller.loginModel.countryCode = country.dialingCode ?? "+91"
              viewModel.controller.loginModel.dialCode = "\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())"
          }
      }

}

extension LoginVC {
    func formDidGetError() {
        if viewModel.viewTextFieldPhone.error != nil {
            phoneValidationBtn.isHidden = false
            phoneAlertLbl.isHidden = false
            phoneAlertLbl.textColor = .red
            self.phoneView.borderColor = .red
            self.phoneAlertLbl.text = viewModel.viewTextFieldPhone.error?.localizedDescription
            self.phoneAlertLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14)
        }
        if loginViewModel.viewTextFieldUserName.error != nil {
            emailValidationBtn.isHidden = false
            emailAlertLbl.isHidden = false
            emailAlertLbl.textColor = .red
            self.emailView.borderColor = .red
            self.emailAlertLbl.text = loginViewModel.viewTextFieldUserName.error?.localizedDescription
            self.emailAlertLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14)
        }
        if loginViewModel.viewTextFieldPassword.error != nil {
            self.passwordView.borderColor = .red
            passwordAlertLbl.textColor = .red
            passwordAlertLbl.isHidden = false
            self.passwordAlertLbl.text = loginViewModel.viewTextFieldPassword.error?.localizedDescription
            self.passwordAlertLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14)
        }
    }

    private func updateDialCode() {
        //Set Country Code
        let locale = Locale.current
        let code = locale.regionCode
        let country = Country(countryCode: code ?? "IN")
        self.selectedCountry = country
        self.countryCodeLbl.text = country.dialingCode
        self.countryImage.image = country.flag
        if viewModel.controller.loginModel.isPhoneSelected {
            viewModel.controller.loginModel.countryCode = country.dialingCode
            viewModel.controller.loginModel.dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
        }
    }
    
    private func refreshView() {
        self.phoneTF.text = ""
        self.emailTF.text = ""
        self.viewModel.viewTextFieldPhone.error = nil
        viewModel.setupModelData(value: "", txtFieldType: .phone)
        
        self.viewModel.viewTextFieldPassword.error = nil
        viewModel.setupModelData(value: "", txtFieldType: .password)
        
        self.viewModel.viewTextFieldUserName.error = nil
        viewModel.setupModelData(value: "", txtFieldType: .username)
        selectedCountry = nil
    }


}

//MARK:- UITEXT_FIELD_DLEEGATE
extension LoginVC: UITextFieldDelegate {
    @objc func textFieldDidChange(_ textField: UITextField) {
        if textField == phoneTF {
            phoneValidationBtn.isHidden = true
            viewModel.viewTextFieldPhone.error = nil
            phoneAlertLbl.isHidden = true
            phoneView.borderColor = .systemGray2
            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .phone)
            self.phoneAlertLbl.text = viewModel.viewTextFieldPhone.error?.localizedDescription
        } else if textField == emailTF {
            emailValidationBtn.isHidden = true
            emailAlertLbl.isHidden = true
            emailView.borderColor = .systemGray2
            viewModel.viewTextFieldUserName.error = nil
            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .username)
            self.emailAlertLbl.text = viewModel.viewTextFieldUserName.error?.localizedDescription
        } else if textField == passwordTF{
            passwordAlertLbl.isHidden = true
            passwordView.borderColor = .systemGray2
            loginViewModel.viewTextFieldPassword.error = nil
            loginViewModel.setupModelData(value: textField.text ?? "", txtFieldType: .password)
            self.passwordAlertLbl.text = loginViewModel.viewTextFieldPassword.error?.localizedDescription
            if let text = textField.text, text.count > 0 {
                passwordValidationBtn.isHidden = false
            } else {
                passwordValidationBtn.isHidden = true
            }

        }
    }
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == phoneTF {
            phoneValidationBtn.isHidden = true
            phoneAlertLbl.isHidden = true
            phoneView.borderColor = .systemGray2
            viewModel.viewTextFieldPhone.error = nil
            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .phone)
            self.phoneAlertLbl.text = viewModel.viewTextFieldPhone.error?.localizedDescription
        } else if textField == emailTF {
            emailValidationBtn.isHidden = true
            emailAlertLbl.isHidden = true
            emailView.borderColor = .systemGray2
            viewModel.viewTextFieldUserName.error = nil
            self.emailAlertLbl.text = viewModel.viewTextFieldUserName.error?.localizedDescription
        } else if textField == passwordTF {
            passwordAlertLbl.isHidden = true
            passwordView.borderColor = .systemGray2
            loginViewModel.viewTextFieldPassword.error = nil
            self.passwordAlertLbl.text = loginViewModel.viewTextFieldPassword.error?.localizedDescription
        }
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == emailTF{
            textField.resignFirstResponder()
            passwordTF.becomeFirstResponder()
        }
        if textField == passwordTF{
            textField.resignFirstResponder()
        }
        return true
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == emailTF{
            if emailTF.text != ""{
               // viewModel.verifyEmail()
            }
        }
    }
}


extension LoginVC {
    //MARK:- UIButton Action's
    @objc func doneButtonClicked(_ sender: Any) {
        print("Doen button clickeddd")
        self.loginViewModel.manager.loginModel.username = self.viewModel.userName()
        self.loginViewModel.tryValidateLoginForm()
    }
}

// MARK:- Facebook Integration Method
extension LoginVC {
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
extension LoginVC {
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
extension LoginVC {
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
extension LoginVC {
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
extension LoginVC {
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
extension LoginVC: InstagramLoginViewControllerDelegate {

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
extension LoginVC {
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
extension LoginVC: ASAuthorizationControllerDelegate {
    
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

extension LoginVC {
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

extension LoginVC : ASAuthorizationControllerPresentationContextProviding {
    @available(iOS 13.0, *)
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return self.view.window!
    }
}

