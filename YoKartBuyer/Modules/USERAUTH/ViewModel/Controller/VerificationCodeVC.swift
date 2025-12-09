import Foundation
import UIKit
import IQKeyboardManagerSwift

class VerificationCodeVC: BaseVC {
    
    //MARK:- IBOutlets
    
    @IBOutlet private weak var firsrOtpText: UITextField!
    @IBOutlet private weak var secondOtpTxt: UITextField!
    @IBOutlet private weak var thirdOTPTxt: UITextField!
    @IBOutlet private weak var fourthOTPTxt: UITextField!
    @IBOutlet private weak var timeLabel: UILabel!
    @IBOutlet private weak var headerLabel: UILabel!
    @IBOutlet private weak var headerDetailsLabel: UILabel!
    @IBOutlet private weak var backBtn: MSBButton!
    @IBOutlet private weak var timeMsgLbl: UILabel!
    @IBOutlet private weak var verfiryBtn: MSBButton!
    
    //MARK:- Variables
    let borderColor = hexStringToUIColor(hex: "#D6D6D6")
    var totalTime = 60
    var timer: Timer?
    var userEmailPhoneStr = ""
    var verficationTYPE: VerificationType?
   // var comeFromForgotPassword: Bool = false
    
    var phoneNumberStr = ""
    var countryCode = ""
    var daileCode = ""
    var isUpdateMOBILENumber: Bool = false
    var isComingConfigurePage = false
    
    var headerTxt = "app_confirm_your_number".localized
    var isComingfromUpdatePhoneeNumberPage: Bool = false
    var isComingForUpdateEmail: Bool = false
    lazy var viewModel: EmailPhoneVerficationViewModel = {
        return EmailPhoneVerficationViewModel(withDelegate: self)
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupView()
        startOtpTimer()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        firsrOtpText.becomeFirstResponder()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        isComingConfigurePage = false
        self.timer?.invalidate()
    }
    
    //MARK:- Private Function
    
    private func _setupView() {
        setTextField(txtFLd: firsrOtpText)
        setTextField(txtFLd: secondOtpTxt)
        setTextField(txtFLd: thirdOTPTxt)
        setTextField(txtFLd: fourthOTPTxt)

        if verficationTYPE! == .emailVerfication  || verficationTYPE! ==  .forgotPassword || verficationTYPE! == .configureEmailVerification {
            headerTxt = "app_verify_your_email".localized
        }
        
        headerLabel.attributedText = headerTxt.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansExtraBold, size:22.0)!).addForgroundColor(.darkText)
        headerDetailsLabel.attributedText = "\("app_we_have_sent_a_verification_code_to".localized + " " + userEmailPhoneStr)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.darkText)
        verfiryBtn.backgroundColor = .buttonbagroundColor
        verfiryBtn.setTitle("app_next".localized, for: .normal)
        verfiryBtn.setTitleColor(.buttonTextColor, for: .normal)
        verfiryBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
      
        timeMsgLbl.attributedText = "app_not_receive_verification_code".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.lightGray)
        
        if #available(iOS 12.0, *) {
            firsrOtpText.textContentType = .oneTimeCode
        }
        self.firsrOtpText.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        
    }
    
    func setTextField(txtFLd: UITextField) {
        txtFLd.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 20.0)
        txtFLd.textColor = .black
        txtFLd.layer.cornerRadius = 8
        txtFLd.layer.masksToBounds = true
        txtFLd.delegate = self
        txtFLd.textAlignment = .center
        txtFLd.keyboardToolbar.doneBarButton.setTarget(self, action: #selector(doneButtonClicked))
    }
    
    private func loginUser() {
        self.view.endEditing(true)
        if firsrOtpText.isEmpty || secondOtpTxt.isEmpty || thirdOTPTxt.isEmpty || fourthOTPTxt.isEmpty {
            self.showToast(withMessage: "app_please_enter_valid_verification_code".localized)
            return
        }
        let verficationCode = ("\(firsrOtpText.text!)\(secondOtpTxt.text!)\(thirdOTPTxt.text!)\(fourthOTPTxt.text!)")
        
        switch verficationTYPE! {
        
        case .emailVerfication:
            viewModel.verifyMobileEmailCode(code: verficationCode, userId: UserDeafultData.userID?.toString ?? "", type: .emailVerfication)
        case .phoneVerification:
            if isComingfromUpdatePhoneeNumberPage {
                if isUpdateMOBILENumber {
                    viewModel.verficationManager.verifyOtpReqModel.flag = 1
                } else {
                    viewModel.verficationManager.verifyOtpReqModel.flag = 0
                }
                viewModel.verficationManager.verifyOtpReqModel.user_id = unVerifiedUserID?.toInt
                viewModel.verficationManager.verifyOtpReqModel.upv_otp = verficationCode.toInt
                viewModel.verficationManager.verifyOtpReqModel.recoverPwd = 0
                viewModel.verficationManager.verifyOtpReqModel.doLoginFlag = 0
                viewModel.isPhoneVerification = true
                viewModel.VerifyOtp()
            } else {
                if isComingConfigurePage {
                    viewModel.verficationManager.verifyOtpReqModel.flag = 1
                    viewModel.verficationManager.verifyOtpReqModel.user_id =  unVerifiedUserID?.toInt
                } else {
                    viewModel.verficationManager.verifyOtpReqModel.flag = 0
                    viewModel.verficationManager.verifyOtpReqModel.user_id =  UserDeafultData.UserID?.toInt //unVerifiedUserID?.toInt
                }
                // Need to add one more check for configure page
              //  viewModel.verficationManager.verifyOtpReqModel.user_id =  UserDefaultKey.UserID //unVerifiedUserID?.toInt
                viewModel.verficationManager.verifyOtpReqModel.upv_otp = verficationCode.toInt
                viewModel.verficationManager.verifyOtpReqModel.recoverPwd = 0
                viewModel.verficationManager.verifyOtpReqModel.doLoginFlag = 1
                viewModel.VerifyOtp()
            }
          
        case .forgotPassword:
            viewModel.verifyUserInfoVerficationCode(code: verficationCode, userId: UserDeafultData.userID?.toString ?? "", type: .forgotPassword)
        case .configureEmailVerification:
            break
        case .configurePhoneVerification:
            break
        }
    }
    
    @objc func doneButtonClicked(_ sender: Any) {
        print("Doen button clickeddd")
        loginUser()
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        if #available(iOS 12.0, *) {
            if textField.textContentType == UITextContentType.oneTimeCode{
                //here split the text to your four text fields
                if let otpCode = textField.text, otpCode.count > 3{
                    firsrOtpText.text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 0)])
                    secondOtpTxt.text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 1)])
                    thirdOTPTxt.text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 2)])
                    fourthOTPTxt.text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 3)])
                }
            }
        }
    }
    
    private func startOtpTimer() {
        self.totalTime = 60
        self.timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
    }
    
    @objc func updateTimer() {
        print(self.totalTime)
        let time = self.timeFormatted(self.totalTime) // will show timer
        timeLabel.isUserInteractionEnabled = true
        let tapGesture = UITapGestureRecognizer.init(target: self, action: #selector(tappedOnLabel(_:)))
        tapGesture.numberOfTouchesRequired = 1
        timeLabel.addGestureRecognizer(tapGesture)
        
        if totalTime != 0 {
            timeLabel.attributedText = time.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.lightGray)
            totalTime -= 1  // decrease counter timer
        } else {
            let attributedString = NSMutableAttributedString(string: "app_resend".localized)
            let foundRange = attributedString.mutableString.range(of: "app_resend".localized)
            attributedString.addAttribute(.link, value: "", range: foundRange)
            attributedString.addUnderline(range: foundRange)
            timeLabel.attributedText = attributedString.setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.lightGray)
            
            if let timer = self.timer {
                timer.invalidate()
                self.timer = nil
            }
        }
    }
    
    func timeFormatted(_ totalSeconds: Int) -> String {
        let seconds: Int = totalSeconds % 60
        let minutes: Int = (totalSeconds / 60) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
//    func resendOTpWhileUpdatingNumberAPI() {
//        viewModel.resendOtpForupdatedNumber()
//        Utils.showLoading(forTargetVC: self)
//        let countryInfo = IsoCountryCodes.searchByCallingCode(daileCode).first
//        let isoCode = countryInfo?.alpha2.lowercased() ?? ""
//        viewModel.resendOTPUpdateNumber(user_phone: phoneNumberStr, user_dial_code: daileCode, user_country_iso: isoCode) { (success, message, error) in
//            Utils.hideLoading(forTargetVC: self)
//            if error == nil {
//                if success {
//                   self.startOtpTimer()
//                    self.showAlert(message: message)
//                } else {
//                    self.showAlert(message: message)
//                }
//            }
//            self.showAlert(message: error.debugDescription)
//        }
//    }
    
    // MARK: - NSNotification
//    @objc private func keyboardWillShow(notification: NSNotification) {
//        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
//            if  self.btnVerifyBottomAnchor.constant == 30 {
//                self.btnVerifyBottomAnchor.constant += keyboardSize.height
//                UIView.animate(withDuration: 0.5) {
//                    self.view.layoutIfNeeded()
//                }
//            }
//        }
//    }
//    @objc private func keyboardWillHide(notification: NSNotification) {
//        self.btnVerifyBottomAnchor.constant = 30
//        UIView.animate(withDuration: 0.5) {
//            self.view.layoutIfNeeded()
//        }
//    }
    
    // MARK: - TAP_GESTURE
    @objc func tappedOnLabel(_ gesture: UITapGestureRecognizer) {
        guard let text = timeLabel.text else { return }
        let resendRange = (text as NSString).range(of: "app_resend".localized )
        if gesture.didTapAttributedTextInLabel(label: timeLabel, inRange: resendRange) {
            print("Tapped resend button")
            switch verficationTYPE! {
            case .emailVerfication, .configureEmailVerification,.configurePhoneVerification:
                break
            case .phoneVerification:
                if isComingfromUpdatePhoneeNumberPage {
                    viewModel.resendOtpForupdatedNumber()
                } else {
                    viewModel.resendOtp()
                }
            case .forgotPassword:
                viewModel.forgotPasswordResendCode(userId: UserDeafultData.userID?.toString ?? "", type: "email")
            }
            
        } else {
            print("Tapped none")
        }
        
    }
    
    //MARK:- Button Actions:-
   
    @IBAction func backBtnPress(_ sender: Any) {
        if isComingForUpdateEmail {
            self.navigationController?.popToRootViewController(animated: true)
        }else {
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    @IBAction func nextBtnPress(_ sender: Any) {
        loginUser()
    }
}

//MARK:- TEXTFIED DELEGATE METHOD
extension VerificationCodeVC : UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // On inputing value to textfield
        if ((textField.text?.toCharacterArray.count)! < 1  && string.toCharacterArray.count > 0){
            if(textField == firsrOtpText)
            {
                secondOtpTxt.becomeFirstResponder()
            }
            if(textField == secondOtpTxt)
            {
                thirdOTPTxt.becomeFirstResponder()
            }
            if(textField == thirdOTPTxt)
            {
                fourthOTPTxt.becomeFirstResponder()
            }
            
            textField.text = string
            return false
        }
        else if ((textField.text?.toCharacterArray.count)! >= 1  && string.toCharacterArray.count == 0){
            // on deleting value from Textfield
            if(textField == secondOtpTxt)
            {
                firsrOtpText.becomeFirstResponder()
            }
            if(textField == thirdOTPTxt)
            {
                secondOtpTxt.becomeFirstResponder()
            }
            if(textField == fourthOTPTxt)
            {
                thirdOTPTxt.becomeFirstResponder()
            }
            textField.text = ""
            return false
        }
        else if ((textField.text?.toCharacterArray.count)! >= 1  )
        {
            textField.text = string
            return false
        }
        return true
    }
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        return true
    }
}

//MARK:- View Model Delgate Methods
extension VerificationCodeVC: EmailPhoneVerficationViewModelDelegate {
    
    func updateFirebaseToken(_manager: EmailPhoneVerficationViewModel, updatedSuccessfully message: String) {
        Utils.hideLoading()
        NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
        if let vc = self.navigationController?.hasViewController(ofKind: ProfileViewController.self) {
            self.navigationController?.popToViewController(vc, animated: true)
        }else {
            self.dismiss(animated: true, completion: nil)
        }
        
        
        
        
        
        // Need to update further action here
       // self.delegate?.updateFirebaseToken(_manager: self, updatedSuccessfully: message)
    }
    
    func updateFirebaseToken(_manager: EmailPhoneVerficationViewModel, firebaseDidGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
    
    func verifyUser(_manager: EmailPhoneVerficationViewModel, didVerifiedUserSucessfully message: String) {
        if self.isComingfromUpdatePhoneeNumberPage {
            if isComingForUpdateEmail {
                Utils.hideLoading()
                let storyboard = AppStoryboard.Profile.instance
                let emailVC = storyboard.instantiateViewController(withIdentifier: "ResetEmailVC") as! ResetEmailVC
                emailVC.hidesBottomBarWhenPushed = true
                emailVC.otp = viewModel.verficationManager.verifyOtpReqModel.upv_otp
                self.navigationController?.pushViewController(emailVC, animated: true)
            } else if self.isUpdateMOBILENumber {
                NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
                self.navigationController?.popToRootViewController(animated: true)
            } else {
                NotificationCenter.default.post(name: .YKNotifyUpdateMobile, object: nil)
                self.navigationController?.popViewController(animated: true)
            }
        } else {

            viewModel.updateFirebaseToken()
        }
    }
    
    func verifyUser(_manager: EmailPhoneVerficationViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
    
    func resendOtpForUpdatedNumber(_manager: EmailPhoneVerficationViewModel, didResentCodeSucessfully message: String) {
        Utils.hideLoading()
        self.startOtpTimer()
    }
   
    func verifyUpdateUserDetailsVerificationCode(_viewModel: EmailPhoneVerficationViewModel, didVerifyCodeSucessfully message: String) {
        Utils.hideLoading()
    }
    
    func verifyEmailVerificationCode(_viewModel: EmailPhoneVerficationViewModel, didVerifyCodeSucessfully message: String) {
        Utils.hideLoading()
        openRegisterVC(isComingFromLogin: true)
    }
    
    func verficationCodeSent(_viewModel: EmailPhoneVerficationViewModel, didSentVerficationCodeSucessfully message: String) {
        Utils.hideLoading()
        self.showToast(withMessage: message)
        startOtpTimer()
    }
    
    func verficationCodeSent(_viewModel: EmailPhoneVerficationViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
    }
    
    func signupManger(_manager: EmailPhoneVerficationViewModel, didSignupSuccessfully message: String) {
        Utils.hideLoading()
        UserDeafultData.referalToken  = nil
        self.dismiss(animated: true, completion: nil)
    }
    
    func signupManger(_manager: EmailPhoneVerficationViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
}

