//
//  ForgotPassVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 04/05/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit
import SKCountryPicker



class ForgotPassVC: BaseVC {

    @IBOutlet weak var headerLbl: UILabel!
    @IBOutlet weak var subHeaderLbl: UILabel!
    @IBOutlet weak var backBtn: UIButton!
    
    @IBOutlet weak var phoneTitle: UILabel!
    @IBOutlet weak var countryCodeLbl: UILabel!
    @IBOutlet weak var countryImage: UIImageView!
    @IBOutlet weak var phoneTF: UITextField!
    @IBOutlet weak var phoneValidationBtn: MSBButton!
    @IBOutlet weak var phoneAlert: UILabel!
    @IBOutlet weak var phoneView: MSBView!
    @IBOutlet weak var countryPickerBtn: UIButton!
    
    @IBOutlet weak var emailTitle: UILabel!
    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var emailValidationBtn: MSBButton!
    @IBOutlet weak var emaiLAlert: UILabel!
    @IBOutlet weak var emailView: MSBView!
    
    
    @IBOutlet weak var phoneStack: UIStackView!
    @IBOutlet weak var emailStack: UIStackView!
    
    @IBOutlet weak var sendInstructionBtn: MSBButton!
    @IBOutlet weak var sendInstructionBottom: NSLayoutConstraint!
    
    @IBOutlet weak var useAnotherBtn: UIButton!
    
    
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
        self.navigationController?.setNavigationBarHidden(true, animated: false)
        setupUI()
        setupCountryPicker()
        // Do any additional setup after loading the view.
    }
    
    
    private func setupUI() {
        backBtn.setImage(UIImage(named: "back"), for: .normal)
        headerLbl.text = "app_forgot_pass".localized
        headerLbl.font =  UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 19.0)
        emailTitle.attributedText = "app_email".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!)
        phoneTitle.attributedText = "app_phone_number".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!)
        subHeaderLbl.attributedText = "app_enter_your_email_address_or_phone_number_to_recover".localized.toAttributedString().addForgroundColor(UIColor.gray)
        subHeaderLbl.font =  UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)

        self.emailTF.placeholder = "app_email".localized
        
        self.emailTF.textColor = .userAunteticationPageColor
        self.emailTF.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        self.emailValidationBtn.isHidden = true
        self.phoneValidationBtn.isHidden = true
        
        self.phoneTF.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        self.phoneTF.placeholder = "app_phone_number".localized
        self.phoneTF.delegate = self
        self.emailTF.delegate = self

        
        if UserDeafultData.isLoginWithMobileEnable != "1" {
            emailStack.isHidden = false
            phoneStack.isHidden = true
            useAnotherBtn.isHidden = true
          
        } else {
            emailStack.isHidden = false
            phoneStack.isHidden = true
            useAnotherBtn.isHidden = false
        }
        
        if isChooseLoginByMobile == false {
            useAnotherBtn.setAttributedTitle("app_use_phone_number_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
           
        } else {
            useAnotherBtn.setAttributedTitle("app_use_email_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
             isPhoneSelected = true
             updateDialCode()
        }
        
        
        sendInstructionBtn.setTitle("app_proceed".localized, for: .normal)
        sendInstructionBtn.setTitleColor(.buttonTextColor, for: .normal)
        sendInstructionBtn.backgroundColor = UIColor.buttonbagroundColor
        sendInstructionBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(notification:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(notification:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    private func updateDialCode() {
        //Set Country Code
        let locale = Locale.current
        let code = locale.regionCode
        let country = Country(countryCode: code ?? "IN")
        self.selectedCountry = country
        self.countryCodeLbl.text = country.dialingCode
        self.countryImage.image = country.flag
        if isPhoneSelected {
            countryCode = country.dialingCode
            dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
        }
    }
    
    //MARK:- NSNotification
    @objc private func keyboardWillShow(notification: NSNotification) {
        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
//            if  self.sendInstructionBottom.constant == 30 {
                self.sendInstructionBottom.constant = keyboardSize.height
                UIView.animate(withDuration: 0.5) {
                    self.view.layoutIfNeeded()
                }
//            }
        }
    }

    @objc private func keyboardWillHide(notification: NSNotification) {
        self.sendInstructionBottom.constant = 30
        UIView.animate(withDuration: 0.5) {
            self.view.layoutIfNeeded()
        }
    }

    private func updateDialCode(country: Country) {
        if isPhoneSelected {
           countryCode = country.dialingCode ?? "+91"
            dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
        }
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
            self.countryCodeLbl.text = country.dialingCode
            self.countryImage.image = country.flag
            self.updateDialCode(country: country)
        }
    }
    
    @IBAction func useAnotherBtnAct(_ sender: UIButton) {
        isChooseLoginByMobile.toggle()
        if isChooseLoginByMobile {
            useAnotherBtn.setAttributedTitle("app_use_email_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
            emailStack.isHidden = true
            phoneStack.isHidden = false
            isLoginwithPhone = 1
           isPhoneSelected = true
           updateDialCode()
        } else {
            useAnotherBtn.setAttributedTitle("app_use_phone_number_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
            phoneStack.isHidden = true
            emailStack.isHidden = false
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
    
    @IBAction func sendInstructionBtnAct(_ sender: UIButton) {
        if isChooseLoginByMobile {
            if self.phoneTF.isEmpty  {
                self.phoneAlert.text = "app_please_enter_phone_number".localized
                self.phoneAlert.isHidden = false
                phoneView.borderColor = UIColor.red
                phoneAlert.textColor = UIColor.red
                return
            }
            if Reachability.isConnectedToNetwork(){
                forgotPswrdApi(email: false)
            }
            else{
                self.showAlert(message: "app_internet_connection".localized)
            }
        } else {
            if self.emailTF.isEmpty{
                self.emaiLAlert.text = "app_please_enter_your_email_address".localized
                self.emaiLAlert.isHidden = false
                emailView.borderColor = UIColor.red
                self.emaiLAlert.textColor = UIColor.red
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

//MARK: TextviewDelegate
extension ForgotPassVC : UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == phoneTF {
            phoneAlert.isHidden = true
            phoneView.borderColor = UIColor.systemGray2
        }
        else {
            emaiLAlert.isHidden = true
            emailView.borderColor = UIColor.systemGray2
        }
        return true
    }
}

//MARK:- API Methods
extension ForgotPassVC {
    func forgotPswrdApi(email:Bool){
        self.view.endEditing(true)
        Utils.showLoading(forTargetVC: self)
        viewModel.forgotPswrd(user_email_username : self.emailTF.text ?? "", withPhone: email == true ? 0: 1 , user_phone: email == true ? "" : self.phoneTF.text ?? "", user_dial_code: email == true ? "" : dialCode ?? "", user_country_iso: email == true ? "" : countryCode ?? "" ) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            self.phoneTF.text = ""
            self.emailTF.text = ""
            if error == nil{
                if success{
                        let alert = UIAlertController(title: "app_yo_kart".localized, message: message, preferredStyle: .alert)
                        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: { (action) in
                            if self.isChooseLoginByMobile {
                                let storyboard = AppStoryboard.UserAuthentication.instance
                                let VC = storyboard.instantiateViewController(withIdentifier: "OTPVerficationVC") as! OTPVerficationVC
                                VC.userPhoneNumber = "\(self.countryCode ?? "")\(self.phoneTF.text ?? "")"
                                VC.phoneStr = self.phoneTF.text ?? ""
                                VC.dailCodeStr = self.dialCode ?? ""
                                VC.isComingForgotScreen = true
                                self.navigationController?.pushViewController(VC, animated: true)
                            } else {
                                self.dismiss(animated: true, completion: nil)
                            }
                        }))
                        self.present(alert, animated: true)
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
extension ForgotPassVC : CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country) {
        self.selectedCountry = country
        self.countryCodeLbl.text = country.dialingCode ?? "+91"
        self.countryImage.image = country.flag
        
        if isPhoneSelected {
            countryCode = country.dialingCode
            dialCode = ("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
        }
    }
}

 

