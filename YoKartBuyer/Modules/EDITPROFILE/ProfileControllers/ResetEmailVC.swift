//
//  ResetEmailVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/12/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit


//MARK:- Protocol Delgate
protocol resetEmailDelegate: AnyObject {
    func emailReset(_ resetEmail: ResetEmailVC)
}

class ResetEmailVC: BaseVC {
    
    @IBOutlet weak var newEmailView: CustomTextFieldView!
    @IBOutlet weak var confirmEmailView: CustomTextFieldView!
    @IBOutlet weak var passwordView: CustomTextFieldView!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
        
    ///Custom TextFiels
//    private lazy var tfNewEmail: YKFilledTextField = {
//        let textField = Utils.getMDCFilledTextField()
//        textField.delegate = self
//        textField.returnKeyType = .done
//        return textField
//    }()
//
//    private lazy var tfconfirmEmail: YKFilledTextField = {
//        let textField = Utils.getMDCFilledTextField()
//        textField.delegate = self
//        textField.returnKeyType = .done
//        return textField
//    }()
//
//    private lazy var tfPswrd: YKFilledTextField = {
//        let textField = Utils.getMDCFilledTextField()
//        textField.delegate = self
//        textField.returnKeyType = .done
//        textField.textContentType = .password
//        textField.isSecureTextEntry = true
//        return textField
//    }()
    
    //MARK:- Variables
    
    var delegate : resetEmailDelegate?
    var otp: Int?
    
    lazy var viewModel : ChangeEmailViewModel = {
        return ChangeEmailViewModel(withDelegate: self)
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        passwordView.btnTextFieldStatus.isHidden = false
        passwordView.txtFld.textContentType = .password
        passwordView.txtFld.isSecureTextEntry = true
        //_setupNavigationUI()
        self.setupHeaderView()
        _setupViewUI()
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }
    func setupHeaderView(){
        headerView.delegate = self
        if UserDeafultData.userEmail == nil || UserDeafultData.userEmail == "" {
            headerView.setTitleHeader(title: "app_update_email")
        } else {
            headerView.setTitleHeader(title: "app_change_email")
        }
        
    }

   

    private func _setupNavigationUI() {
        if UserDeafultData.userEmail == nil || UserDeafultData.userEmail == "" {
            self.navigationItem.title = "app_update_email".localized
        } else {
            self.navigationItem.title = "app_change_email".localized
        }
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    private func _setupViewUI() {
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        submitBtn.backgroundColor = UIColor.buttonbagroundColor
        submitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        addTextField(customView: newEmailView, placeholder: "app_caption_new_email".localized)
        addTextField(customView: confirmEmailView, placeholder: "app_caption_confirm_new_email".localized)
        addTextField(customView: passwordView, placeholder: UserDeafultData.userEmail == nil || UserDeafultData.userEmail == "" ? "app_caption_new_password".localized : "app_password".localized)
        newEmailView.btnTextFieldStatus.isHidden = true
        confirmEmailView.btnTextFieldStatus.isHidden = true
        viewModel.controller.emailFormModel.otp = self.otp
    }
    
    private func addTextField(customView: CustomTextFieldView, placeholder: String) {
        customView.txtFld.delegate = self
        customView.txtFld.placeholder = placeholder
    }
    
    func showValidationsError() {
        newEmailView.txtFld.leadingAssistiveLabel.text = viewModel.newEmailTF.error?.localizedDescription
        confirmEmailView.txtFld.leadingAssistiveLabel.text = viewModel.confirmEmailTF.error?.localizedDescription
        passwordView.txtFld.leadingAssistiveLabel.text = viewModel.PswrdTF.error?.localizedDescription
    }
    
    @IBAction func submitBtnActn(_ sender: Any) {
        do {
            try viewModel.changeUserEmail(email:  UserDeafultData.userEmail ?? "")
        } catch {
            showValidationsError()
        }
    }
}

//MARK:- Delegate Method
extension ResetEmailVC: ChangeEmailVMDelegate {
    func changeEmail(_viewModel: ChangeEmailViewModel, didChangeEmailSuccessfully message: String) {
        Utils.hideLoading()
        self.showToast(withMessage: message, duration: 2.0)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0, execute: {
            //self.navigationController?.popToRootViewController(animated: true)
            NotificationCenter.default.post(name: .profileTabBarSeleted, object: nil)
            self.navigationController?.popToRootViewController(animated: true)
        })
    }
    
    func changeEmail(_viewModel: ChangeEmailViewModel, didGetErrorType error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
        
    }
}
//MARK:- UITextFieldDelegate
extension ResetEmailVC: UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if let text = textField.text as NSString? {
            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
            if textField == newEmailView.txtFld {
                newEmailView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.newEmailTF.error = nil
                viewModel.setModelData(value: txtAfterUpdate, textFieldType: .newEmail)
                
            } else if (textField == confirmEmailView.txtFld) {
                confirmEmailView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.confirmEmailTF.error = nil
                viewModel.setModelData(value: txtAfterUpdate, textFieldType: .confirmEmail)
                
            } else if (textField == passwordView.txtFld) {
                passwordView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.PswrdTF.error = nil
                viewModel.setModelData(value: txtAfterUpdate, textFieldType: .password)
            }
        }
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == newEmailView.txtFld {
            confirmEmailView.txtFld.becomeFirstResponder()
        } else if (textField == confirmEmailView.txtFld){
            passwordView.txtFld.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        return false
    }
    
    func textFieldShouldClear(_ textField: UITextField) -> Bool {
        
        if textField == newEmailView.txtFld {
            viewModel.setModelData(value: nil, textFieldType: .newEmail)
        } else if (textField == confirmEmailView.txtFld){
            viewModel.setModelData(value: nil, textFieldType: .confirmEmail)
        } else {
            viewModel.setModelData(value: nil, textFieldType: .password)
        }
        return true
    }
}
extension ResetEmailVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
