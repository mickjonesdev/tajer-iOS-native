import Foundation
import UIKit
import SKCountryPicker

class ContactUsViewController : BaseVC {
    
    //MARK:- IBOUTLET'S
    @IBOutlet weak var txtTermAndCondition: UITextView!
    @IBOutlet private weak var txtViewMessage : UITextView!
    @IBOutlet private weak var customButtonContainerView : CustomButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var viewTextFieldFullNameContainer : UIView!
    @IBOutlet weak var viewTextFieldEmailContainer : UIView!
    @IBOutlet weak var viewTextFieldPhoneContainer : CustomPhoneNumberField!
    @IBOutlet weak var txtViewAlertLbl: UILabel!
    @IBOutlet weak var termsCheckmarkImgView: UIImageView!
    @IBOutlet weak var lblTermsConditions : UILabel!
    @IBOutlet weak var btnEnableTerms : UIButton!
    
    //MARK:- VARIABLES
    
    /// TEXTFIELDS
    lazy var txtFldFullName: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldEmail: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var viewModel : ContactUsViewModel = {
        return ContactUsViewModel(withDelegate: self, delegate: self)
    }()
    
    let placeHolderText = "app_write_your_message".localized
    var termsAndConditionsURL = BASE_URL.appending("/terms")
    var privacyURL            = BASE_URL.appending("/cms/view/3")
    
    //MARK:- VIEW_LIFE_CYCLE
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }
    
    //MARK:- GENERAL_METHOD'S
    
    func setupView() {
        
        //_setupNavigationUI()
        termsCheckmarkImgView.tintColor = .radioSelect
        txtTermAndCondition.textColor = UIColor.userAunteticationPageColor
        txtTermAndCondition.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        
        let str = "app_agree_terms_conditions".localized
        let attributedString = NSMutableAttributedString(string: str)
        var foundRange = attributedString.mutableString.range(of: "app_terms".localized, options: .caseInsensitive)
        attributedString.addAttribute(.link, value: termsAndConditionsURL, range: foundRange)
        attributedString.addUnderline(range: foundRange)
        foundRange = attributedString.mutableString.range(of: "app_privacy_policy".localized, options: .caseInsensitive)
        attributedString.addUnderline(range: foundRange)
        attributedString.addAttribute(.link, value: privacyURL, range: foundRange)
        txtTermAndCondition.isUserInteractionEnabled = true
        txtTermAndCondition.attributedText = attributedString.addForgroundColor(.red, range: foundRange)
        txtTermAndCondition.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        txtTermAndCondition.linkTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.appThemeNavigationColor]
        txtTermAndCondition.isEditable = false
//        lblTermsConditions.isUserInteractionEnabled = true
//        let tapGesture = UITapGestureRecognizer.init(target: self, action: #selector(tappedOnLabel(_:)))
//        tapGesture.numberOfTouchesRequired = 1
//        lblTermsConditions.addGestureRecognizer(tapGesture)
        
        
        // ADD TEXTFIELD
        viewTextFieldPhoneContainer.delegate = self
        viewTextFieldPhoneContainer.backgroundColor = defaultBackgroundColor
        viewTextFieldPhoneContainer.txtFldPhone.backgroundColor = defaultBackgroundColor
        viewTextFieldPhoneContainer.countryCodeView.backgroundColor = defaultBackgroundColor
        viewTextFieldPhoneContainer.countryCodeView.backgroundColor = defaultBackgroundColor
        viewTextFieldPhoneContainer.txtFldPhone.delegate = self
        
        viewTextFieldPhoneContainer.txtFldPhone.label.text = ContactUsFields.phone.title
        viewTextFieldPhoneContainer.txtFldPhone.keyboardType = UIKeyboardType.numberPad
        _addTextField(txtFld: txtFldFullName, container: viewTextFieldFullNameContainer, placeholder: ContactUsFields.fullname.title)
        _addTextField(txtFld: txtFldEmail, container: viewTextFieldEmailContainer, placeholder: ContactUsFields.email.title)
        
        // SET UP CUSTOM BUTTON
        customButtonContainerView.btnPayAmount.setTitle("app_submit".localized, for: .normal)
        customButtonContainerView.btnPayAmount.addTarget(self, action: #selector(btnSubmitTapped), for: .touchUpInside)
        
        // SET UP TEXT VIEW
        txtViewMessage.text = ContactUsFields.message.title
        txtViewMessage.layer.borderWidth = 1.0
        txtViewMessage.layer.borderColor = UIColor.gray.cgColor
        txtViewMessage.backgroundColor = defaultBackgroundColor
        txtViewMessage.layer.cornerRadius = 10.0
        txtViewMessage.clipsToBounds = true
        txtViewMessage.layer.masksToBounds = true
        txtViewMessage.delegate = self
        txtViewMessage.text = placeHolderText
        txtViewMessage.textColor = UIColor.darkGray
        txtViewMessage.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtViewMessage.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        
        view.backgroundColor = defaultBackgroundColor
        
        // ADD DEFAULT VALUE FOR DIAL CODE IN CONTACT US REQUEST MODEL
        let locale = Locale.current
        let code = locale.regionCode
        let country = Country(countryCode: code ?? "IN")
        viewTextFieldPhoneContainer.selctedCountry = country
        viewTextFieldPhoneContainer.countryCodeLabel.text = country.dialingCode ?? "+91"
        viewTextFieldPhoneContainer.countryFlagImageView.image = country.flag
        self.setupHeaderView()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_contact_us")
    }
    
    
    private func _addTextField(txtFld: YKFilledTextField, container : UIView, placeholder : String) {
        txtFld.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtFld.delegate = self
        txtFld.label.text = placeholder
        container.backgroundColor = .lightGrayColor
        container.addSubview(txtFld)
        txtFld.autoPinEdgesToSuperviewEdges()
    }
    
    private func _setupNavigationUI() {
        navigationItem.title = "app_contact_us".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    func formDidGetError() {
        txtFldFullName.leadingAssistiveLabel.text =  viewModel.viewTextFieldFullName.error?.localizedDescription
        txtFldEmail.leadingAssistiveLabel.text = viewModel.viewTextFieldEmail.error?.localizedDescription
        viewTextFieldPhoneContainer.txtFldPhone.leadingAssistiveLabel.text = viewModel.viewTextFieldPhone.error?.localizedDescription
        if txtViewMessage.text == "Write Your Message" || txtViewMessage.text == "" {
            
            txtViewAlertLbl.text = viewModel.viewMessageTxtView.error?.localizedDescription
        } else {
            txtViewAlertLbl.text = ""
        }
        
    }
    
    // MARK: - TAP_GESTURE
    @objc func tappedOnLabel(_ gesture: UITapGestureRecognizer) {
        guard let text = lblTermsConditions.text else { return }
        let termsConditionRange = (text as NSString).range(of: "app_terms".localized, options: .caseInsensitive)
        let privacyPolicyRange = (text as NSString).range(of: "app_privacy_policy".localized, options: .caseInsensitive)
        
        if gesture.didTapAttributedTextInLabel(label: lblTermsConditions, inRange: termsConditionRange) {
            if let url = self.handleLanguageCurrency(urlString: &termsAndConditionsURL, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode) {
                UIApplication.shared.open(url)
            }
            
        } else if gesture.didTapAttributedTextInLabel(label: lblTermsConditions, inRange: privacyPolicyRange) {
            if let url = self.handleLanguageCurrency(urlString: &privacyURL, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode){
                UIApplication.shared.open(url)
            }
        } else {
            print("Tapped none") // Showing any one page from privacy + terms as in arabic content is not macthing
            if let url = self.handleLanguageCurrency(urlString: &termsAndConditionsURL, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode) {
                UIApplication.shared.open(url)
            }
        }
    }
    
    // MARK: - IBACTION'S
    @objc func btnBackAction(_ sender : Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @objc func btnSubmitTapped(_sender: UIButton) {
        print("Button submit tapped")
        if viewModel.tryValidateContactUsForm() {
            viewModel.submitContactUsForm()
        }
    }
    
    @IBAction func btnEnableAction(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        let selectedImage = sender.isSelected ? UIImage(named: "checkbox") : UIImage(named: "uncheck_box")
        termsCheckmarkImgView.image = selectedImage
        // UPDATE VALUE IN VIEW MODEL
        if sender.isSelected {
            viewModel.updateAgreeToTerms(1)
        } else {
            viewModel.updateAgreeToTerms(0)
        }
    }
}

//MARK:- CustomPhoneNumberFieldDelegate
extension ContactUsViewController: CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country) {
        self.viewTextFieldPhoneContainer.selctedCountry = country
        self.viewTextFieldPhoneContainer.countryCodeLabel.text = country.dialingCode ?? "+91"
        self.viewTextFieldPhoneContainer.countryFlagImageView.image = country.flag
        viewModel.updateDialCode("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
    }
}

//MARK:- UITEXT_FIELD_DLEEGATE
extension ContactUsViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case self.txtFldFullName:
            txtFldEmail.becomeFirstResponder()
        case self.txtFldEmail:
            viewTextFieldPhoneContainer.txtFldPhone.becomeFirstResponder()
        case viewTextFieldPhoneContainer.txtFldPhone:
            txtViewMessage.becomeFirstResponder()
        default:
            textField.becomeFirstResponder()
        }
        return false
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if let text = textField.text as NSString? {
            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
            switch textField {
            case self.txtFldFullName:
                self.viewModel.viewTextFieldFullName.error = nil
                self.txtFldFullName.leadingAssistiveLabel.text = nil
                viewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .fullname)
                
            case viewTextFieldPhoneContainer.txtFldPhone:
                guard CharacterSet(charactersIn: "1234567890").isSuperset(of: CharacterSet(charactersIn: string)) else {
                    return false
                }
                self.viewModel.viewTextFieldPhone.error = nil
                self.viewTextFieldPhoneContainer.txtFldPhone.leadingAssistiveLabel.text = ""
                viewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .phone)
                return range.location < 12 // SHOULD ACCEPT ONLY 12 NUMBERS
                
            case self.txtFldEmail:
                self.viewModel.viewTextFieldEmail.error = nil
                self.txtFldEmail.leadingAssistiveLabel.text = nil
                viewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .email)
            default: break
            }
        }
        return true
    }
}

//MARK:- UITEXT_VIEW_DELEGATE
extension ContactUsViewController : UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        txtViewAlertLbl.text = ""
        textView.layer.borderColor = appThreamColor.cgColor
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
        }
    }
    
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        txtViewAlertLbl.text = ""
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
            textView.layer.borderColor = appThreamColor.cgColor
        }
        viewModel.setupModelData(value: textView.text, txtFieldType: .message)
        //viewModel.txtMessage = textView.text
        return true
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        txtViewAlertLbl.text = ""
        textView.layer.borderColor = UIColor.gray.cgColor
        if textView.text.isEmpty {
            textView.text = placeHolderText
            textView.textColor = UIColor.darkGray
        }
    }
}

//MARK:- Contact Us ViewModel Delgate Methods

extension ContactUsViewController: ContactUsViewModelDelegate {
    func contactUs(_ viewModel: ContactUsViewModel, didSentContactRequestSuccessfully message: String) {
        Utils.hideLoading()
        self.showToast(withMessage: message)
        self.navigationController?.popViewController(animated: true)
    }
    
    func contactUs(_ viewModel: ContactUsViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
    }
}
extension ContactUsViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
