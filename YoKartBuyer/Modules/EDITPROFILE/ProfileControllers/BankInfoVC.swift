import UIKit

class BankInfoVC: BaseVC {
    
    @IBOutlet weak var bankDetailsTxtView: UITextView!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var bankNameView: CustomTextFieldView!
    @IBOutlet weak var accountHolderView: CustomTextFieldView!
    @IBOutlet weak var accountNumberView: CustomTextFieldView!
    @IBOutlet weak var ifscCodeView: CustomTextFieldView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    // MARK:- Variables
    var bankDetails: BankInfoModel?
    var isUpdateBankInfo:((Bool) -> ())? = nil
    
    lazy var viewModel : BankInfoViewModel = {
        return BankInfoViewModel(withDelegate: self)
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewUI()
        setupData()
        bankDetailsTxtView.delegate = self
        self.setupHeaderView()
        _setupPlaceHolderData()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_bank_info")
    }

    
    fileprivate func _setupPlaceHolderData() {
//        bankNameView.txtFld.label.text = "app_caption_bank_name".localized
//        accountHolderView.txtFld.label.text = "app_caption_account_holder_name".localized
//        accountNumberView.txtFld.label.text = "app_caption_account_number".localized
//        ifscCodeView.txtFld.label.text = "app_caption_ifsc_code".localized
        
        
        addTextField(customView: bankNameView, placeholder: "app_caption_bank_name".localized)
        addTextField(customView: accountHolderView, placeholder: "app_caption_account_holder_name".localized)
        addTextField(customView: accountNumberView, placeholder: "app_caption_account_number".localized)
        addTextField(customView: ifscCodeView, placeholder: "app_caption_ifsc_code".localized)
        
        
        bankNameView.backgroundColor = .clear
        accountHolderView.backgroundColor = .clear
        accountNumberView.backgroundColor = .clear
        ifscCodeView.backgroundColor = .clear
    }
    
    
    private func addTextField(customView: CustomTextFieldView, placeholder: String) {
        customView.txtFld.delegate = self
        customView.txtFld.placeholder = placeholder
    }
    func viewUI(){
        self.view.backgroundColor = UIColor.baggroundColor
        //navigationItem.title = "app_bank_info".localized
        bankDetailsTxtView.layer.cornerRadius = 2
        bankDetailsTxtView.layer.masksToBounds = true
        bankDetailsTxtView.layer.borderWidth = 0.4
        bankDetailsTxtView.layer.borderColor = UIColor.lightGray.cgColor
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        submitBtn.backgroundColor = UIColor.buttonbagroundColor
        submitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
    }
    
    func setupData(){
        
        viewModel.controller.bankInfoModel.ub_account_holder_name = bankDetails?.ub_account_holder_name
        viewModel.controller.bankInfoModel.ub_account_number = bankDetails?.ub_account_number
        viewModel.controller.bankInfoModel.ub_bank_name = bankDetails?.ub_bank_name
        viewModel.controller.bankInfoModel.ub_ifsc_swift_code = bankDetails?.ub_ifsc_swift_code
        viewModel.controller.bankInfoModel.ub_bank_address = bankDetails?.ub_bank_address
        viewModel.controller.bankInfoModel.ub_user_id = bankDetails?.ub_user_id
        
        bankNameView.txtFld.text = bankDetails?.ub_bank_name
        accountHolderView.txtFld.text = bankDetails?.ub_account_holder_name
        accountNumberView.txtFld.text = bankDetails?.ub_account_number
        ifscCodeView.txtFld.text = bankDetails?.ub_ifsc_swift_code

        if bankDetails?.ub_bank_address == nil {
            bankDetailsTxtView.text = "app_caption_bank_address".localized
            bankDetailsTxtView.textColor = UIColor.lightGray
        } else {
            bankDetailsTxtView.text = bankDetails?.ub_bank_address ?? ""
            bankDetailsTxtView.textColor = .black
        }
    }
    
    //MARK:- Validations
    func showValidationsErrors() {
        bankNameView.txtFld.leadingAssistiveLabel.text = viewModel.bankNameTF.error?.localizedDescription
        accountHolderView.txtFld.leadingAssistiveLabel.text = viewModel.accountHolderNameTF.error?.localizedDescription
        accountNumberView.txtFld.leadingAssistiveLabel.text = viewModel.accountNumberTF.error?.localizedDescription
        ifscCodeView.txtFld.leadingAssistiveLabel.text = viewModel.ifscCodeTF.error?.localizedDescription
    }
    
    func _apiCalls() {
        do {
            try viewModel.updateBankInformation()
        } catch {
            showValidationsErrors()
        }
    }
    
    @IBAction func submitBtnActn(_ sender: Any) {
        
        _apiCalls()
    }
}

//MARK:- Textview Delegate Methods
extension BankInfoVC : UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == UIColor.lightGray {
            textView.text = nil
            textView.textColor = UIColor.black
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "app_caption_bank_address".localized
            textView.textColor = UIColor.lightGray
        } else {
            viewModel.setupBankInfoData(value: bankDetailsTxtView.text, textfieldtype: .bankAdress)
        }
    }
}


//MARK:- UITextFieldDelegate

extension BankInfoVC: UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if let text = textField.text as NSString? {
            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
            if textField == bankNameView.txtFld {
                bankNameView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.bankNameTF.error = nil
                viewModel.setupBankInfoData(value: txtAfterUpdate, textfieldtype: .bankName)
                
            } else if (textField == accountHolderView.txtFld) {
                accountHolderView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.accountHolderNameTF.error = nil
                viewModel.setupBankInfoData(value: txtAfterUpdate, textfieldtype: .holderName)
                
            } else if (textField == accountNumberView.txtFld) {
                accountNumberView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.accountNumberTF.error = nil
                viewModel.setupBankInfoData(value: txtAfterUpdate, textfieldtype: .accountNumber)
            } else {
                ifscCodeView.txtFld.leadingAssistiveLabel.text = nil
                viewModel.ifscCodeTF.error = nil
                viewModel.setupBankInfoData(value: txtAfterUpdate, textfieldtype: .ifscCode)
            }
        }
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == bankNameView.txtFld {
            accountHolderView.txtFld.becomeFirstResponder()
        } else if (textField == accountHolderView.txtFld){
            accountNumberView.txtFld.becomeFirstResponder()
        } else if (textField == accountNumberView.txtFld){
            ifscCodeView.txtFld.resignFirstResponder()
        } else {
            bankDetailsTxtView.resignFirstResponder()
        }
        return false
    }
    
    func textFieldShouldClear(_ textField: UITextField) -> Bool {
        
        if textField == bankNameView.txtFld {
            viewModel.setupBankInfoData(value: nil, textfieldtype: .bankName)
        } else if (textField == accountHolderView.txtFld){
            viewModel.setupBankInfoData(value: nil, textfieldtype: .holderName)
        } else if (textField == accountNumberView.txtFld){
            viewModel.setupBankInfoData(value: nil, textfieldtype: .accountNumber)
        } else {
            viewModel.setupBankInfoData(value: nil, textfieldtype: .ifscCode)
        }
        
        return true
        
    }
    
}



//MARK:- ViewModels Delgate

extension BankInfoVC: BankInfoViewModelDelegate {
    func bankInfo(_viewModel: BankInfoViewModel, didAddBankInfoSuccessfully message: String) {
        Utils.hideLoading()
        self.showToast(withMessage: message)
        isUpdateBankInfo?(true)
        self.navigationController?.popViewController(animated: true)
    }
    
    func bankInfo(_viewModel: BankInfoViewModel, didGetErrorType error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
        
    }
}
extension BankInfoVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}


