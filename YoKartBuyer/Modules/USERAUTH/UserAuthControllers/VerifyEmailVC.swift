import UIKit

class VerifyEmailVC: BaseVC {
    @IBOutlet weak var headerLabel: UILabel!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var confirmEmailContainer: CustomTextFieldView!
    @IBOutlet weak var emailContainer: CustomTextFieldView!
    
    lazy private var viewModel = { return UserVM() }()
    lazy var txtFldEmail: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldConfirmEmail: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupUI()
    }
    
    fileprivate func _setupUI() {
        self.navigationItem.title = "app_update_email".localized
//        emailTxt.placeholder = "app_caption_new_email".localized
//        confirmEmailTxt.placeholder = "app_caption_confirm_new_email".localized
        submitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        submitBtn.backgroundColor = UIColor.userAunteticationPageColor
//        emailTxt.selectedTitleColor = UIColor.appThemeNavigationColor
//        confirmEmailTxt.selectedTitleColor = UIColor.appThemeNavigationColor
//        emailTxt.titleColor = UIColor.appThemeNavigationColor
//        confirmEmailTxt.titleColor = UIColor.appThemeNavigationColor
        
        _addTextField(txtFld: emailContainer.txtFld, container: emailContainer, placeHolder: "app_caption_new_email".localized)
        _addTextField(txtFld: confirmEmailContainer.txtFld, container: confirmEmailContainer, placeHolder: "app_caption_confirm_new_email".localized)
    }
    
    private func _addTextField(txtFld: YKFilledTextField, container : UIView, placeHolder: String) {
        txtFld.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtFld.label.text = placeHolder
        container.backgroundColor = defaultBackgroundColor
        container.addSubview(txtFld)
        txtFld.autoPinEdgesToSuperviewEdges()
    }
    
    @IBAction func backBtnPress(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func sumbitBtnPress(_ sender: Any) {
        if emailContainer.txtFld.isEmpty{
            showAlert(message: "app_please_enter_your_new_email".localized)
            return
        }
        
        if !emailContainer.txtFld.isValidEmail{
            showAlert(message: "app_please_enter_valid_email".localized)
            return
        }
        
        if confirmEmailContainer.txtFld.isEmpty{
            showAlert(message: "app_please_enter_confirm_email".localized)
            return
        }
        
        if emailContainer.txtFld.text! != confirmEmailContainer.txtFld.text! {
            showAlert(message: "app_confirm_email_does_not_match".localized)
            return
        }
        verifyEmailApi()
    }
}

//MARK:- API Method
extension VerifyEmailVC {
    func verifyEmailApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.verifyEmail(new_email: emailContainer.txtFld.text ?? "", conf_new_email: confirmEmailContainer.txtFld.text ?? "") { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success {
                    self.showAlert(message: message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
                        UserDeafultData.loginToken = nil
                        self.updateFirebaseToken()
                    })
                }else{
                   self.showAlert(message: message)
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
                    NotificationCenter.default.post(name: .YKUserSucessLogin, object: nil)
                    self.navigationController?.dismiss(animated: true)
                } else {
                    self.showAlert(message: message)
                }
            } else {
                self.showAlert(message: message)
            }
        }
    }
}


