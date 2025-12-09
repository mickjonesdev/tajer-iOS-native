import UIKit
class ResetPasswordVC: BaseVC {
    
    //MARK:- IBOUTLETS
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var currentPswrdView: CustomTextFieldView!
    @IBOutlet weak var confirmPswrdView: CustomTextFieldView!
    @IBOutlet weak var newPasswordView: CustomTextFieldView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- VARIABLES
    lazy var viewModel : ChangePasswordViewModel = {
        return ChangePasswordViewModel(withDelegate: self)
    }()
    
    var isComingForForgotModule: Bool? = false
    var tempToken = ""
    
    override func viewDidLoad() {
        _setupUI()
        self.setupHeaderView()
        super.viewDidLoad()
        //_setupNavigationUI()
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }
    func setupHeaderView(){
            headerView.delegate = self
            headerView.setTitleHeader(title: "app_change_password")
        }

    

    private func _setupNavigationUI() {
        navigationItem.title = "app_change_password".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    private func _setupUI() {
        currentPswrdView.txtFld.placeholder = "app_caption_current_password".localized
        newPasswordView.txtFld.placeholder = "app_caption_new_password".localized
        confirmPswrdView.txtFld.placeholder = "app_confirm_password".localized
      
        setupTextField(view: currentPswrdView)
        setupTextField(view: confirmPswrdView)
        setupTextField(view: newPasswordView)
        
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        submitBtn.backgroundColor = UIColor.buttonbagroundColor
        submitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
    }
    
    private func setupTextField(view: CustomTextFieldView) {
        view.txtFld.delegate = self
        view.txtFld.isSecureTextEntry = true
        view.btnTextFieldStatus.isHidden = false
    }
    
    func showValidationsErrors() {
        currentPswrdView.txtFld.leadingAssistiveLabel.text = viewModel.currentPswrdTF.error?.localizedDescription
        newPasswordView.txtFld.leadingAssistiveLabel.text = viewModel.newPswrdTF.error?.localizedDescription
        confirmPswrdView.txtFld.leadingAssistiveLabel.text = viewModel.confirmPswrdTF.error?.localizedDescription
    }
    
    func _apiCalls() {
        do {
            try viewModel.userchangePassword()
        } catch {
            showValidationsErrors()
        }
    }
    
    //MARK:- BUTTON ACTIONS
    @IBAction func sumbitBtnActn(_ sender: Any) {
        _apiCalls()
    }
}

//MARK: Change Password ViewModel
extension ResetPasswordVC: ChangePasswordVMDelegate {
    func changePassword(_viewModel: ChangePasswordViewModel, didChangePswrdSudccessfully message: String) {
        Utils.hideLoading()
        self.showToast(withMessage: message)
        self.navigationController?.popViewController(animated: true)
    }
    
    func changePassword(_viewModel: ChangePasswordViewModel, didGetErrorType error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
    }
}


//MARK:- UITextFieldDelegate

extension ResetPasswordVC: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if let text = textField.text as NSString? {
            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
            if textField == currentPswrdView.txtFld {
                currentPswrdView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.currentPswrdTF.error = nil
                viewModel.setModelData(value: txtAfterUpdate, textFieldType: .currentPswrd)
                
            } else if (textField == newPasswordView.txtFld) {
                newPasswordView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.newPswrdTF.error = nil
                viewModel.setModelData(value: txtAfterUpdate, textFieldType: .newPaswrd)
                
            } else if (textField == confirmPswrdView.txtFld) {
                confirmPswrdView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.confirmPswrdTF.error = nil
                viewModel.setModelData(value: txtAfterUpdate, textFieldType: .confirmPswrd)
            }
        }
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == currentPswrdView.txtFld {
            newPasswordView.txtFld.becomeFirstResponder()
        } else if (textField == newPasswordView.txtFld){
            confirmPswrdView.txtFld.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        return false
    }
    
    func textFieldShouldClear(_ textField: UITextField) -> Bool {
        
        if textField == currentPswrdView.txtFld {
            viewModel.setModelData(value: nil, textFieldType: .currentPswrd)
        } else if (textField == newPasswordView.txtFld){
            viewModel.setModelData(value: nil, textFieldType: .newPaswrd)
        } else {
            viewModel.setModelData(value: nil, textFieldType: .confirmPswrd)
        }
        return true
        
    }
    
}
extension ResetPasswordVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
