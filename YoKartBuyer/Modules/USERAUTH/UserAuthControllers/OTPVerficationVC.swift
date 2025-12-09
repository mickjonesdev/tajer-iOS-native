//
//  OTPVerficationVC.swift
//  YoKartBuyer
//
//  Created by Mac on 2/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OTPVerficationVC: BaseVC {
    
    //MARK:- IBOUTLETS
    @IBOutlet weak var headerLabel: UILabel!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var infoLabel: UILabel!
    @IBOutlet weak var firsrOtpText: UITextField!
    @IBOutlet weak var secondOtpTxt: UITextField!
    @IBOutlet weak var thirdOTPTxt: UITextField!
    @IBOutlet weak var fourthOTPTxt: UITextField!
    @IBOutlet weak var notReciveLabel: UILabel!
    @IBOutlet weak var resendBtn: UIButton!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var updateView: UIView!
    @IBOutlet weak var orLabel: UILabel!
    @IBOutlet weak var headerViewHeight: NSLayoutConstraint!
    @IBOutlet weak var headerView: UIView!
    @IBOutlet weak var resendCodeTimerLbl: UILabel!
    @IBOutlet weak var timerStackView: UIStackView!
    @IBOutlet weak var sendOTPLabel: UILabel!
    
    
    //MARK:- Variables
    lazy private var viewModel = { return UserVM() }()
    var userPhoneNumber = ""
    var phoneStr = ""
    var dailCodeStr = ""
    var isComingConfigurePage = false
    var isComingfromUpdatePhoneeNumberPage = false
    var timer: Timer?
    var totalTime = 30
    var headerTitle = ""
    var isUpdateMOBILENumber = false
    var isComingForgotScreen = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if isComingfromUpdatePhoneeNumberPage == true {
            headerViewHeight.constant = 0
            headerView.isHidden = true
            self.title = "app_verify_otp".localized
            submitBtn.backgroundColor = .appThemeNavigationColor
        } else {
            headerViewHeight.constant = 74
            headerView.isHidden = false
            submitBtn.backgroundColor = .userAunteticationPageColor
        }
        _setupUI()
        _setupUserInterfaceView()
        startOtpTimer()
        
        // Do any additional setup after loading the view.
    }
    
    
    //MARK:- Setup UI Methods
    
    private func _closeView() {
        self.navigationController?.dismiss(animated: true)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        isComingConfigurePage = false
    }
    
    private func _setupUserInterfaceView() {
        if isComingConfigurePage == true {
            updateView.isHidden = false
        } else {
            updateView.isHidden = true
        }
        headerLabel.attributedText = "app_verification".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 19.0)!)
        typeLabel.attributedText = "app_mobile_verification".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
        infoLabel.attributedText = ("Please enter the verfication code sent to".localized + " " + userPhoneNumber).toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
        notReciveLabel.attributedText = "app_not_receive_verification_code".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
        
        resendBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        submitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        resendBtn.setTitle("app_resend".localized, for: .normal)
        submitBtn.setTitle("app_submit".localized, for: .normal)
        sendOTPLabel.attributedText = "app_send_otp_in".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
        
        // updateEmailBtn.setTitle("Update Email", for: .normal)
        // orLabel.text = "app_or".localized
        
    }
    
    private func startOtpTimer() {
        self.totalTime = 30
        self.timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
    }
    
    @objc func updateTimer() {
        print(self.totalTime)
        self.resendCodeTimerLbl.attributedText = self.timeFormatted(self.totalTime).toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!) // will show timer
        if totalTime != 0 {
            resendBtn.isUserInteractionEnabled = false
            resendBtn.alpha = 0.4
            timerStackView.isHidden = false
            totalTime -= 1  // decrease counter timer
        } else {
            resendBtn.isUserInteractionEnabled = true
            resendBtn.alpha = 1.0
            timerStackView.isHidden = true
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
    
    private func _setupUI() {
        setTextField(txtFLd: firsrOtpText)
        setTextField(txtFLd: secondOtpTxt)
        setTextField(txtFLd: thirdOTPTxt)
        setTextField(txtFLd: fourthOTPTxt)
        if #available(iOS 12.0, *) {
            firsrOtpText.textContentType = .oneTimeCode
        }
        self.firsrOtpText.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        
        
        //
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
    @objc func doneButtonClicked(_ sender: Any) {
        print("Doen button clickeddd")
        //loginUser()
    }
    
    func gotoReSetPswrdPage(userID : String) {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let pswrdResetVC = storyboard.instantiateViewController(withIdentifier: "UserResetPswrdVC") as! UserResetPswrdVC
        pswrdResetVC.tempUserId = userID
        pswrdResetVC.tempToken = viewModel.tempTokenForResetPswrd
        self.navigationController?.pushViewController(pswrdResetVC, animated: true)
    }
    
    
    override func viewDidAppear(_ animated: Bool) {
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.firsrOtpText.becomeFirstResponder()
        }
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
    
    
    @IBAction func backBtnPress(_ sender: Any) {
        if isComingConfigurePage == true {
            self.navigationController?.popViewController(animated: false)
        } else {
            self.navigationController?.popViewController(animated: true)
        }
        
    }
    
    @IBAction func resendBtnPress(_ sender: Any) {
        if isComingfromUpdatePhoneeNumberPage {
            resendOTpWhileUpdatingNumberAPI()
        } else {
            reSendOtpAPI()
        }
    }
    @IBAction func updateEmailBtnPress(_ sender: Any) {
        NotificationCenter.default.post(name: .YKNotifyConfigureScreen, object: nil)
        self.navigationController?.popViewController(animated: false)
    }
    
    @IBAction func submitBtnPress(_ sender: Any) {
        if firsrOtpText.isEmpty || secondOtpTxt.isEmpty || thirdOTPTxt.isEmpty || fourthOTPTxt.isEmpty {
            self.showAlert(message: "app_please_enter_valid_otp".localized)
            return
        }
        if isComingfromUpdatePhoneeNumberPage {
            if isUpdateMOBILENumber {
                validateOTPAPI(flag: "1", isUpdateAccount: true, isRecoverPswrd: 0)
            } else {
                validateOTPAPI(flag: "0", isUpdateAccount: true, isRecoverPswrd: 0)
            }
        } else {
            if isComingConfigurePage {
                validateOTPAPI(flag: "1", isUpdateAccount: true, isRecoverPswrd: 0)
                
            } else if (isComingForgotScreen == true) {
                validateOTPAPI(flag: "", isUpdateAccount: true, isRecoverPswrd: 1)
                
            } else {
                validateOTPAPI(flag: "0", isUpdateAccount: false, isRecoverPswrd: 0)
            }
        }
    }
}


//MARK:- Textfield Deleget

extension OTPVerficationVC : UITextFieldDelegate {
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

//verifyOTP(flge: flge, user_id: user_id, upv_otp: upv_otp
//MARK:- API Method

extension OTPVerficationVC {
    func validateOTPAPI(flag : String,isUpdateAccount : Bool,isRecoverPswrd : Int) {
        let OtpTxt = ("\(firsrOtpText.text!)\(secondOtpTxt.text!)\(thirdOTPTxt.text!)\(fourthOTPTxt.text!)")
        let UserID = UserDeafultData.UserID ?? ""
        Utils.showLoading(forTargetVC: self)
        viewModel.verifyOTP(flge: flag, user_id: UserDeafultData.UserID?.toInt ?? 0, upv_otp: OtpTxt.toInt!, isUpdateNumber: isUpdateAccount, recoverPwd: isRecoverPswrd) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    if self.isComingfromUpdatePhoneeNumberPage {
                        if self.isUpdateMOBILENumber {
                            NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
                            self.navigationController?.popToRootViewController(animated: true)
                        } else {
                            NotificationCenter.default.post(name: .YKNotifyUpdateMobile, object: nil)
                            self.navigationController?.popViewController(animated: true)
                        }
                    } else {
                        if self.isComingForgotScreen {
                            self.gotoReSetPswrdPage(userID: UserID)
                        } else {
                            self.updateFirebaseToken()
                        }
                    }
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            }
        }
    }
  
    func updateFirebaseToken(){
        Utils.showLoading(forTargetVC: self)
        viewModel.updateFirebaseToken(deviceToken: UserDeafultData.firebaseToken ?? "", deviceOs: 2, userType: "1") { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    
                    
                    if let vc = self.navigationController?.hasViewController(ofKind: ProfileViewController.self) {
                        //self.navigationController?.popToViewController(vc, animated: true)
                        if let delegate = UIApplication.shared.delegate as?AppDelegate{
                            DispatchQueue.main.async {
                                Utils.hideLoading(forTargetVC: self)
                                delegate.setMainRootView()
                            }
                        }
                    }else {
                      
                        self._closeView()
                    }
                    NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
                } else {
                    self.showAlert(message: message)
                }
            } else {
                self.showAlert(message: message)
            }
        }
    }
    
    func reSendOtpAPI() {
        Utils.showLoading(forTargetVC: self)
        viewModel.resendOTP(userId: UserDeafultData.UserID ?? "") { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success{
                    self.startOtpTimer()
                    self.showAlert(message: message)
                } else {
                    self.showAlert(message: message)
                }
                
            } else {
                self.showAlert(message: message)
            }
        }
    }
    
    func resendOTpWhileUpdatingNumberAPI() {
        Utils.showLoading(forTargetVC: self)
        let countryInfo = IsoCountryCodes.searchByCallingCode(dailCodeStr).first
        let isoCode = countryInfo?.alpha2.lowercased() ?? ""
        viewModel.resendOTPUpdateNumber(user_phone: phoneStr, user_dial_code: dailCodeStr, user_country_iso: isoCode) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                   self.startOtpTimer()
                    self.showAlert(message: message)
                } else {
                    self.showAlert(message: message)
                }
            }
            self.showAlert(message: error.debugDescription)
        }
    }
    
    
}

//MARK:- Stop Copy Paste


