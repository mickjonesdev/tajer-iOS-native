import UIKit
import SKCountryPicker

protocol RegisterUserCustomCellDelegate {
    func updateSelectedType(type: Int)
    func updateSelectedCountry(country: Country)
}

class RegisterUserCustomCell: UITableViewCell {
    
    //MARK: New IBOutlets
    //Email
    @IBOutlet weak var emailStack: UIStackView!
    @IBOutlet weak var emailView: MSBView!
    @IBOutlet weak var emailValidationBtn: MSBButton!
    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var emailAlertLbl: UILabel!
    @IBOutlet weak var emailTitle: UILabel!
    
    
    //Phone
    @IBOutlet weak var phoneTitle: UILabel!
    @IBOutlet weak var countryCodeLbl: UILabel!
    @IBOutlet weak var countryImage: UIImageView!
    @IBOutlet weak var phoneStack: UIStackView!
    @IBOutlet weak var phoneView: MSBView!
    @IBOutlet weak var phoneValidationBtn: MSBButton!
    @IBOutlet weak var phoneTF: UITextField!
    @IBOutlet weak var phoneAlertLbl: UILabel!

    // MARK: - IBOutlet'S
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var btnSelectedType: UIButton!
    @IBOutlet var customEmailView: CustomTextFieldView!
    @IBOutlet var customNumberView: CustomPhoneNumberField!
    @IBOutlet var customEmailViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet var customNumberViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet var btnSelectTypeHeight: NSLayoutConstraint!
    
    @IBOutlet weak var lblTitleTxt: UILabel!
    var delegate : RegisterUserCustomCellDelegate?
    var isPhoneTypeSelected : Int? = 0
    var viewModel: RegisterFieldsTVCellViewModel?
    var selectedCountry:Country?
    var reloadDelegate: UpdateTableviewDelegate?
    
    // MARK: - Cell_Default_Method'S
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.setupUICell()
    }
    func setupUICell(){
        emailTF.delegate = self
        phoneTF.delegate = self
        emailAlertLbl.textColor = .red
        emailAlertLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14)
        phoneAlertLbl.textColor = .red
        phoneAlertLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14)

//        customNumberView.delegate = self
        emailValidationBtn.isHidden = true
        if isPhoneTypeSelected == 0 {
            btnSelectedType.setAttributedTitle("app_use_phone_number_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
        
        } else {
           // btnSelectedType.setTitle("app_use_email_instead".localized, for: .normal)
            btnSelectedType.setAttributedTitle("app_use_email_instead".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
        }
        
        self.setFieldType()
    }
    // MARK: - IBAction'S
    @IBAction func btnSelectType(_ sender: Any) {
        self.didToggleView()
        self.reloadDelegate?.tableviewReload()
    }
    
    @IBAction func countryBtnAct(_ sender: UIButton) {
        CountryPickerWithSectionViewController.presentController(on: Utils.topViewController()!) { country in
            print("Selected Country: \(country.countryName)")
//            self.countryPickerBtn.setTitle(country.countryName, for: .normal)
            self.countryCodeLbl.text = country.dialingCode
            self.countryImage.image = country.flag
            self.updateDialCode(country: country)
        }
    }
    
    private func updateDialCode(country: Country) {
        if country.countryCode == "IL" {
              // Avoid setting Israel details (can default to another country like India)
              var defaultCountry = Country(countryCode: "IN") // Set India as default
              if isPhoneTypeSelected == 1 {
                  self.selectedCountry = defaultCountry
                  self.delegate?.updateSelectedCountry(country: defaultCountry)
              }
              return
          }
          // Normal country selection
          if isPhoneTypeSelected == 1 {
              self.delegate?.updateSelectedCountry(country: country)
          }
      }


    
    func didToggleView(){
        isPhoneTypeSelected = 1 - (isPhoneTypeSelected ?? 0)
        let title = isPhoneTypeSelected == 0 ? "app_use_phone_number_instead" : "app_use_email_instead"
       // btnSelectedType.setTitle(title, for: .normal)
        btnSelectedType.setAttributedTitle(title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(),for: .normal)
        self.setFieldType()
    }
    // MARK: - GENERAL_METHOD'S
    func setFieldType() {
        self.phoneTF.text = ""
        self.emailTF.text = ""
        
        viewModel?.textValue = ""
        if UserDeafultData.isLoginWithMobileEnable != "1" || UserDeafultData.CONF_SIGNUP_WITH_PHONE_ENABLE != "1"{
            btnSelectedType.isHidden = true
        }
        if isPhoneTypeSelected == 1 {
            emailStack.isHidden = true
            phoneStack.isHidden = false
            self.delegate?.updateSelectedType(type: 1)
            
            let locale = Locale.current
            let code = locale.regionCode
            let country = Country(countryCode: code ?? "IN")
//            self.customNumberView.selctedCountry = country
            self.countryImage.image = country.flag
            self.countryCodeLbl.text = country.dialingCode
            self.selectedCountry = country
            self.delegate?.updateSelectedCountry(country: country)
        } else {
            emailStack.isHidden = false
            phoneStack.isHidden = true
            self.delegate?.updateSelectedType(type: 0)
        }
    }
    
    func setCellData(withCellViewModel cellVM: RegisterFieldsTVCellViewModel) {
        
        self.viewModel = cellVM
        let title = isPhoneTypeSelected == 0 ? "app_use_phone_number_instead" : "app_use_email_instead"
        btnSelectedType.setAttributedTitle(title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(),for: .normal)
        if isPhoneTypeSelected == 1 {
            self.phoneTitle.text = cellVM.fieldType.title
            self.phoneTitle.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
            
            self.phoneTF.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 13.0)
          //  self.customNumberView.txtFldPhone.label.text = cellVM.fieldType.title
            self.phoneTF.text = viewModel?.textValue
            self.phoneTF.placeholder = viewModel?.fieldType.placeHolder
            self.phoneTF.keyboardType = cellVM.fieldType.keyboardType
            self.phoneTF.delegate = self
            self.phoneTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
            self.phoneStack.isHidden = false
            self.emailStack.isHidden = true
            //self.setFieldType()
        } else {
            //self.customEmailView.txtFld.label.text = cellVM.fieldType.title
            self.emailTitle.text = cellVM.fieldType.title
            self.emailTitle.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
            self.emailTF.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 13.0)
            self.emailTF.text = viewModel?.textValue
            self.emailTF.keyboardType = cellVM.fieldType.keyboardType
            self.emailTF.placeholder = viewModel?.fieldType.placeHolder
            self.emailTF.delegate = self
            self.emailTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
            self.phoneStack.isHidden = true
            self.emailStack.isHidden = false

        }
        cellVM.errorSetBlock = setTextFieldError
        setTextFieldError(cellVM.error)
    }
    
    func setTextFieldError( _ error: Error?) {
        guard error != nil else { return }
        if isPhoneTypeSelected == 1 {
            self.phoneAlertLbl.text = error?.localizedDescription
            self.phoneValidationBtn.isHidden = false
            self.phoneView.borderColor = .red
            self.phoneAlertLbl.isHidden = false
        } else {
            self.emailAlertLbl.text = error?.localizedDescription
            self.emailView.borderColor = .red
            self.emailValidationBtn.isHidden = false
            self.emailAlertLbl.isHidden = false
        }
        self.reloadDelegate?.tableviewReload()
    }
}

// MARK: - UITEXT_FIELD_DELEGATE
extension RegisterUserCustomCell : UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        viewModel?.error = nil
        viewModel?.textValue = textField.text
        emailAlertLbl.isHidden = true
        phoneAlertLbl.isHidden = true
        emailValidationBtn.isHidden = true
        phoneValidationBtn.isHidden = true
        emailView.borderColor = UIColor.systemGray2
        phoneView.borderColor = UIColor.systemGray2
        reloadDelegate?.tableviewReload()
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        viewModel?.error = nil
        viewModel?.textValue = textField.text
    }
}

extension RegisterUserCustomCell: CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country) {
        self.delegate?.updateSelectedCountry(country: country)
    }
}
