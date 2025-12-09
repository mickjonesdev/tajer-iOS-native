import UIKit

//MARK:- Protocol Delgate
protocol WithdrawMoneyDelegate: class {
    func withdrawMoney(_ class: WithdrawVC)
}

class WithdrawVC: BaseVC,UITextFieldDelegate {
    
    lazy var txtFldAmount: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldBankName: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldAccountHolderName: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldAccountNumber: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldIFSCCode: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldFullName: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    @IBOutlet weak var AmountContainer: UIView!
    @IBOutlet weak var bankNameContainer: UIView!
    @IBOutlet weak var accountHolderNameContainer: UIView!
    @IBOutlet weak var accountNumberContainer: UIView!
    @IBOutlet weak var IFSCContainer: UIView!
    @IBOutlet weak var bamkAddrssTxt: UITextView!
    @IBOutlet weak var otherInfoTxt: UITextView!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var monryinValletKeyLbl: UILabel!
    @IBOutlet weak var priceValueLbl: UILabel!
    @IBOutlet weak var topHeaderView: UIView!
    @IBOutlet weak var withdrawView: MSBView!
    
    
    var walletMoney = Double()
    var walletAmt = ""
    var currencySymbol = ""
    var delegate : WithdrawMoneyDelegate?
    
    lazy private var viewModel = { return UserVM() }()
    
    override func viewDidLoad() {
        walletAmt = "$5000.60"
        super.viewDidLoad()
        self.navigationItem.title = "app_btn_withdraw".localized
        bankInfoApi()
        setupUI()
        _setupPlacehoderData()
    }
    
    private func _setupPlacehoderData() {
        monryinValletKeyLbl.textColor = UIColor.headerTextColor
        priceValueLbl.textColor = UIColor.headerTextColor
        topHeaderView.backgroundColor = UIColor.appThemeNavigationColor
        monryinValletKeyLbl.text = "app_money_in_your_wallet".localized
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.backgroundColor = UIColor.buttonbagroundColor
        submitBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        
        _addTextField(txtFld: txtFldAmount, container: AmountContainer, placeHolder: "app_hint_amount".localized)
        _addTextField(txtFld: txtFldBankName, container: bankNameContainer, placeHolder: "app_caption_bank_name".localized)
        _addTextField(txtFld: txtFldAccountNumber, container: accountNumberContainer, placeHolder: "app_caption_account_number".localized)
        _addTextField(txtFld: txtFldAccountHolderName, container: accountHolderNameContainer, placeHolder: "app_caption_account_holder_name".localized)
        _addTextField(txtFld: txtFldIFSCCode, container: IFSCContainer, placeHolder: "app_caption_ifsc_code".localized)
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.withdrawView.roundCorners(corners: [.topLeft,.topRight], radius: 32)
        }
    }
    
    private func _addTextField(txtFld: YKFilledTextField, container : UIView, placeHolder: String) {
        txtFld.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtFld.delegate = self
        txtFld.label.text = placeHolder
        container.backgroundColor = defaultBackgroundColor
        container.addSubview(txtFld)
        txtFld.autoPinEdgesToSuperviewEdges()
        txtFld.leadingAssistiveLabel.textColor = .red
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if(string == "," || string == "." ){
            
            if ((textField.text?.contains(","))! || (textField.text?.contains("."))!){
                return false
            }
        }
        return true
    }
    
    func setupUI(){
        priceValueLbl.text = currencySymbol + "" + walletAmt
        bamkAddrssTxt.layer.cornerRadius = 7
        bamkAddrssTxt.layer.masksToBounds = true
        bamkAddrssTxt.layer.borderColor = UIColor.lightGray.cgColor
        bamkAddrssTxt.layer.borderWidth = 0.5
        otherInfoTxt.layer.cornerRadius = 7
        otherInfoTxt.layer.masksToBounds = true
        otherInfoTxt.layer.borderColor = UIColor.lightGray.cgColor
        otherInfoTxt.layer.borderWidth = 0.5
        otherInfoTxt.text = "app_caption_other_info".localized
        otherInfoTxt.textColor = UIColor.lightGray
        bamkAddrssTxt.text = "app_caption_other_info".localized
        bamkAddrssTxt.textColor = UIColor.lightGray
    }
    
    func setUiData(){
        let bankDetails = viewModel.userInfoData.bankInfo
        txtFldBankName.text = bankDetails?.ub_bank_name
        txtFldAccountHolderName.text = bankDetails?.ub_account_holder_name
        txtFldAccountNumber.text = bankDetails?.ub_account_number
        txtFldIFSCCode.text = bankDetails?.ub_ifsc_swift_code
        bamkAddrssTxt.text = bankDetails?.ub_bank_address
    }
    
    
    @IBAction func submitBtnActn(_ sender: Any) {
        
        if txtFldAmount.isEmpty{
            self.showAlert(message: "app_please_enter_withdrwal_amount".localized)
            return
        }
        
        let amount = txtFldAmount.text?.toDouble
        
        if amount == nil {
            self.showAlert(message: "app_please_enter_valid_amount".localized)
            return
        }
        
        if amount! > walletMoney{
            self.showAlert(message: "app_please_enter_valid_amount".localized)
            return
        }
        
        if txtFldBankName.isEmpty{
            self.showAlert(message: "app_please_enter_bank_name".localized)
            return
        }
        
        if txtFldAccountHolderName.isEmpty{
            self.showAlert(message: "app_please_enter_account_holder_name".localized)
            return
        }
        
        if txtFldAccountNumber.isEmpty{
            self.showAlert(message: "app_please_enter_account_number".localized)
            return
        }
        
        if txtFldIFSCCode.isEmpty{
            self.showAlert(message: "app_please_enter_IFSC_code".localized)
            return
        }
        withdrawRequestApi()
    }
}

//MARK:- Textfield Delegates

extension WithdrawVC : UITextViewDelegate{
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == UIColor.lightGray {
            textView.text = nil
            textView.textColor = UIColor.black
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        
        if textView.text.isEmpty {
            if textView == bamkAddrssTxt{
                textView.text = "app_caption_bank_address".localized
                textView.textColor = UIColor.lightGray
            }
            else if(textView == bamkAddrssTxt){
                textView.text = "app_caption_other_info".localized
                textView.textColor = UIColor.lightGray
            }
        } }
}

//MARK:- API Methods

extension WithdrawVC {
    func bankInfoApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.getUserProfileInfo{ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.setUiData()
                }else{
                    self.showAlert(message: message)
                }
            }
        }
    }
    
    func withdrawRequestApi(){
        let amount = txtFldAmount.text?.toFloat
        Utils.showLoading(forTargetVC: self)
        viewModel.withdrawalRequest(withdrawal_amount : amount!,ub_bank_name : txtFldBankName.text!,ub_account_holder_name : txtFldAccountHolderName.text!,ub_account_number : txtFldAccountNumber.text!,ub_ifsc_swift_code : txtFldIFSCCode.text!,ub_bank_address : bamkAddrssTxt.text,withdrawal_comments : otherInfoTxt.text){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.showAlert(message: message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
                        self.delegate?.withdrawMoney(self)
                        self.navigationController?.popViewController(animated: true)
                    })
                }else{
                    self.showAlert(message: message)
                }
            }
        }
    }
}


