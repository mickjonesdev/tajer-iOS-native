import UIKit

class UserResetPswrdVC: BaseVC {
    
    //MARK:- IBOUTLETS
    @IBOutlet weak var newPswrdTxt: CustomTextFieldView!
    @IBOutlet weak var confrmPswrdTxt: CustomTextFieldView!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var headerTxt: UILabel!
    @IBOutlet weak var backBtn: UIButton!
    
    lazy var txtFldNewPaswrd: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldConfirmPaswrd: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    //MARK:- VARIABLES
    lazy private var viewModel = { return UserVM() }()
    var tempToken = ""
    var tempUserId = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupUI()
        
        // Do any additional setup after loading the view.
    }
    
    //MARK:- SETUP UI
    fileprivate func _setupUI() {
        headerTxt.text = "app_reset_password".localized
        newPswrdTxt.txtFld.placeholder = "app_caption_new_password".localized
        confrmPswrdTxt.txtFld.placeholder = "app_confirm_password".localized
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.setTitleColor(UIColor.white, for: .normal)
        submitBtn.backgroundColor = UIColor.userAunteticationPageColor
        submitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        headerTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 19.0)
        newPswrdTxt.txtFld.isSecureTextEntry = true
        confrmPswrdTxt.txtFld.isSecureTextEntry = true
    }
    
    private func _addTextField(txtFld: YKFilledTextField, container : UIView, placeHolder: String) {
        txtFld.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtFld.label.text = placeHolder
        container.backgroundColor = defaultBackgroundColor
        container.addSubview(txtFld)
        txtFld.autoPinEdgesToSuperviewEdges()
        txtFld.leadingAssistiveLabel.textColor = .red
    }
    
    
    //MARK:- Button Actions
    @IBAction func submitBtnPress(_ sender: Any) {
        if newPswrdTxt.txtFld.isEmpty{
            self.showAlert(message: "app_please_enter_your_new_password".localized)
            return
        }
        
        if newPswrdTxt.txtFld.isValidPassword {
            self.showAlert(message: "app_your_password_must_be_eight_characters".localized)
            return
        }
        
        if confrmPswrdTxt.txtFld.isEmpty{
            self.showAlert(message: "app_please_enter_your_confirm_password".localized)
            return
        }
        
        if newPswrdTxt.txtFld.text! != confrmPswrdTxt.txtFld.text! {
            self.showAlert(message: "app_confirm_password_does_not_match".localized)
            return
        }
        resetPasswordAPI()
    }
    
    @IBAction func backBtnPress(_ sender: Any) {
        
        
        navigationController?.popToViewController(ofClass: ForgotPswrdVC.self)
    }
}

//MARK:- API METHODS

extension UserResetPswrdVC {
    func resetPasswordAPI() {
        Utils.showLoading(forTargetVC: self)
        viewModel.resetPassword(new_pwd: newPswrdTxt.txtFld.text ?? "", confirm_pwd: confrmPswrdTxt.txtFld.text ?? "", user_id: tempUserId, token: tempToken) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    currentViewController?.showToast(withMessage: message ?? "")
                    
                    
                    self.navigationController?.popToViewController(ofClass: ForgotPswrdVC.self)
                } else {
                    self.showAlert(message: message)
                }
            }
        }
    }
}
