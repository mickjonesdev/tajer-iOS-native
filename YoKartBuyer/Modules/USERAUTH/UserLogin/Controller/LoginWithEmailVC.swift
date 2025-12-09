//import Foundation
//import UIKit
//
//class LoginWithEmailVC: BaseVC {
//
//    //MARK:- Variables
//    @IBOutlet private weak var headerTitle: UILabel!
//    @IBOutlet private weak var passwordTxtView: CustomTextFieldView!
//    @IBOutlet private weak var forgotPswrBtn: UIButton!
//    @IBOutlet private weak var btnLoginUser: UIButton!
//    @IBOutlet private weak var backBtn: UIButton!
//    @IBOutlet private weak var btnLoginUserBottomAnchor: NSLayoutConstraint!
//    
//    //MARK:- Variables
//    var emailId: String?
////    lazy var viewModel : LoginWithEmailViewModel = {
////        return LoginWithEmailViewModel(withDelegate: self, delegateVC: self)
////    }()
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        _setupView()
//        _setupNavigationUI()
//    }
//    
//    private func _setupNavigationUI() {
//        navigationController?.navigationBar.barTintColor = .appThemeNavigationColor
//        navigationController?.navigationBar.tintColor = .headerTextColor
//        navigationItem.title = "app_login".localized
//        navigationItem.backBarButtonItem = UIBarButtonItem(title: " ", style: .plain, target: nil, action: nil)
//        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(notification:)), name: UIResponder.keyboardWillShowNotification, object: nil)
//        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(notification:)), name: UIResponder.keyboardWillHideNotification, object: nil)
//    }
//    
//    private func _setupView() {
//        backBtn.setImage(UIImage(named: "back")?.imageFlippedForRightToLeftLayoutDirection(), for: .normal)
//        headerTitle.attributedText = "app_enter_your_password".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansExtraBold, size: 22.0)!).addForgroundColor(UIColor.userAunteticationPageColor).addLineSpacing(4)
//
//        self.passwordTxtView.txtFld.delegate = self
//        self.passwordTxtView.txtFld.isSecureTextEntry = true
//
//        self.passwordTxtView.btnTextFieldStatus.isHidden = false
//        self.passwordTxtView.txtFld.label.text = LoginFields.password.title
//        self.passwordTxtView.txtFld.textColor = .userAunteticationPageColor
//        self.passwordTxtView.txtFld.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
//                                              for: .editingChanged)
//        self.passwordTxtView.txtFld.keyboardToolbar.doneBarButton.setTarget(self, action: #selector(doneButtonClicked))
//        self.passwordTxtView.becomeFirstResponder()
//        
////        forgotPswrBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
////        forgotPswrBtn.setTitle("app_forgot_pass".localized, for: .normal)
////        forgotPswrBtn.setTitleColor(UIColor.userAunteticationPageColor, for: .normal)
//        
//        
//        let btnAttributes : [NSAttributedString.Key: Any] = [
//            NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 17.0)!,
//            NSAttributedString.Key.foregroundColor: UIColor.buttonbagroundColor,
//            NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue]
//        
//        forgotPswrBtn.setAttributedTitle(NSMutableAttributedString(
//            string: "app_forgot_pass".localized, attributes: btnAttributes), for: .normal)
//        
//        btnLoginUser.backgroundColor = .buttonbagroundColor
//        btnLoginUser.setTitle("app_continue".localized, for: .normal)
//        btnLoginUser.setTitleColor(.white, for: .normal)
//        btnLoginUser.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
//        
//        self.viewModel.manager.loginModel.username = emailId
//    }
//        
//    private func refreshView() {
//        self.passwordTxtView.txtFld.text = ""
//        self.viewModel.viewTextFieldPassword.error = nil
//        viewModel.setupModelData(value: "", txtFieldType: .password)
//    }
//    
//    func formDidGetError() {
//        if viewModel.viewTextFieldPassword.error != nil {
//            self.passwordTxtView.txtFld.leadingAssistiveLabel.text = viewModel.viewTextFieldPassword.error?.localizedDescription
//        }
//    }
//    
//    fileprivate func showAlertForVerificationLink(message: String) {
//        
//        let alert = UIAlertController(title: "app_verification".localized, message: message, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: nil))
//        alert.addAction(UIAlertAction(title: "app_click_here".localized, style: .default, handler: { (action) in
//           // self.viewModel.resendLink()
//        }))
//        self.present(alert, animated: true)
//    }
//    
//    private func _closeView() {
//        self.navigationController?.dismiss(animated: true)
//    }
//    
//    //MARK:- NSNotification
//    @objc private func keyboardWillShow(notification: NSNotification) {
//        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
//            if  self.btnLoginUserBottomAnchor.constant == 30 {
//                self.btnLoginUserBottomAnchor.constant += keyboardSize.height
//                UIView.animate(withDuration: 0.5) {
//                    self.view.layoutIfNeeded()
//                }
//            }
//        }
//    }
//
//    @objc private func keyboardWillHide(notification: NSNotification) {
//        self.btnLoginUserBottomAnchor.constant = 30
//        UIView.animate(withDuration: 0.5) {
//            self.view.layoutIfNeeded()
//        }
//    }
//    
//    //MARK:- IBAction
//    @objc func doneButtonClicked(_ sender: Any) {
//        print("Doen button clickeddd")
//        viewModel.tryValidateLoginForm()
//    }
//    
//    //MARK:- UIButton Action's
//    @IBAction func signInBtn(_ sender: Any) {
//        viewModel.tryValidateLoginForm()
//    }
//    
//    @IBAction func backBTn(_ sender: Any) {
//        self.navigationController?.popViewController(animated: true)
//    }
//    
//    @IBAction func btnForgotPassword(_ sender: Any) {
//        openForgotPasswordVC()
//    }
//}
//
////MARK:- View Model Delegate Methods
//
//extension LoginWithEmailVC: LoginWithEmailViewModelDelegate {
//    
//    func login(_ viewModel: LoginWithEmailViewModel, didLoginSuccessfully message: String) {
//        NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
//        self._closeView()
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
//
////MARK:- UITEXT_FIELD_DLEEGATE
//
//extension LoginWithEmailVC: UITextFieldDelegate {
//    
//    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
//        if let text = textField.text as NSString? {
//            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
//            print(txtAfterUpdate)
//            passwordTxtView.txtFld.leadingAssistiveLabel.text = nil
//            self.viewModel.viewTextFieldPassword.error = nil
//            viewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .password)
//        }
//        return true
//    }
//    
//    @objc func textFieldDidChange(_ textField: UITextField) {
//         if textField == passwordTxtView.txtFld {
//            viewModel.viewTextFieldPassword.error = nil
//            viewModel.setupModelData(value: textField.text ?? "", txtFieldType: .password)
//            self.passwordTxtView.txtFld.leadingAssistiveLabel.text = viewModel.viewTextFieldPassword.error?.localizedDescription
//        }
//    }
//    
//    func textFieldDidBeginEditing(_ textField: UITextField) {
//         if textField == passwordTxtView.txtFld {
//            viewModel.viewTextFieldPassword.error = nil
//            self.passwordTxtView.txtFld.leadingAssistiveLabel.text = viewModel.viewTextFieldPassword.error?.localizedDescription
//        }
//    }
//}
//


