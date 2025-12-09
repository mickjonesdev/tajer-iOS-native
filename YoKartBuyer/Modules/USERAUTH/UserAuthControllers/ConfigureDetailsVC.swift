import UIKit
import SKCountryPicker

class ConfigureDetailsVC: BaseVC {
    
    //MARK:- IBOUTLETS
    @IBOutlet weak var headerLabelTxt: UILabel!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var headerTxt: UILabel!
    @IBOutlet weak var newEmailView: CustomTextFieldView!
    @IBOutlet weak var confirmEmailView: CustomTextFieldView!
    @IBOutlet weak var orLabel: UILabel!
    @IBOutlet weak var phoneView: CustomPhoneNumberField!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var updateBtn: MSBButton!
    @IBOutlet weak var customPhoneNoView: CustomPhoneNumberField!
    
    //MARK:- Variables
    var isUpdatePhone = false
    var isFacebookDataUpdatePage = false
    var selectedCountry: Country?
    
    lazy var viewModel: UpdateMobileNumberViewModel = {
        return UpdateMobileNumberViewModel(withDelegate: self)
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(self.setAgainUI), name: .YKNotifyConfigureScreen, object: nil)
        _setupUI()
    }
    
    //MARK:- Setup UI
    private func _setupUI() {
        phoneView.delegate = self
        headerTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 19.0)
        orLabel.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        submitBtn.titleLabel?.font = .appFont(.NunitoSansSemiBold, size: 16.0)
        updateBtn.titleLabel?.font = .appFont(.NunitoSansSemiBold, size: 16.0)
        if isUpdatePhone {
            //Set Country Code
            let locale = Locale.current
            let code = locale.regionCode
            selectedCountry = Country(countryCode: code ?? "IN")
            customPhoneNoView.txtFldPhone.text = selectedCountry?.dialingCode
            customPhoneNoView.countryFlagImageView.image = selectedCountry?.flag
            headerTxt.text = "app_update_phone".localized
            submitBtn.setTitle("app_next".localized, for: .normal)
            updateBtn.setTitle("app_update_email".localized, for: .normal)
            newEmailView.isHidden = true
            confirmEmailView.isHidden = true
            phoneView.isHidden = false
        } else {
            headerTxt.text = "app_update_email".localized
            submitBtn.setTitle("app_submit".localized, for: .normal)
            updateBtn.setTitle("app_update_phone".localized, for: .normal)
            newEmailView.isHidden = false
            confirmEmailView.isHidden = false
            phoneView.isHidden = true
        }
    }
    
    func goOTPVerficationScreen() {
        let storyBoard = AppStoryboard.UserAuthentication.instance
        let verficationVC = storyBoard.instantiateViewController(withIdentifier: "VerificationCodeVC") as! VerificationCodeVC
        verficationVC.userEmailPhoneStr = "\(customPhoneNoView.countryCodeLabel.text ?? "")\(customPhoneNoView.txtFldPhone.text ?? "")"
        verficationVC.verficationTYPE = .phoneVerification
        verficationVC.phoneNumberStr = customPhoneNoView.txtFldPhone.text ?? ""
        verficationVC.countryCode = customPhoneNoView.countryCodeLabel.text ?? "IN"
        verficationVC.isComingConfigurePage = true
        self.navigationController?.pushViewController(verficationVC, animated: false)
    }
    
       @objc func setAgainUI() {
           isUpdatePhone = false
           _setupUI()
       }
    
    private func _closeView() {
           self.navigationController?.dismiss(animated: true)
       }
    
    
    //MARK:- Button Actions
    
    @IBAction func backBtnPress(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func submitBtnPress(_ sender: Any) {
        if isUpdatePhone {
            if ((customPhoneNoView.txtFldPhone.text?.isEmpty) == nil) {
                self.showAlert(message: "app_please_enter_phone_number".localized)
                return
            }
            viewModel.controller.getOtpReqModel.flag = 1
            viewModel.controller.getOtpReqModel.user_phone = customPhoneNoView.txtFldPhone.text?.toInt
            viewModel.controller.getOtpReqModel.user_dial_code = "\(selectedCountry?.dialingCode ?? "+91")-\(selectedCountry?.countryCode.lowercased() ?? "IN")"
            viewModel.controller.getOtpReqModel.user_country_iso =  selectedCountry?.countryCode.lowercased()
            viewModel.getOtp()
            
        } else {
            if newEmailView.txtFld.isEmpty {
                showAlert(message: "app_please_enter_your_new_email".localized)
                return
            }
            if !newEmailView.txtFld.isValidEmail {
                showAlert(message: "app_please_enter_valid_email".localized)
                return
            }
            if confirmEmailView.txtFld.isEmpty{
                showAlert(message: "app_please_enter_confirm_email".localized)
                return
            }
            viewModel.controller.updateEmailReqModel.new_email = newEmailView.txtFld.text
            viewModel.controller.updateEmailReqModel.conf_new_email = confirmEmailView.txtFld.text
            viewModel.verifyEmail()
        }
    }
   
    @IBAction func updateBtnPress(_ sender: Any) {
        isUpdatePhone.toggle()
        _setupUI()
    }
}

extension ConfigureDetailsVC: CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country) {
        self.selectedCountry = country
        phoneView.countryCodeLabel.text = country.dialingCode
        phoneView.countryFlagImageView.image = country.flag
    }
}

//MARK:- UpdateMobileNumberViewModelDelegate
extension ConfigureDetailsVC: UpdateMobileNumberViewModelDelegate {
    
    func updateFirebaseToken(_manager: UpdateMobileNumberViewModel, updatedSuccessfully message: String) {
        viewModel.updateFirebaseToken()
    }
    
    func updateEmail(_manager: UpdateMobileNumberViewModel, updatedSuccessfully message: String) {
        Utils.hideLoading()
        NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
        _closeView()
    }
    
    func getOtp(_manager: UpdateMobileNumberViewModel, didVerifiedUserSucessfully message: String) {
        Utils.hideLoading()
        self.goOTPVerficationScreen()
    }
    
    func getOtp(_manager: UpdateMobileNumberViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
}
