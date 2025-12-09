import UIKit
import SKCountryPicker

//MARK:- Protocol Delgate Method
protocol ForgotScreenDelegate: AnyObject {
    func forgotScreenDismiss(_ class: ForgotPswrdVC,userPhoneStr : String,userdialCode : String)
}

class ForgotPswrdVC: BaseVC, UITextFieldDelegate {
    
    //MARK:- IBOutlet
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var headerTopLbl: UILabel!
    @IBOutlet weak var cancelBtn: MSBButton!
    @IBOutlet weak var proceedBtn: MSBButton!
    @IBOutlet weak var emailView: CustomTextFieldView!
    @IBOutlet weak var phoneTxtView: CustomPhoneNumberField!
   
    @IBOutlet weak var btnContinueHeightAnchor: NSLayoutConstraint!
    
    @IBOutlet weak var phoneViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var emailViewHeightAnchor: NSLayoutConstraint!
    
    @IBOutlet weak var lblEmailPhone: UILabel!
    @IBOutlet weak var lblForgotPass: UILabel!
    //MARK:- VARIABLES
    lazy private var viewModel = { return UserVM() }()
    var isChangePswrdUsingPhone = false
    var loginWithOtpReqModel : LoginWithOtpReqModel = LoginWithOtpReqModel()
    
    var phone_number : String?
    var dialCode : String?
    var isPhoneSelected = false
    var upv_Otp : String?
    var loginWithOtp: Int?
    var countryCode : String?
    var delegate : ForgotScreenDelegate?
    var selectedCountry: Country?
    
    var isChooseLoginByMobile = Bool()
    var isLoginwithPhone = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
          setupUI()
    }
    
    private func setupUI(){
        headerTopLbl.text = "app_forgot_pass".localized
        headerTopLbl.font =  UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 16.0)
        
        //lblEmailPhone.textColor = UIColor.appThemeNavigationColor
        lblForgotPass.text = "app_enter_your_email_address_or_phone_number_to_recover".localized
        lblForgotPass.font =  UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)
        
        self.emailView.btnTextFieldStatus.isHidden = true
        self.emailView.txtFld.label.text =  "app_username_email".localized
        self.emailView.txtFld.textColor = .userAunteticationPageColor
        self.emailView.txtFld.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        
        self.phoneTxtView.txtFldPhone.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        
        phoneTxtView.txtFldPhone.label.text = "app_phone_number".localized
        phoneTxtView.delegate = self
       //self.phoneTxtView.txtFld.textColor = .userAunteticationPageColor
        
        
        
        if UserDeafultData.isLoginWithMobileEnable != "1" {
            lblEmailPhone.isHidden = true
          
        } else {
            lblEmailPhone.isHidden = false
        }
        
        

        if isChooseLoginByMobile == false {
            phoneTxtView.isHidden = true
            emailView.isHidden = false
            self.phoneViewHeightAnchor.constant = 0
            self.emailViewHeightAnchor.constant = 80.0
            lblEmailPhone.attributedText =  "app_use_phone_number_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()
           
        } else {
            phoneTxtView.isHidden = false
            emailView.isHidden = true
            self.emailViewHeightAnchor.constant = 0
            self.phoneViewHeightAnchor.constant = 60.0
            lblEmailPhone.attributedText = "app_use_email_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()
             isPhoneSelected = true
             updateDialCode()
        }
        
        //Set Country Code
        let locale = Locale.current
        let code = locale.regionCode
        let country = Country(countryCode: code ?? "IN")
        self.phoneTxtView.countryCodeLabel.text = country.dialingCode
        self.phoneTxtView.countryFlagImageView.image = country.flag
        
        
        proceedBtn.setTitle("app_proceed".localized, for: .normal)
        proceedBtn.setTitleColor(.buttonTextColor, for: .normal)
        proceedBtn.backgroundColor = UIColor.buttonbagroundColor
        proceedBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(notification:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(notification:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    //MARK:- NSNotification
    @objc private func keyboardWillShow(notification: NSNotification) {
        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameBeginUserInfoKey] as? NSValue)?.cgRectValue {
            if  self.btnContinueHeightAnchor.constant == 30 {
                self.btnContinueHeightAnchor.constant += keyboardSize.height + 100
                UIView.animate(withDuration: 0.5) {
                    self.view.layoutIfNeeded()
                }
            }
        }
    }
    @IBAction func actionSelectType(_ sender: Any) {
       
     
        
        isChooseLoginByMobile.toggle()
        if isChooseLoginByMobile {
            lblEmailPhone.attributedText =  "app_use_email_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()
           // btnContinueWithPhoneNumber.setTitle("app_continue_with_email_address".localized, for: .normal)
            emailView.isHidden = true
          //  btnForgotPassword.isHidden = true
            phoneTxtView.isHidden = false
            self.emailViewHeightAnchor.constant = 0
            self.phoneViewHeightAnchor.constant = 80.0
            isLoginwithPhone = 1
           isPhoneSelected = true
           updateDialCode()
        } else {
            
            lblEmailPhone.attributedText = "app_use_phone_number_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()
           // btnContinueWithPhoneNumber.setTitle("app_continue_with_phone_number".localized, for: .normal)
            phoneTxtView.isHidden = true
          //  btnForgotPassword.isHidden = false
            emailView.isHidden = false
            self.phoneViewHeightAnchor.constant = 0
            self.emailViewHeightAnchor.constant = 80.0
            isLoginwithPhone = 0
            isPhoneSelected = false
            dialCode = nil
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
    
    
    
    private func updateDialCode(country: Country) {
        if isPhoneSelected {
           countryCode = country.dialingCode ?? "+91"
            dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
        }
    }
    

    private func updateDialCode() {
        //Set Country Code
        let locale = Locale.current
        let code = locale.regionCode
        let country = Country(countryCode: code ?? "IN")
        self.phoneTxtView.selctedCountry = country
        self.phoneTxtView.countryCodeLabel.text = country.dialingCode
        self.phoneTxtView.countryFlagImageView.image = country.flag
        if isPhoneSelected {
            countryCode = country.dialingCode
            dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
        }
    }
    
    @objc private func keyboardWillHide(notification: NSNotification) {
        self.btnContinueHeightAnchor.constant = 30
        UIView.animate(withDuration: 0.5) {
            self.view.layoutIfNeeded()
        }
    }
    
   //MARK:- Button Actions
    @IBAction func cancelBtnActn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func proceddBtnActn(_ sender: Any) {
        
        if isChooseLoginByMobile {
            
            if self.phoneTxtView.txtFldPhone.text == "" {
                let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_please_enter_phone_number".localized, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: { (action) in
                }))
                self.present(alert, animated: true)
                return
            }
            
            if Reachability.isConnectedToNetwork(){
                forgotPswrdApi(email: false)
            }
            else{
                self.showAlert(message: "app_internet_connection".localized)
            }
            
        } else {
            
            if self.emailView.txtFld.isEmpty{
                let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_please_enter_your_email_address".localized, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: { (action) in
                }))
                self.present(alert, animated: true)
                return
            }
        if Reachability.isConnectedToNetwork(){
            forgotPswrdApi(email: true)
        }
        else{
            self.showAlert(message: "app_internet_connection".localized)
        }
      }
    }
}
//MARK:- API Methods
extension ForgotPswrdVC {
    func forgotPswrdApi(email:Bool){
        self.view.endEditing(true)
        Utils.showLoading(forTargetVC: self)
        viewModel.forgotPswrd(user_email_username : self.emailView.txtFld.text ?? "", withPhone: email == true ? 0: 1 , user_phone: email == true ? "" : self.phoneTxtView.txtFldPhone.text ?? "", user_dial_code: email == true ? "" : dialCode ?? "", user_country_iso: email == true ? "" : countryCode ?? "" ) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            self.phoneTxtView.txtFldPhone.text = ""
            self.emailView.txtFld.text = ""
            if error == nil{
                if success{
                        let alert = UIAlertController(title: "app_yo_kart".localized, message: message, preferredStyle: .alert)
                        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: { (action) in
                            
                            
                            if self.isChooseLoginByMobile {
                                

                                let storyboard = AppStoryboard.UserAuthentication.instance
                                let VC = storyboard.instantiateViewController(withIdentifier: "OTPVerficationVC") as! OTPVerficationVC
                                VC.userPhoneNumber = "\(self.countryCode ?? "")\(self.phoneTxtView.txtFldPhone.text ?? "")"
                                VC.phoneStr = self.phoneTxtView.txtFldPhone.text ?? ""
                                VC.dailCodeStr = self.dialCode ?? ""
                                VC.isComingForgotScreen = true
                                self.navigationController?.pushViewController(VC, animated: true)
                            
//                            let storyBoard = AppStoryboard.UserAuthentication.instance
//                            let verficationVC = storyBoard.instantiateViewController(withIdentifier: "VerificationCodeVC") as! VerificationCodeVC
//                            verficationVC.userEmailPhoneStr = "\(self.countryCode ?? "")\(self.phoneTxtView.txtFldPhone.text ?? "")"
//                            verficationVC.verficationTYPE = .phoneVerification
//                            verficationVC.phoneNumberStr = self.phoneTxtView.txtFldPhone.text ?? ""
//                            verficationVC.countryCode = self.countryCode ?? "IN"
//                            verficationVC.comeFromForgotPassword = true
//                            self.navigationController?.pushViewController(verficationVC, animated: true)
                                                                              
                            } else {
                                self.dismiss(animated: true, completion: nil)
                            }
                        }))
                       
                        self.present(alert, animated: true)
                  //  }
                } else {
                    let alert = UIAlertController(title: "app_yo_kart".localized, message: message, preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: { (action) in
                        self.view.endEditing(true)
                    }))
                    self.present(alert, animated: true)
                }
            }
        }
    }
}
// MARK:- CustomPhoneNumberFieldDelegate'S
extension ForgotPswrdVC : CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country) {
        self.selectedCountry = country
        self.phoneTxtView.countryCodeLabel.text = country.dialingCode ?? "+91"
        self.phoneTxtView.countryFlagImageView.image = country.flag
        
        if isPhoneSelected {
            countryCode = country.dialingCode
            dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
        }
    }
}

