import Foundation
import UIKit
import FirebaseAnalytics
import AuthenticationServices
import SKCountryPicker

class LoginViewController : BaseVC {
    
    //MARK:- IBOulets
    
//    @IBOutlet weak var passwordTitle: UILabel!
//    @IBOutlet weak var emailTitle: UILabel!
//    @IBOutlet weak var phoneTitle: UILabel!
//    @IBOutlet weak var registerNowButton: UIButton!
//    @IBOutlet weak var RegisterNowLbl: UILabel!
//    @IBOutlet weak var dontHaveAccountLbl: UILabel!
//    @IBOutlet weak var forgotPaswordBtn: MSBButton!
//    @IBOutlet weak var signInButton: MSBButton!
////    @IBOutlet weak var btnRegisterNow: MSBButton!
//    @IBOutlet weak var backBtn: UIButton!
//    @IBOutlet weak var btnContinueWithPhoneNumber: MSBButton!
//    
//    @IBOutlet weak var topLblTxt: UILabel!
//    @IBOutlet weak var headerLblTxt: UILabel!
//    
//    @IBOutlet weak var phoneTxtView: CustomPhoneNumberField!
//    @IBOutlet weak var emailTxtView: CustomTextFieldView!
//    @IBOutlet var stackviewTopConstant: UIView!
//    
//    @IBOutlet weak var passwordTxtView: CustomTextFieldView!
//    @IBOutlet weak var passwordViewHeightAnchor: NSLayoutConstraint!
//    @IBOutlet weak var phoneViewHeightAnchor: NSLayoutConstraint!
//    @IBOutlet weak var emailViewHeightAnchor: NSLayoutConstraint!
//    @IBOutlet weak var btnContinueWithPhoneHeightAnchor: NSLayoutConstraint!
//
//    @IBOutlet weak var forgotPasswordHeightAnchor: NSLayoutConstraint!
////    @IBOutlet weak var lblHaveAnAccount: UILabel!
////    @IBOutlet weak var btnForgotPassword: MSBButton!
//    @IBOutlet weak var btnAllSiginOptions: MSBButton!
//    @IBOutlet weak var btnAllSigninOptionsHeightAnchor: NSLayoutConstraint!
////    @IBOutlet weak var btnAllSigninOptionsBottomAnchor: NSLayoutConstraint!
//    
//    lazy var viewModel : LoginViewModel = {
//        return LoginViewModel(withDelegate: self, delegate: self)
//    }()
//    
//    lazy var loginViewModel : LoginWithEmailViewModel = {
//        return LoginWithEmailViewModel(withDelegate: self, delegateVC: self)
//    }()
//    
//    lazy private var loginManager = { return UserVM() }()
    
    var isComingfromFavPage = false
    var isComingfromCatPage = false
    var isChooseLoginByMobile = Bool()
    var isLoginwithPhone = 0
    var selectedCountry: Country?
    
    var comeFromAllLogin = false
//    
//    // MARK:- View_Life_Cycle
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupUI()
//    }
//    
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//       // setupUI()
//        
//    }
//    
//    override func viewWillDisappear(_ animated: Bool) {
//        refreshView()
//    }
//    
//    // MARK:- General_Method's
//    private func _setNaviagtionSematic() {
//        
//        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == "rtl" {
//            navigationController?.view.semanticContentAttribute = .forceRightToLeft
//            navigationController?.navigationBar.semanticContentAttribute = .forceRightToLeft
//            UIView.appearance().semanticContentAttribute = .forceRightToLeft
//            UISearchBar.appearance().semanticContentAttribute = .forceRightToLeft
//            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .right
//            
//        } else {
//            navigationController?.view.semanticContentAttribute = .forceLeftToRight
//            navigationController?.navigationBar.semanticContentAttribute = .forceLeftToRight
//            UIView.appearance().semanticContentAttribute = .forceLeftToRight
//            UISearchBar.appearance().semanticContentAttribute = .forceLeftToRight
//            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .left
//        }
//        
//        let langaugeCode: LocalLanguage = UserDeafultData.currentLanguage?.language_layout_direction.rawValue == "rtl" ? .arabic : .english
//        LocalLanguage.language = langaugeCode
//    }
//    
//    private func setupUI() {
//        self.passwordTxtView.txtFld.keyboardToolbar.doneBarButton.setTarget(self, action: #selector(doneButtonClicked))
//        if isComingfromFavPage == true {
//            navigationController?.navigationBar.isHidden = true
//        }
//        if isComingfromCatPage == true {
//            navigationController?.navigationBar.isHidden = true
//        }
//        if comeFromAllLogin == true {
//            navigationController?.navigationBar.isHidden = true
//        }
//        
//        
//        
//      //  isChooseLoginByMobile = false
////        let btnAttributes : [NSAttributedString.Key: Any] = [
////            NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 17.0)!,
////            NSAttributedString.Key.foregroundColor: UIColor.buttonbagroundColor,
////            NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue
////         ]
////        btnRegisterNow.setAttributedTitle(NSMutableAttributedString(
////            string: "app_register_now".localized, attributes: btnAttributes), for: .normal)
//        
//        let btnAttributes : [NSAttributedString.Key: Any] = [
//            NSAttributedString.Key.font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!,
//            NSAttributedString.Key.foregroundColor: UIColor.buttonbagroundColor,
//            NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue]
//        dontHaveAccountLbl.attributedText = "app_don_t_you_have_an_account".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.black)
//        btnAllSiginOptions.setAttributedTitle(NSMutableAttributedString(
//            string: "app_all_sign_in_options".localized, attributes: btnAttributes).addForgroundColor(.appThemeNavigationColor), for: .normal)
//        
//       // let underlineAttribute = [NSAttributedString.Key.underlineStyle: NSUnderlineStyle.thick.rawValue]
//        //let underlineAttributedString = NSAttributedString(string: "app_register_now".localized, attributes: underlineAttribute)
//        //RegisterNowLbl.font = UIFont(name: "Montserrat-Bold", size: 14.0)
//        
//        RegisterNowLbl.attributedText = "app_register_now".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()
//        
//        btnContinueWithPhoneNumber.setAttributedTitle("app_continue_with_phone_number".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
//        //btnContinueWithPhoneNumber.setTitleColor(.black, for: .normal)
//        //btnContinueWithPhoneNumber.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 16.0) // use medium
//        
//        forgotPaswordBtn.setAttributedTitle("app_forgot_password".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
//        
//        signInButton.setAttributedTitle("app_login".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.white), for: .normal)
//        //signInButton.setTitleColor(.white, for: .normal)
//        //signInButton.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansBold, size: 16.0) // use medium
//       
//        topLblTxt.text = "app_welcome_to_yokart".localized
//        topLblTxt.font =  UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 16.0)
//        
//        headerLblTxt.text = "app_yo_kart".localized
//        emailTxtView.txtFld.keyboardType = .emailAddress
//        self.emailTxtView.txtFld.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
//        self.emailTxtView.txtFld.delegate = self
//        self.emailTxtView.btnTextFieldStatus.isHidden = true
//        self.emailTxtView.txtFld.label.text = ""
////        self.passwordTxtView.txtFld.label.text = ""//LoginFields.password.title
//        self.emailTxtView.txtFld.textColor = .userAunteticationPageColor
//        self.emailTxtView.txtFld.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
//                                           for: .editingChanged)
//        self.passwordTxtView.txtFld.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
////        self.passwordTxtView.txtFld.label.text = LoginFields.password.title
////        self.phoneTitle.text = LoginFields.phone.title
////        self.emailTitle.text = LoginFields.username.title
////        self.passwordTitle.text = LoginFields.password.title
//        
//        
//        phoneTitle.attributedText = LoginFields.phone.title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
//        emailTitle.attributedText = LoginFields.username.title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
//        passwordTitle.attributedText = LoginFields.password.title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
//       
//        
//        self.passwordTxtView.txtFld.delegate = self
//        self.passwordTxtView.txtFld.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
//                                           for: .editingChanged)
//        self.passwordTxtView.txtFld.isSecureTextEntry = true
//        self.passwordTxtView.btnTextFieldStatus.isHidden = false
//        self.passwordTxtView.txtFld.textColor = .userAunteticationPageColor
//        self.phoneTxtView.txtFldPhone.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
//        phoneTxtView.delegate = self
//        phoneTxtView.txtFldPhone.delegate = self
////        phoneTxtView.txtFldPhone.label.text = LoginFields.phone.title
//        phoneTxtView.txtFldPhone.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
//                                           for: .editingChanged)
//        //Set Country Code
////        let locale = Locale.current
////        let code = locale.regionCode
////        let country = Country(countryCode: code ?? "IN")
////        self.phoneTxtView.countryCodeLabel.text = country.dialingCode
////        self.phoneTxtView.countryFlagImageView.image = country.flag
////        updateDialCode(country: country)
//        
//        // Set Country Code
//        let locale = Locale.current
//        let code = locale.regionCode
//
//        // Check if the selected country code is Israel (IL)
//        let filteredCode = (code == "IL") ? "IN" : code // Default to "IN" if "IL" (Israel) is selected
//
//        let country = Country(countryCode: filteredCode ?? "IN")
//        self.phoneTxtView.countryCodeLabel.text = country.dialingCode
//        self.phoneTxtView.countryFlagImageView.image = country.flag
//
//        // If country is Israel, reset flag and code
//        if code == "IL" {
//            self.phoneTxtView.countryCodeLabel.text = ""   // Remove country code
//            self.phoneTxtView.countryFlagImageView.image = nil // Remove flag image
//        }
//
//        updateDialCode(country: country)
//        
//        if isChooseLoginByMobile == false {
//            phoneTxtView.isHidden = true
//            emailTxtView.isHidden = false
//            passwordTxtView.isHidden = false
//            forgotPaswordBtn.isHidden = false
//            self.phoneViewHeightAnchor.constant = 0
//            self.emailViewHeightAnchor.constant = 80.0
//            self.passwordViewHeightAnchor.constant = 40.0
//            self.forgotPasswordHeightAnchor.constant = 30.0
//            self.btnContinueWithPhoneNumber.setAttributedTitle("app_continue_with_phone_number".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
//                
//        } else {
////            btnForgotPassword.isHidden = true
//            phoneTxtView.isHidden = false
//            emailTxtView.isHidden = true
//            passwordTxtView.isHidden = true
//            forgotPaswordBtn.isHidden = true
//            self.passwordViewHeightAnchor.constant = 0
//            self.emailViewHeightAnchor.constant = 0
//            self.phoneViewHeightAnchor.constant = 80.0
//            self.forgotPasswordHeightAnchor.constant = 0
//            viewModel.controller.loginModel.isPhoneSelected = true
//            self.btnContinueWithPhoneNumber.setAttributedTitle("app_continue_with_email_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
//                
//            updateDialCode()
//        }
//        
//        //Set up colors
//        backBtn.setImage(UIImage(named: "back")?.imageFlippedForRightToLeftLayoutDirection(), for: .normal)
//        signInButton.backgroundColor = UIColor.buttonbagroundColor
//        signInButton.setTitleColor(UIColor.white, for: .normal)
////        btnRegisterNow.setTitleColor(UIColor.black, for: .normal)
//        topLblTxt.textColor = UIColor.userAunteticationPageColor
//        btnContinueWithPhoneNumber.setTitleColor(UIColor.black, for: .normal)
//
//        if UserDeafultData.isLoginWithMobileEnable != "1" {
//            btnContinueWithPhoneNumber.isHidden = true
//            self.btnContinueWithPhoneHeightAnchor.constant = 0
//        } else {
//            self.btnContinueWithPhoneHeightAnchor.constant = 40
//        }
//        
//        let pulginModel = UserDeafultData.socialEnablePulgins
//        if pulginModel?.googleLogin != "1" && pulginModel?.facebookLogin != "1" && pulginModel?.instagramLogin != "1" && UserDeafultData.isLoginWithMobileEnable != "1" {
//            btnAllSiginOptions.isHidden = true
////            btnAllSigninOptionsBottomAnchor.constant = 0
//            btnAllSigninOptionsHeightAnchor.constant = 0
//        } else {
//            btnAllSiginOptions.isHidden = false
////            btnAllSigninOptionsBottomAnchor.constant = 40
//            btnAllSigninOptionsHeightAnchor.constant = 44
//        }
////        self.loginViewModel.manager.loginModel.username = self.viewModel.userName()
//        emailTxtView.txtFld.placeholder = "app_please_enter_username_email".localized
//        passwordTxtView.txtFld.placeholder = "app_please_enter_your_password".localized
//        phoneTxtView.txtFldPhone.placeholder = "app_please_enter_phone_number".localized
////        emailTxtView.txtFld.attributedPlaceholder = "Enter Your Email".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
//       // emailTxtView.txtFld.placeholder.font = UIFont(name: .appFont(.NunitoSansRegular, size: 13.0)!)
//        
//        self.emailTxtView.txtFld.textAlignment = .left
//        forgotPaswordBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
//        forgotPaswordBtn.setTitle("app_forgot_pass".localized, for: .normal)
//        forgotPaswordBtn.setTitleColor(UIColor.appThemeNavigationColor, for: .normal)
//
//       
//                
//    }
//    
//    private func _closeView() {
//        self.navigationController?.dismiss(animated: true)
//    }
//    
//    private func updateDialCode(country: Country) {
////        if viewModel.controller.loginModel.isPhoneSelected {
////            viewModel.controller.loginModel.countryCode = country.dialingCode ?? "+91"
////            viewModel.controller.loginModel.dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
////        }
////    }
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
//    private func refreshView() {
//        self.phoneTxtView.txtFldPhone.text = ""
//        self.emailTxtView.txtFld.text = ""
//        self.viewModel.viewTextFieldPhone.error = nil
//        viewModel.setupModelData(value: "", txtFieldType: .phone)
//        
//        self.viewModel.viewTextFieldPassword.error = nil
//        viewModel.setupModelData(value: "", txtFieldType: .password)
//        
//        self.viewModel.viewTextFieldUserName.error = nil
//        viewModel.setupModelData(value: "", txtFieldType: .username)
//        selectedCountry = nil
//    }
//    
////    func openEmailDetailPage() {
////        let storyBoard = AppStoryboard.UserAuthentication.instance
////        let vc = storyBoard.instantiateViewController(withIdentifier: String.init(describing: LoginWithEmailVC.self)) as! LoginWithEmailVC
////        vc.emailId = self.viewModel.userName()
////        self.navigationController?.pushViewController(vc, animated: true)
////    }
//    
//    func openVerificationPage() {
//        let storyBoard = AppStoryboard.UserAuthentication.instance
//        let verficationVC = storyBoard.instantiateViewController(withIdentifier: "VerificationCodeVC") as! VerificationCodeVC
//        verficationVC.userEmailPhoneStr = "\(phoneTxtView.countryCodeLabel.text ?? "")\(phoneTxtView.txtFldPhone.text ?? "")"
//        verficationVC.verficationTYPE = .phoneVerification
//        verficationVC.phoneNumberStr = phoneTxtView.txtFldPhone.text ?? ""
//        verficationVC.countryCode = phoneTxtView.countryCodeLabel.text ?? "IN"
//        self.navigationController?.pushViewController(verficationVC, animated: true)
//    }
//    
//    func formDidGetError() {
//        if viewModel.viewTextFieldPhone.error != nil {
//            self.phoneTxtView.txtFldPhone.leadingAssistiveLabel.text = viewModel.viewTextFieldPhone.error?.localizedDescription
//        }
//        
//        if loginViewModel.viewTextFieldUserName.error != nil {
//            self.emailTxtView.txtFld.leadingAssistiveLabel.text = loginViewModel.viewTextFieldUserName.error?.localizedDescription
//        }
//        
//        if loginViewModel.viewTextFieldPassword.error != nil {
//            self.passwordTxtView.txtFld.leadingAssistiveLabel.text = loginViewModel.viewTextFieldPassword.error?.localizedDescription
//        }
//    }
//    
//    private func updateDialCode() {
//        //Set Country Code
//        let locale = Locale.current
//        let code = locale.regionCode
//        let country = Country(countryCode: code ?? "IN")
//        self.phoneTxtView.selctedCountry = country
//        self.phoneTxtView.countryCodeLabel.text = country.dialingCode
//        self.phoneTxtView.countryFlagImageView.image = country.flag
//        if viewModel.controller.loginModel.isPhoneSelected {
//            viewModel.controller.loginModel.countryCode = country.dialingCode
//            viewModel.controller.loginModel.dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
//        }
//    }
//    
////    func formDidGetError() {
////        if viewModel.viewTextFieldPassword.error != nil {
////            self.passwordTxtView.txtFld.leadingAssistiveLabel.text = viewModel.viewTextFieldPassword.error?.localizedDescription
////        }
////    }
//    //MARK:- UIButton Action's
//    
//    @objc func doneButtonClicked(_ sender: Any) {
//        print("Doen button clickeddd")
//        self.loginViewModel.manager.loginModel.username = self.viewModel.userName()
//        loginViewModel.tryValidateLoginForm()
//    }
//    
//    @IBAction func signInBtn(_ sender: Any) {
////        self.view.endEditing(true)
////        viewModel.tryValidateLoginForm()
//        if isChooseLoginByMobile {
//            viewModel.tryValidateLoginForm()
//        } else {
//            self.loginViewModel.manager.loginModel.username = self.viewModel.userName()
//            loginViewModel.tryValidateLoginForm()
//        }
//    }
//    
//    @IBAction func usingByBtnPress(_ sender: Any) {
//        isChooseLoginByMobile.toggle()
//        if isChooseLoginByMobile {
//            //btnContinueWithPhoneNumber.setTitle("app_continue_with_email_address".localized, for: .normal)
//            btnContinueWithPhoneNumber.setAttributedTitle("app_continue_with_email_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
//            emailTxtView.isHidden = true
////            btnForgotPassword.isHidden = true
//            phoneTxtView.isHidden = false
//            passwordTxtView.isHidden = true
//            forgotPaswordBtn.isHidden = true
//            self.emailViewHeightAnchor.constant = 0
//            self.phoneViewHeightAnchor.constant = 80.0
//            self.passwordViewHeightAnchor.constant = 0
//            self.forgotPasswordHeightAnchor.constant = 0
//            isLoginwithPhone = 1
//            viewModel.controller.loginModel.isPhoneSelected = true
//            updateDialCode()
//        } else {
//            //btnContinueWithPhoneNumber.setTitle("app_continue_with_phone_number".localized, for: .normal)
//            btnContinueWithPhoneNumber.setAttributedTitle("app_continue_with_phone_number".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
//            phoneTxtView.isHidden = true
////            btnForgotPassword.isHidden = false
//            emailTxtView.isHidden = false
//            passwordTxtView.isHidden = false
//            forgotPaswordBtn.isHidden = false
//            self.phoneViewHeightAnchor.constant = 0
//            self.emailViewHeightAnchor.constant = 80.0
//            self.passwordViewHeightAnchor.constant = 40.0
//            self.forgotPasswordHeightAnchor.constant = 30.0
//            isLoginwithPhone = 0
//            viewModel.controller.loginModel.isPhoneSelected = false
//            viewModel.controller.loginModel.dialCode = nil
//        }
//        
//        if let selecteCountry = self.selectedCountry {
//            self.updateDialCode(country: selecteCountry)
//        } else {
//            let locale = Locale.current
//            let code = locale.regionCode
//            let country = Country(countryCode: code ?? "IN")
//            self.updateDialCode(country: country)
//        }
//    }
//    
//    func textFieldDidEndEditing(_ textField: UITextField) {
//        if textField == emailTxtView.txtFld{
//            if emailTxtView.txtFld.text != ""{
//               // viewModel.verifyEmail()
//            }
//           
//        }
//    }
//    
//    @IBAction func btnRegisterNow(_ sender: Any) {
//        self.openRegisterView()
//    }
//    
//    @IBAction func btnForgotPassword(_ sender: Any) {
//        print("btnTappeddd")
//        self.openForgotPasswordVC()
//    }
//    
//    @IBAction func btnSigninAllOptions(_ sender: Any) {
//        if isPresentModally {
//            if let _ = self.navigationController?.hasViewController(ofKind: SocialLoginVC.self) as? SocialLoginVC {
//                self.dismiss(animated: true)
//            }else {
//                self.openSocialLoginVC()
//            }
//        }else {
//            if let vc = self.navigationController?.hasViewController(ofKind: SocialLoginVC.self) as? SocialLoginVC {
//                self.navigationController?.popToViewController(vc, animated: true)
//            }else {
//                self.openSocialLoginVC()
//            }
//        }
//    }
//    
//    @IBAction func backBTn(_ sender: Any) {
//        if isComingfromCatPage {
//            _closeView()
//        } else{
//            if isPresentModally {
//                self.dismiss(animated: true)
//            }else {
//                self.navigationController?.popViewController(animated: true)
//
//            }
//        }
//    }
}
//
////MARK:- UITEXT_FIELD_DLEEGATE
//extension LoginViewController: UITextFieldDelegate {
//
////    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
////        if let text = textField.text as NSString? {
////            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
////            switch textField {
////            case self.emailTxtView.txtFld:
////                self.loginViewModel.viewTextFieldUserName.error = nil
////                loginViewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .username)
////
////            case self.phoneTxtView.txtFldPhone:
////                self.viewModel.viewTextFieldPhone.error = nil
////                viewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .phone)
////
////            case self.passwordTxtView.txtFld:
//////                self.viewModel.viewTextFieldPassword.error = nil
//////                viewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .password)
////                passwordTxtView.txtFld.leadingAssistiveLabel.text = nil
////                self.loginViewModel.viewTextFieldPassword.error = nil
////                loginViewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .password)
////            default: break
////            }
////        }
////        return true
////    }
//    
//    @objc func textFieldDidChange(_ textField: UITextField) {
//        if textField == phoneTxtView.txtFldPhone {
//            viewModel.viewTextFieldPhone.error = nil
//            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .phone)
//            self.phoneTxtView.txtFldPhone.leadingAssistiveLabel.text = viewModel.viewTextFieldPhone.error?.localizedDescription
//        } else if textField == emailTxtView.txtFld {
//            viewModel.viewTextFieldUserName.error = nil
//            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .username)
//            self.emailTxtView.txtFld.leadingAssistiveLabel.text = viewModel.viewTextFieldUserName.error?.localizedDescription
//        } else if textField == passwordTxtView.txtFld{
//            loginViewModel.viewTextFieldPassword.error = nil
//            loginViewModel.setupModelData(value: textField.text ?? "", txtFieldType: .password)
//            self.passwordTxtView.txtFld.leadingAssistiveLabel.text = loginViewModel.viewTextFieldPassword.error?.localizedDescription
//        }
//    }
//    
//    func textFieldDidBeginEditing(_ textField: UITextField) {
//        
//        if textField == phoneTxtView.txtFldPhone {
//            viewModel.viewTextFieldPhone.error = nil
//            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .phone)
//            self.phoneTxtView.txtFldPhone.leadingAssistiveLabel.text = viewModel.viewTextFieldPhone.error?.localizedDescription
//        } else if textField == emailTxtView.txtFld {
//            viewModel.viewTextFieldUserName.error = nil
//            self.emailTxtView.txtFld.leadingAssistiveLabel.text = viewModel.viewTextFieldUserName.error?.localizedDescription
//        } else if textField == passwordTxtView.txtFld {
//            loginViewModel.viewTextFieldPassword.error = nil
//            self.passwordTxtView.txtFld.leadingAssistiveLabel.text = loginViewModel.viewTextFieldPassword.error?.localizedDescription
//        }
//    }
//    
//    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
//        if textField == emailTxtView.txtFld{
//            textField.resignFirstResponder()
//            passwordTxtView.txtFld.becomeFirstResponder()
//        }
//        if textField == passwordTxtView.txtFld{
//            textField.resignFirstResponder()
//        }
//        return true
//    }
//    fileprivate func showAlertForVerificationLink(message: String) {
//        
//        let alert = UIAlertController(title: "app_verification".localized, message: message, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: nil))
//        alert.addAction(UIAlertAction(title: "app_click_here".localized, style: .default, handler: { (action) in
//            self.viewModel.resendLink()
//        }))
//        self.present(alert, animated: true)
//    }
//}
//
//// MARK:- LoginViewModelDelegate'S
//extension LoginViewController : LoginViewModelDelegate {
//    
//    func getLoginOtp(_manager: LoginViewModel, sentSuccessfully message: String) {
//        self.openVerificationPage(phoneNoStr: viewModel.controller.loginModel.phone_number ?? "", countryCode: viewModel.controller.loginModel.countryCode ?? "")
//    }
//    
//    func getLoginOtp(_manager: LoginViewModel, didGetErrorWithMessage error: YKApiError) {
//        if apiResponseCode == ApiResponseCode.RC_NOT_FOUND {
//            let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_your_phone_does_not_exist".localized, preferredStyle: .alert)
//            alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
//                //self.viewModel.isRegisterByPhone = 1 //
//                //self.viewModel.tryValidateLoginForm()
//                //self.openRegisterVC(emailId: self.viewModel.controller.loginModel.username ?? "")
//                if self.selectedCountry == nil{
//                    let locale = Locale.current
//                    let code = locale.regionCode
//                    let country = Country(countryCode: code ?? "IN")
//                    self.selectedCountry = country
//                }
//                self.openRegisterVC(isForMobile: true,mobileNumber:self.phoneTxtView.txtFldPhone.text ?? "", country: self.selectedCountry)
//            }))
//           // alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
//            self.present(alert, animated: true)
//        } else if apiResponseCode == ApiResponseCode.RC_UNAUTHORIZED {
//            let alert = UIAlertController(title: "app_yo_kart".localized, message: error.localizedDescription, preferredStyle: .alert)
//            alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
//                self.viewModel.resendOtp()
//            }))
//            alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
//            self.present(alert, animated: true)
//            
//        } else {
//            self.showAlert(message: error.localizedDescription)
//        }
//    }
//    
//    func emailVerification(_viewModel: LoginViewModel, verifiedSuccessfully status: Int) {
//        if status == 0 {
//            let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_your_email_does_not_exist".localized, preferredStyle: .alert)
//            alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
//                self.openRegisterVC(emailId: self.viewModel.controller.loginModel.username ?? "")
//            }))
//            alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
//            self.present(alert, animated: true)
//        } else {
//            if viewModel.verifiedEmailResponseModel?.verified?.toBoolean == false {
//                let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_your_email_is_not_verified".localized, preferredStyle: .alert)
//                alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
//                    self.viewModel.resendLink()
//                }))
//                alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
//                self.present(alert, animated: true)
//            } else {
////                openEmailDetailPage()
//            }
//        }
//    }
//    
//    func emailVerification(_viewModel: LoginViewModel, DidGetErrorWithMessage error: YKApiError) {
//        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_your_email_does_not_exist".localized, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
//            self.openRegisterVC(emailId: self.viewModel.controller.loginModel.username ?? "")
//        }))
//        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
//        self.present(alert, animated: true)
//    }
//    
//    func resendLink(_viewModel: LoginViewModel, linkSentSuccessfully message: String) {
//        self.showAlert(message: message)
//    }
//    
//    func resendLink(_viewModel: LoginViewModel, DidGetErrorWithMessage error: YKApiError) {
//        self.showAlert(message: error.localizedDescription)
//    }
//    
//    func resendOtp(_viewModel: LoginViewModel, otpSentSuccessfully message: String)
//    {
//        self.showToast(withMessage: message)
//        openVerificationPage()
//    }
//    
//    func resendOtp(_viewModel: LoginViewModel, DidGetErrorWithMessage error: YKApiError) {
//        self.showAlert(message: error.localizedDescription)
//    }
//    
//    func login(_ viewModel: LoginViewModel, didLoginSuccessfully message: String) {
//        Analytics.logEvent("LoginViewController", parameters: nil)
//        NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
//        self._closeView()
//    }
//    
//    func login(_ viewModel: LoginViewModel, didGetErrorWithMessage error: YKApiError, isUsingPhone: Int) {
//            self.showAlert(message: error.localizedDescription)
//    }
//}
//
//// MARK:- CustomPhoneNumberFieldDelegate'S
//extension LoginViewController : CustomPhoneNumberFieldDelegate {
//    func updateSelectedCountry(country: Country) {
//        self.selectedCountry = country
//        self.phoneTxtView.countryCodeLabel.text = country.dialingCode ?? "+91"
//        self.phoneTxtView.countryFlagImageView.image = country.flag
//        
//        if viewModel.controller.loginModel.isPhoneSelected {
//            viewModel.controller.loginModel.countryCode = country.dialingCode
//            viewModel.controller.loginModel.dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
//        }
//    }
//}
//extension LoginViewController: LoginWithEmailViewModelDelegate {
//    
//    func login(_ viewModel: LoginWithEmailViewModel, didLoginSuccessfully message: String) {
//        NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
//        if let vc = self.navigationController?.hasViewController(ofKind: ProfileViewController.self) {
//            self.navigationController?.popToViewController(vc, animated: true)
//        }else {
//            self._closeView()
//        }
//        
//       
//    }
//    
//    func login(_ viewModel: LoginWithEmailViewModel, didGetErrorWithMessage error: YKApiError, isUsingPhone: Int) {
//        
//        if isUsingPhone == 0 {
//            self.showAlertForVerificationLink(message: error.localizedDescription)
//        } else {
//            self.showAlert(message: error.localizedDescription)
//        }
//    }
//    
//    func userLogin(_viewModel: LoginWithEmailViewModel, userLoginSucessfully message: String) {
//        Utils.hideLoading()
//     //   _openVerificationPage()
//    }
//    
//    func userLogin(_viewModel: LoginWithEmailViewModel, didGetError error: YKApiError) {
//        Utils.hideLoading()
//        self.showToast(withMessage: error.localizedDescription)
//    }
//}
//
