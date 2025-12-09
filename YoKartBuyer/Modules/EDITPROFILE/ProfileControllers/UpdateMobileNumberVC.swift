import UIKit
import SKCountryPicker

class UpdateMobileNumberVC: BaseVC {
   
    //MARK:- IBOUTLETS
    @IBOutlet weak var customPhoneNoView: CustomPhoneNumberField!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var headerView: NavigationHeaderView!
    var selectedCountry: Country?
    var mobileNumber = ""
    var dailCode = ""
    var isUpdateMobileNumber = false
    var isUpdatingEmailViaPhone = false
    lazy var viewModel: UpdateMobileNumberViewModel = {
        return UpdateMobileNumberViewModel(withDelegate: self)
    }()
    
    //MARK:- VARIABLES
    
    override func viewDidLoad() {
        super.viewDidLoad()
        customPhoneNoView.delegate = self
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateScreen), name: .YKNotifyUpdateMobile, object: nil)
        _setupUI()
        self.setupHeaderView()
        if isUpdateMobileNumber {
            _setupUpdateNumberView()
        } else {
            _setupChangeNumberView()
        }
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_update_phone")
        if (UserDeafultData.userPhone?.emptyIsNIL) == nil && UserDeafultData.isLoginWithMobileEnable == "1" {
            headerView.setTitleHeader(title: "app_update_phone")
        } else if isUpdatingEmailViaPhone {
            headerView.setTitleHeader(title: "app_update_email")
        }
    
    }

    
    
    //MARK:- SETUP UI
    
    @objc func updateScreen() {
        isUpdateMobileNumber = true
        customPhoneNoView.txtFldPhone.text = ""
        _setupUpdateNumberView()
    }
    
    private func _setupUI() {
        customPhoneNoView.txtFldPhone.placeholder = "app_phone_number".localized
        customPhoneNoView.txtFldPhone.textColor = UIColor.textBlackColor
        submitBtn.setTitle("app_Get_otp".localized, for: .normal)
        submitBtn.backgroundColor = .buttonbagroundColor
        submitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        submitBtn.setTitleColor(.buttonTextColor, for: .normal)
        
        lblTitle.attributedText = "app_please_enter_your_new_phone_number_a_verification_code_will_be_sent_to_the_new_number".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!).addForgroundColor(.textBlackColor)
        
        // app_update_email
        if (UserDeafultData.userPhone?.emptyIsNIL) == nil && UserDeafultData.isLoginWithMobileEnable == "1" {
            self.title = "app_update_phone".localized
        } else if isUpdatingEmailViaPhone {
            self.title = "app_update_email".localized
            lblTitle.attributedText = "app_your_email_will_not_change_until_you_verify_your_number".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!).addForgroundColor(.textBlackColor)
        } else {
            self.title = "app_update_phone".localized
            lblTitle.attributedText = "app_please_check_your_current_phone_number_and_get_otp".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!).addForgroundColor(.textBlackColor)
        }
        
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    private func _setupChangeNumberView() {
        
       // chooseCountryBtn.isUserInteractionEnabled = false
        customPhoneNoView.txtFldPhone.isUserInteractionEnabled = false
        customPhoneNoView.txtFldPhone.text = UserDeafultData.userPhone
        customPhoneNoView.countryCodeLabel.text = UserDeafultData.dialCode
        if let code = UserDeafultData.dialCode?.components(separatedBy: "-"),(code.last?.emptyIsNIL) != nil {
            selectedCountry = Country(countryCode: code.last?.uppercased() ?? "IN")
            customPhoneNoView.countryCodeLabel.text = selectedCountry?.dialingCode
            customPhoneNoView.countryFlagImageView.image = selectedCountry?.flag
        }
     }
    
    private func _setupUpdateNumberView() {
        customPhoneNoView.txtFldPhone.isUserInteractionEnabled = true
         let locale = Locale.current
         let code = locale.regionCode
         let country = Country(countryCode: code ?? "IN")
        customPhoneNoView.countryCodeLabel.text = country.dialingCode
        customPhoneNoView.countryFlagImageView.image = country.flag
    }
    
    func goOTPVerficationScreen() {
        let storyBoard = AppStoryboard.UserAuthentication.instance
        let verficationVC = storyBoard.instantiateViewController(withIdentifier: "VerificationCodeVC") as! VerificationCodeVC
        verficationVC.userEmailPhoneStr = "\(customPhoneNoView.countryCodeLabel.text ?? "")\(customPhoneNoView.txtFldPhone.text ?? "")"
        verficationVC.verficationTYPE = .phoneVerification
        verficationVC.phoneNumberStr = customPhoneNoView.txtFldPhone.text ?? ""
        verficationVC.countryCode = customPhoneNoView.countryCodeLabel.text ?? "IN"
        verficationVC.isComingfromUpdatePhoneeNumberPage = true
        verficationVC.isComingForUpdateEmail = self.isUpdatingEmailViaPhone
        verficationVC.isUpdateMOBILENumber = self.isUpdateMobileNumber
        self.navigationController?.pushViewController(verficationVC, animated: true)
        
    }
    
    //MARK:- BUTTON ACTIONS
    @IBAction func nextBtnPress(_ sender: Any) {
        if customPhoneNoView.txtFldPhone.isEmpty {
            self.showAlert(message: "app_please_enter_phone_number".localized)
            return
        }
        if isUpdateMobileNumber {
            viewModel.controller.getOtpReqModel.flag = 1
            viewModel.controller.getOtpReqModel.useFor = 2
        } else {
            viewModel.controller.getOtpReqModel.flag = 0
            viewModel.controller.getOtpReqModel.useFor = 1
        }
        viewModel.controller.getOtpReqModel.user_phone = customPhoneNoView.txtFldPhone.text?.toInt
        viewModel.controller.getOtpReqModel.user_dial_code = "\(selectedCountry?.dialingCode ?? "+91")-\(selectedCountry?.countryCode.lowercased() ?? "IN")"
        viewModel.controller.getOtpReqModel.user_country_iso =  selectedCountry?.countryCode.lowercased()
        viewModel.getOtp()
    }
}

extension UpdateMobileNumberVC: UpdateMobileNumberViewModelDelegate {
    
    func getOtp(_manager: UpdateMobileNumberViewModel, didVerifiedUserSucessfully message: String) {
        Utils.hideLoading()
        self.goOTPVerficationScreen()
    }
    
    func getOtp(_manager: UpdateMobileNumberViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
}

extension UpdateMobileNumberVC: CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country) {
        self.selectedCountry = country
        customPhoneNoView.countryCodeLabel.text = country.dialingCode
        customPhoneNoView.countryFlagImageView.image = country.flag
    }
}
                    
extension UpdateMobileNumberVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
