import UIKit

class BankTrnasferViewController: UIViewController {
    
    @IBOutlet private weak var mainView: UIView!
    @IBOutlet private weak var bussinessNameLbl: UILabel!
    @IBOutlet private weak var bankNameLbl: UILabel!
    @IBOutlet private weak var accountNumberLbl: UILabel!
    @IBOutlet private weak var ifscCodeLbl: UILabel!
    @IBOutlet private weak var addressLbl: UILabel!
    @IBOutlet private weak var paymentMethodView: UIView!
    @IBOutlet private weak var transcationIdview: UIView!
    @IBOutlet private weak var amountView: UIView!
    @IBOutlet private weak var commentTxtView: UITextView!
    @IBOutlet private weak var submitBtn: UIButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- Variables
    
    /// TEXTFIELDS
    lazy var txtFldPaymentMethod: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldtranscationId: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldAmount: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var viewModel : BankTransferViewModel = {
        return BankTransferViewModel(withDelegate: self)
    }()
    
    var type: OpenBankTransferPage?
    var orderId = ""
    var pluginCode = ""
    let placeHolderText = "app_label_comments".localized
    var isPaymentComplete : ((Bool) -> ())? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _apiCalls()
        viewModel.controller.banktransferModel.orderId = orderId
        _setupNavigationUI()
        setupView()
    }
    
    
    private func _apiCalls(){
        Utils.showLoading()
        viewModel.fetchPluginDetails(pluginCode: pluginCode)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_bank_transfer")
    }
    

    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    private func _setupNavigationUI() {
//        navigationItem.title = "app_bank_transfer".localized
//        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
//        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
//        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
//        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.setupHeaderView()
        bussinessNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        bankNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        accountNumberLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        ifscCodeLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        addressLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
    }
    
    func setupSellerBankDetailsUI() {
        let pluginDetails = viewModel.pluginDetails?.pluginDetail
        bussinessNameLbl.text = "app_bussiness_name".localized + ": " + (pluginDetails?.business_name ?? "")
        bankNameLbl.text = "app_hint_bank_name".localized + ": " + (pluginDetails?.bank_name ?? "")
        accountNumberLbl.text = "app_hint_account_number".localized + ": " + (pluginDetails?.account_number ?? "")
        ifscCodeLbl.text = "app_hint_ifsc_code".localized + ": " + (pluginDetails?.ifsc ?? "")
        addressLbl.text = "app_branch".localized + ": "  + (pluginDetails?.bank_branch ?? "")
    }
    
    func setupView() {
        // ADD TEXTFIELD
        txtFldAmount.keyboardType = .decimalPad
        
        _addTextField(txtFld: txtFldPaymentMethod, container: paymentMethodView, placeHolder: BankTransferTFTypes.paymentMethod.title)
        _addTextField(txtFld: txtFldtranscationId, container: transcationIdview, placeHolder: BankTransferTFTypes.transcationId.title)
        _addTextField(txtFld: txtFldAmount, container: amountView, placeHolder: BankTransferTFTypes.amount.title)
        
        // SET UP CUSTOM BUTTON
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.setTitleColor(.buttonTextColor, for: .normal)
        submitBtn.backgroundColor = .buttonbagroundColor
        submitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        
        // SET UP TEXT VIEW
        commentTxtView.text = ContactUsFields.message.title
        commentTxtView.layer.borderWidth = 1.0
        commentTxtView.layer.borderColor = UIColor.gray.cgColor
        commentTxtView.backgroundColor = defaultBackgroundColor
        commentTxtView.layer.cornerRadius = 10.0
        commentTxtView.clipsToBounds = true
        commentTxtView.layer.masksToBounds = true
        commentTxtView.delegate = self
        commentTxtView.text = placeHolderText
        commentTxtView.textColor = UIColor.darkGray
        commentTxtView.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        commentTxtView.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        view.backgroundColor = .appBaggroundColor
    }
    
    private func _addTextField(txtFld: YKFilledTextField, container : UIView, placeHolder : String) {
        txtFld.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtFld.delegate = self
        txtFld.label.text = placeHolder
        container.addSubview(txtFld)
        txtFld.autoPinEdgesToSuperviewEdges()
    }
    
    func openPaymentSucessPage(isPaymentFailure: Bool, orderType: PlaceOrdertype) {
        let storyboard = AppStoryboard.OrderReview.instance
        let placeOrderVC = storyboard.instantiateViewController(withIdentifier: "PlacedOrderReviewVC") as!  PlacedOrderReviewVC
        placeOrderVC.orderId = orderId
        placeOrderVC.placeOrderType = orderType
        self.navigationController?.pushViewController(placeOrderVC, animated: true)
    }
    
    //MARK:- Validations
    func showValidationsErrors() {
        txtFldPaymentMethod.leadingAssistiveLabel.text = viewModel.paymentMethodTF.error?.localizedDescription
        txtFldtranscationId.leadingAssistiveLabel.text = viewModel.transIdTF.error?.localizedDescription
        txtFldAmount.leadingAssistiveLabel.text = viewModel.amountTF.error?.localizedDescription
    }
    
    @IBAction func submitBtnPress(_ sender: Any) {
        switch type! {
            
        case .fromCheckout:
            viewModel.tranferMoneyWithOutValidation()
        case .fromOrderDetails:
            do {
                try  viewModel.paymnetTransferByBank()
            } catch {
                showValidationsErrors()
            }
           
        }
    }
    
}

extension BankTrnasferViewController: UITextFieldDelegate {
    
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        
        switch textField {
        case self.txtFldPaymentMethod:
            txtFldPaymentMethod.becomeFirstResponder()
        case self.txtFldPaymentMethod:
            txtFldPaymentMethod.becomeFirstResponder()
        case self.txtFldPaymentMethod:
            commentTxtView.becomeFirstResponder()
        default:
            textField.becomeFirstResponder()
        }
        return false
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if let text = textField.text as NSString? {
            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
            switch textField {
            case self.txtFldPaymentMethod:
                self.viewModel.paymentMethodTF.error = nil
                txtFldPaymentMethod.leadingAssistiveLabel.text = nil
                viewModel.setupBankTransferData(value: txtAfterUpdate, textFieldType: .paymentMethod)
                
            case self.txtFldtranscationId:
                self.viewModel.transIdTF.error = nil
                txtFldtranscationId.leadingAssistiveLabel.text =  nil
                viewModel.setupBankTransferData(value: txtAfterUpdate, textFieldType: .transcationId)
                
            case self.txtFldAmount:
                self.viewModel.amountTF.error = nil
                txtFldAmount.leadingAssistiveLabel.text = nil
                viewModel.setupBankTransferData(value: txtAfterUpdate, textFieldType: .amount)
            default: break
            }
        }
        
        return true
    }
}



//MARK:- UITEXT_VIEW_DELEGATE
extension BankTrnasferViewController : UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        textView.layer.borderColor = appThreamColor.cgColor
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
        }
    }
    
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
            textView.layer.borderColor = appThreamColor.cgColor
        }
        viewModel.setupBankTransferData(value: textView.text, textFieldType: .comment)
        return true
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        textView.layer.borderColor = UIColor.gray.cgColor
        if textView.text.isEmpty {
            textView.text = placeHolderText
            textView.textColor = UIColor.darkGray
        }
    }
}


//Bank Transfer ViewModeDelegate  Method

extension BankTrnasferViewController: BankTransferViewModelDelegate {
    func bankTransfer(_ manager: BankTransferViewModel, didSentBankTrnasferRequestSuccessfully message: String) {
        Utils.hideLoading()
        self.showToast(withMessage: message)
        if type! == .fromOrderDetails {
            isPaymentComplete?(true)
        } else {
           openPaymentSucessPage(isPaymentFailure: false, orderType: .orderPlaceSucessfully)
        }
       
        
    }
    
    func bankTransfer(_ mananger: BankTransferViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
    }
    
    func bankTransfer(_manager: BankTransferViewModel, didfetchBankTrnasferDetails message: String) {
        Utils.hideLoading()
        setupSellerBankDetailsUI()
    }
    
    
}
extension BankTrnasferViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
