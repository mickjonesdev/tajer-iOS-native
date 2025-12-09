
import UIKit

class PayPalPaoutViewController: BaseVC {
   
    //MARK:- IBOutlets
    
    @IBOutlet private weak var walletbalance: UILabel!
    @IBOutlet private weak var keyLbl: UILabel!
    @IBOutlet private weak var headerView: UIView!
    @IBOutlet private weak var mainView: MSBView!
    @IBOutlet private weak var fillinformationLbl: UILabel!
    @IBOutlet private weak var amountView: UIView!
    @IBOutlet private weak var emailIdView: UIView!
    @IBOutlet private weak var payPalIdView: UIView!
    @IBOutlet private weak var submitBtn: MSBButton!
    
    
    //MARK:- Variables
    
    /// TEXTFIELDS
    lazy var txtFldAmount: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldEmail: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldpayPalId: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var viewModel : PayPalPaoutViewModel = {
        return PayPalPaoutViewModel(withDelegate: self)
    }()
    
    var walletBalnce = ""
    var currencySymbol = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNavigationUI()
        setupView()

        // Do any additional setup after loading the view.
    }
    
    private func _setupNavigationUI() {
        navigationItem.title = "app_paypal_withdraw".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    func setupView() {
        txtFldAmount.keyboardType = .decimalPad
        
        txtFldAmount.keyboardType = .decimalPad
        _addTextField(txtFld: txtFldAmount, container: amountView, placeHolder: PayPalWithDrawTFType.amount.title)
        _addTextField(txtFld: txtFldEmail, container: emailIdView, placeHolder: PayPalWithDrawTFType.email.title)
        _addTextField(txtFld: txtFldpayPalId, container: payPalIdView, placeHolder: PayPalWithDrawTFType.papPalId.title)
        
        
        // SET UP CUSTOM BUTTON
        submitBtn.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 17.0)!
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.setTitleColor(.buttonTextColor, for: .normal)
        submitBtn.backgroundColor = .buttonbagroundColor
        mainView.backgroundColor = .appBaggroundColor
        headerView.backgroundColor = .appThemeNavigationColor
        view.backgroundColor = .appBaggroundColor
        walletbalance.attributedText = (walletBalnce).toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansBold, size: 28.0)!)
        walletbalance.textColor = .headerTextColor
        keyLbl.textColor = .headerTextColor
    }
    
    private func _addTextField(txtFld: YKFilledTextField, container : UIView, placeHolder: String) {
        txtFld.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtFld.delegate = self
        txtFld.label.text = placeHolder
        container.addSubview(txtFld)
        txtFld.autoPinEdgesToSuperviewEdges()
    }
    
    //MARK:- Validations
    func showValidationsErrors() {
        txtFldAmount.leadingAssistiveLabel.text = viewModel.amountTF.error?.localizedDescription
        txtFldEmail.leadingAssistiveLabel.text = viewModel.emailTF.error?.localizedDescription
        txtFldpayPalId.leadingAssistiveLabel.text = viewModel.papalIdTF.error?.localizedDescription
    }
    
    @IBAction func submitBtnPress(_ sender: Any) {
        _apiCalls()
    }
    
    private func _apiCalls() {
        do {
            try viewModel.updateBankInformation()
        } catch {
            showValidationsErrors()
        }
    }
}

extension PayPalPaoutViewController: UITextFieldDelegate {
    
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        
        switch textField {
        case self.txtFldAmount:
            txtFldEmail.becomeFirstResponder()
        case self.txtFldEmail:
            txtFldpayPalId.becomeFirstResponder()
        case self.txtFldpayPalId:
            textField.becomeFirstResponder()
        default:
            textField.becomeFirstResponder()
        }
        return false
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if let text = textField.text as NSString? {
            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
            switch textField {
            case self.txtFldAmount:
                self.viewModel.amountTF.error = nil
                txtFldAmount.leadingAssistiveLabel.text = viewModel.amountTF.error?.localizedDescription
                viewModel.setupBankTransferData(value: txtAfterUpdate, textFieldType: .amount)
                
                
            case self.txtFldEmail:
                self.viewModel.emailTF.error = nil
                txtFldEmail.leadingAssistiveLabel.text = viewModel.emailTF.error?.localizedDescription
                viewModel.setupBankTransferData(value: txtAfterUpdate, textFieldType: .email)
                
            case self.txtFldpayPalId:
                self.viewModel.papalIdTF.error = nil
                txtFldpayPalId.leadingAssistiveLabel.text = viewModel.papalIdTF.error?.localizedDescription
                viewModel.setupBankTransferData(value: txtAfterUpdate, textFieldType: .papPalId)
            default: break
            }
        }
        
        return true
    }
}


//MARK:- View Model delgate Methods

extension PayPalPaoutViewController: PayPalPaoutViewModelDelegate {
    func paypalPayOut(_viewModel: PayPalPaoutViewModel, didSentWithdrawRequestSucessfully message: String) {
        Utils.hideLoading()
        self.showAlert(message: message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
            NotificationCenter.default.post(name: .refershTranscations, object: nil)
            self.navigationController?.popViewController(animated: true)
        })
    }
    
    func paypalPayOut(_viewModel: PayPalPaoutViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
    }
}
