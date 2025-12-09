import UIKit
import PureLayout

class SignupCell: UITableViewCell {
    
    // MARK: - IBOUTLET's
//    @IBOutlet weak var viewTextFieldContainer : UIView!
    
    @IBOutlet weak var lblSignUpTitle: UILabel!
    @IBOutlet weak var signUpView: MSBView!
    @IBOutlet weak var signupStack: UIStackView!
    @IBOutlet weak var signupTF: UITextField!
    @IBOutlet weak var signupAlertLbl: UILabel!
    
    @IBOutlet weak var btnTogglePassword : MSBButton!
    
    //MARK:- VARIABLES
    var viewModel: RegisterFieldsTVCellViewModel?
    var confrimPasswordVM: RegisterFieldsTVCellViewModel?
    var delegate: UpdateTableviewDelegate?
    
    // MARK: - Cell_Default_Methods
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCellUI()
        _addTextField()
        signupTF.delegate = self
    }
    
    // MARK: - General_Methods
    private func setupCellUI() {
        signupAlertLbl.textColor = .red
        signupAlertLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14)

        btnTogglePassword.setImage(UIImage(named: "pswrd_view"), for: .normal)
        contentView.backgroundColor = UIColor.white
        
        signupTF.textColor = .userAunteticationPageColor
        lblSignUpTitle.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        
        if(Device.IS_IPHONE) {
            signupTF.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 13.0)
        } else {
            signupTF.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 20.0)
        }
    }
    
    private func _addTextField() {
        signupTF.backgroundColor = UIColor.white
        signupTF.autoPinEdgesToSuperviewEdges()
    }
    
    func setCellData(withCellViewModel cellVM: RegisterFieldsTVCellViewModel, confirmPasswordCellVM : RegisterFieldsTVCellViewModel? = nil) {
        self.viewModel = cellVM
        self.confrimPasswordVM = confirmPasswordCellVM
       // txtFldSignupDetail.label.text = cellVM.fieldType.title
        signupTF.text = viewModel?.textValue
        lblSignUpTitle.text = cellVM.fieldType.title
        signupTF.placeholder = cellVM.fieldType.placeHolder
        if viewModel?.fieldType == .password {
            confirmPasswordCellVM?.errorSetBlock = setTextFieldError
            setTextFieldError(confirmPasswordCellVM?.error)
        }
        cellVM.errorSetBlock = setTextFieldError
        setTextFieldError(cellVM.error)
        
        btnTogglePassword.isHidden = !cellVM.fieldType.isSecureTextEntry
        btnTogglePassword.addTarget(self, action: #selector(buttonTogglePassword), for: .touchUpInside)
        setupSecureTextIndication(cellVM.isSecureText)
        
        signupTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
        
        signupTF.keyboardType = cellVM.fieldType.keyboardType
        signupTF.isSecureTextEntry = cellVM.isSecureText
        
    }
    
    func setTextFieldError( _ error: Error?) {
        guard error != nil else { return }
        signupAlertLbl.text = error?.localizedDescription
        signupAlertLbl.isHidden = false
        signupAlertLbl.textColor = .red
        signUpView.borderColor = .red
        self.delegate?.tableviewReload()
    }
    
    func setupSecureTextIndication(_ isSecure: Bool) {
        let imageName = isSecure ? "pswrd_view" : "pswrd_hide"
        btnTogglePassword.setImage(UIImage(named: imageName), for: .normal)
        signupTF.isSecureTextEntry = isSecure
    }
    
    @objc func buttonTogglePassword(sender: UIButton!) {
        viewModel?.isSecureText.toggle()
        let isSecure = viewModel?.isSecureText ?? false
        setupSecureTextIndication(isSecure)
    }
}

// MARK: - UITEXT_FIELD_DELEGATE
extension SignupCell : UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        signupAlertLbl.isHidden = true
        signUpView.borderColor = .systemGray2
        self.delegate?.tableviewReload()
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        btnTogglePassword.isHidden = true
        if (viewModel?.fieldType == .password || viewModel?.fieldType == .confirm_password) && !textField.isEmpty{
            btnTogglePassword.isHidden = false
        }
        self.confrimPasswordVM?.error = nil
        viewModel?.error = nil
        viewModel?.textValue = textField.text
        signUpView.borderColor = .systemGray2
        signupAlertLbl.isHidden = true
        self.reloadInputViews()
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        
        if viewModel?.fieldType == .username {
            if (string == " ") {
                return false
            }
            return  true
        }
        return  true
    }
}

