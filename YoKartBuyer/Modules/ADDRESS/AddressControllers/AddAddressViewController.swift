import UIKit
import SKCountryPicker

//MARK:- Protocol Delegate Method
protocol AddAddressViewControllerDelegate {
    func updateAddress()
}

class AddAddressViewController: BaseVC {

     // MARK: - IBOUTLET'S
    @IBOutlet private weak var tableView : UITableView!
    @IBOutlet private weak var customButtonContainerView : CustomButton!
    
    @IBOutlet weak var viewHeader: NavigationHeaderView!
    // MARK: - VARIABLE
    var addAddressDelegate : AddAddressViewControllerDelegate?
    lazy var viewModel : AddAddressViewModel = {
        return AddAddressViewModel(delegateVC: self, modelDelegate: self)
    }()
    
    private lazy var searchAddressManager: YKAddressSearchManager = {
        return YKAddressSearchManager()
    }()
    
    private lazy var commonManager: CommonManger = {
        return CommonManger()
    }()
    
    var addresCellVM: AddressCellVM?
    var isEditAddress: Bool = false
    var verifiedNumber = [String]()
    
   
    // MARK: - VIEW_LIFE_CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        setupMainView()
    }
        
    // MARK: - GENERAL_METHODS
    func setupMainView() {
        self.setupHeaderView()
        self._setupNavigationUI()
        view.backgroundColor = .lightGrayColor
        // Tableview setup
        tableView.backgroundColor = .white
        tableView.delegate = self
        tableView.dataSource = self
        tableView.estimatedRowHeight = UITableView.automaticDimension
        _registertableViewCells()
        setupCustomView()
        viewModel.addFieldsForAddressForm()
        
        if ((viewModel.country?.dialingCode?.emptyIsNIL) != nil) || ((viewModel.country?.countryCode.emptyIsNIL) != nil) {
            viewModel.updateDialCode("\(viewModel.country?.dialingCode ?? "+91")-\(viewModel.country?.countryCode ?? "in")")
        }else {
            let locale = Locale.current
            let code = locale.regionCode
            let country = Country(countryCode: code ?? "in")
            viewModel.updateDialCode("\(country.dialingCode ?? "+91")-\(country.countryCode)")
        }
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
//    private func updateAddress() {
//        if self.viewModel.controller.addAddressDataModel == "Home" {
//           print("hyeee")
//        }
//    }
    
    func setupCustomView() {
        customButtonContainerView.btnPayAmount.setTitle("app_save".localized, for: .normal)
        customButtonContainerView.btnPayAmount.addTarget(self, action: #selector(btnSaveTapped), for: .touchUpInside)
    }
    
    private func _registertableViewCells() {
        tableView.register(UINib(nibName:"AddAddressCell", bundle: nil), forCellReuseIdentifier: "AddAddressCell")
        tableView.register(UINib(nibName:"DefaultAddressCell", bundle: nil), forCellReuseIdentifier: "DefaultAddressCell")
        tableView.register(UserEditPhoneCell.nib, forCellReuseIdentifier: UserEditPhoneCell.identifier)
    }
    func setupHeaderView(){
        let title = isEditAddress ? "app_edit_address".localized : "app_add_a_new_address".localized
        self.viewHeader.setTitleHeader(title: title)
        self.viewHeader.delegate = self
    }
    //MARK:- Naviagtion UI
    
    private func _setupNavigationUI() {
       
        let title = isEditAddress ? "app_edit_address".localized : "app_add_a_new_address".localized
        navigationItem.title = title
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    func formDidGetError() {
        self.tableView.reloadData()
    }
    
    func refreshTableCell(index: Int, for cellViewModel : AddAddressFieldType ) {
        cellViewModel.error = nil
        let indexPath = IndexPath.init(row: index, section: 0)
        guard let cell = self.tableView.cellForRow(at: indexPath) as? AddAddressCell else {
            // CHECK FOR UPDATE PHONE FIELD
            guard let phoneCell = self.tableView.cellForRow(at: indexPath) as? UserEditPhoneCell else { return }
            phoneCell.customNumberView.isHidden = true
            phoneCell.phoneAlertLbl.text = cellViewModel.error?.localizedDescription
            phoneCell.phoneAlertLbl.textColor = .red
            phoneCell.verifyBtn.isHidden = false
            if UserDeafultData.verifyNumber == "0" {
                phoneCell.alreadyContainNumber = true
                phoneCell.verifyBtn.isHidden = true
            }else {
                let isVerified = verifiedNumber.contains(where: { $0.hasSuffix(phoneCell.phoneTF.text!) })
                phoneCell.alreadyContainNumber = isVerified
                phoneCell.verifyBtn.isHidden = isVerified
            }
            return
        }
        cell.alertLbl.text = cellViewModel.error?.localizedDescription
        cell.alertLbl.textColor = .red
    }
        
    @objc func btnSaveTapped(_sender: UIButton) {
        if let cell = tableView.cellForRow(at: IndexPath(row: viewModel.numberOfRows() - 2, section: 0)) as? AddAddressCell {
            viewModel.controller.addAddressDataModel.otpCode = cell.addressTextfield.text ?? ""
        }
        let _ = viewModel.tryValidateAddressDetailForm()
      }
    
    @objc func btnCheckmarkTapped(_ sender : UIButton) {
        
//        sender.isSelected = !sender.isSelected
        let index = IndexPath(row: sender.tag, section: 0)
//        let cell = tableView.cellForRow(at: index) as? DefaultAddressCell
//        let selectedImage = sender.isSelected ? UIImage(named: "checkbox") : UIImage(named: "uncheck_box")
//        cell?.btnCheckmark.tintColor = UIColor.greemTranstationColor
//        cell?.btnCheckmark.setImage(selectedImage, for: .normal)
        
        // UPDATE VALUE IN VIEW MODEL
        viewModel.updateDefaultAddress(sender.isSelected)
        self.tableView.reloadRows(at: [index], with: .automatic)
    }
    
    
    @IBAction func btnBackPressed(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}

// MARK: - UITABLE_VIEW_DELEGATE
extension AddAddressViewController : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let cellVM = viewModel.addAddressFieldType[indexPath.row]
        let fieldType = cellVM.fieldType
        
        switch fieldType {
        case .default_address:
            return UITableView.automaticDimension
        default:
            return UITableView.automaticDimension
        }
    }
}

// MARK: - UITABLE_VIEW_DATA_SOURCE
extension AddAddressViewController : UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfRows()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cellVM = viewModel.addAddressFieldType[indexPath.row]
        let fieldType = cellVM.fieldType
        
        switch fieldType {
        case .default_address:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "DefaultAddressCell", for: indexPath) as? DefaultAddressCell else { return UITableViewCell() }
            cell.selectionStyle = .none
            cell.delegate = self
            cell.tagContainerView.tag = fieldType.rawValue
            cell.isAddresstyepStr = { addrestype in
                self.viewModel.controller.addAddressDataModel.addressType = addrestype
                cell.txtFldAddAddressType.text = self.viewModel.controller.addAddressDataModel.addressType
            }
            cell.btnCheckmark.tag = indexPath.row
            cell.btnCheckmark.addTarget(self, action: #selector(btnCheckmarkTapped), for: .touchUpInside)
            cell.imgCheckUncheck.image = UIImage(named: "uncheck_box")?.withRenderingMode(.alwaysTemplate)
            cell.btnCheckmark.isSelected = false
            cell.imgCheckUncheck.tintColor = .radioUnSelect
            if (viewModel.controller.addAddressDataModel.is_default_address == "1") {
                //cell.btnCheckmark.tintColor = .greemTranstationColor
                cell.btnCheckmark.isSelected = true
                //cell.btnCheckmark.setImage(UIImage(named: "checkbox"), for: .normal)
                cell.imgCheckUncheck.image = UIImage(named: "checkbox")?.withRenderingMode(.alwaysTemplate)
                cell.imgCheckUncheck.tintColor = .radioSelect
                
            }
            
            guard let selectedAddressType = viewModel.controller.addAddressDataModel.addressType else { return cell}
            if selectedAddressType != cell.addressType[0] && selectedAddressType != cell.addressType[1] {
                cell.tagContainerView.tagViews[2].isSelected = true
                cell.setTag(cell.tagContainerView.tagViews[2], sender: cell.tagContainerView, title: selectedAddressType, isSelected: true)
                
            } else {
                if cell.addressType.contains(selectedAddressType) {
                    if let index = cell.addressType.firstIndex(of: selectedAddressType) {
                        cell.tagContainerView.tagViews[index].isSelected = true
                        cell.setTag(cell.tagContainerView.tagViews[index], sender: cell.tagContainerView, title: selectedAddressType, isSelected: true)
                    }
                }
            }
            cell.selectionStyle = .none
            return cell
         
        case .phone_number:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: UserEditPhoneCell.identifier, for: indexPath) as? UserEditPhoneCell else { return UITableViewCell() }
            //cell.contentView.backgroundColor = defaultBackgroundColor
            //cell.customNumberView.backgroundColor = defaultBackgroundColor
            //cell.customNumberView.vwContent.backgroundColor = defaultBackgroundColor
//            cell.customNumberView.countryCodeView.backgroundColor = .clear
           // cell.customNumberView.txtFldPhone.backgroundColor = defaultBackgroundColor

            cell.verifyBtn.isHidden = false
            if UserDeafultData.verifyNumber == "0" {
                cell.alreadyContainNumber = true
                cell.verifyBtn.isHidden = true
            }else {
                let isVerified = verifiedNumber.contains(where: { $0.hasSuffix(viewModel.getValue(forFieldType: fieldType) ?? "") })
                cell.alreadyContainNumber = isVerified
                cell.verifyBtn.isHidden = isVerified
            }            
            cell.phoneTF.placeholder = cellVM.fieldType.placeholder
            cell.customNumberView.isHidden = true
            cell.phoneTF.placeholder = AddAddressFields(rawValue: indexPath.row)?.title
            cell.phoneTF.text = viewModel.getValue(forFieldType: fieldType)
            cell.phoneTF.tag = fieldType.rawValue
            cell.phoneTF.delegate = self
            cell.delegate = self
            cell.phoneTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
                                               for: UIControl.Event.editingChanged)
            cell.phoneTF.keyboardType = UIKeyboardType.numberPad
            cell.phoneAlertLbl.text = cellVM.error?.localizedDescription
            cell.phoneAlertLbl.textColor = .red
            cell.verifyBtnTap = {
                self.otpSend(phone_code: cell.selectedCountry?.dialingCode ?? "+91",phone_number: cell.phoneTF.text!)
            }
            if let country = viewModel.country {
                cell.selectedCountry = country
                cell.countryImage.image = country.flag
                cell.countryCodeLbl.text = country.dialingCode
            }
            cell.selectionStyle = .none
            return cell
            
        default:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "AddAddressCell", for: indexPath) as? AddAddressCell else { return UITableViewCell() }
           
            cell.textfieldTitle.text = AddAddressFields(rawValue: indexPath.row)?.title
            cell.addressTextfield.text = viewModel.getValue(forFieldType: fieldType)
            cell.addressTextfield.tag = fieldType.rawValue
            cell.addressTextfield.delegate = self
            cell.addressTextfield.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
                                               for: .editingChanged)
            cell.alertLbl.textColor = .red
            cell.btnForward.isHidden = !cellVM.fieldType.isDropDownField
            cell.alertLbl.text = cellVM.error?.localizedDescription
            cell.addressTextfield.placeholder = cellVM.fieldType.placeholder
            cell.selectionStyle = .none
            return cell
        }
    }
}

extension AddAddressViewController: CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country) {
        viewModel.updateDialCode("\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())")
    }
}

// MARK: - UITEXT_FIELD_DELEGATE
extension AddAddressViewController : UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        
        let selectedIndex = textField.tag
        let cellVM = viewModel.addAddressFieldType[selectedIndex]
        guard let textfieldType = AddAddressFields(rawValue: selectedIndex) else { return }
        if textfieldType == .select_country || textfieldType == .select_state  {
            self.view.endEditing(true)
        } else {
            self.refreshTableCell(index: selectedIndex, for: cellVM)
        }
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        
        let selectedIndex = textField.tag
        let cellVM = viewModel.addAddressFieldType[selectedIndex]
        let textfieldType = cellVM.fieldType
        viewModel.setValue(forFieldType: textfieldType, value: textField.text)
        self.refreshTableCell(index: selectedIndex, for: cellVM)
    }
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        let selectedIndex = textField.tag
        guard let textfieldType = AddAddressFields(rawValue: selectedIndex) else { return false}
        
        if textfieldType == .select_country {
            self.view.endEditing(true)
            countryListApi(tag: selectedIndex)
            return false
        } else if (textfieldType  == .select_state) {
             self.view.endEditing(true)
            if let _ = viewModel.controller.addAddressDataModel.select_country?.name.emptyIsNIL {
                stateListAPI(tag: selectedIndex)
            }else {
                self.showToast(withMessage: "app_please_select_country_name".localized)
            }
            return false
        }
        return true
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard let textfieldType = AddAddressFields(rawValue: textField.tag) else {return false }
        if textfieldType == .phone_number { // CHECK THAT TEXTFIELD SHOULD ACCEPT ONLY NUMBERIC VALUES
            guard CharacterSet(charactersIn: "1234567890").isSuperset(of: CharacterSet(charactersIn: string)) else {
                return false
            }
            return range.location < 12 // SHOULD ACCEPT ONLY 12 NUMBERS
        }
        return true
    }
}


//MARK:- Seleted Country Delegate Methods

extension AddAddressViewController: CountryPickerViewControllerDelegate {
    func updateSearchAddress(_class: CountryPickerViewController, countryModel: LocationData, searchType: SearchAddressType?, selectedTextFieldIndex: Int?) {
        guard let index = selectedTextFieldIndex else { return }
        if searchType == SearchAddressType.countrySearch {
            if viewModel.controller.addAddressDataModel.select_country?.id != countryModel.id {
                viewModel.controller.addAddressDataModel.select_country = countryModel
                let cellVM = viewModel.addAddressFieldType[index]
                viewModel.controller.addAddressDataModel.select_state = nil
                self.refreshTableCell(index: index, for: cellVM)
                self.tableView.reloadData()
                
            }
        } else if (searchType == SearchAddressType.stateSearch) {
            if viewModel.controller.addAddressDataModel.select_state?.id != countryModel.id {
                viewModel.controller.addAddressDataModel.select_state = countryModel
                let cellVM = viewModel.addAddressFieldType[index]
                self.refreshTableCell(index: index, for: cellVM)
                self.tableView.reloadData()
            }
        }
    }
}

//MARK:- APIs Integration

extension AddAddressViewController {
    
    func countryListApi(tag: Int){
        Utils.showLoading(forTargetVC: self)
        commonManager.fetchcountryListing { error, addressResponse in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                self.showCountryPickerView(delegate: self, selectedIndex: tag, isSearchType: .countrySearch, searchArray: addressResponse?.countries ?? [])
            }else{
                self.showToast(withMessage: error?.localizedDescription ?? "")
                }
        }
    }
    
    func otpSend(phone_code: String, phone_number: String){
        Utils.showLoading(forTargetVC: self)
        commonManager.sendOTP(phoneCode: phone_code, phoneNumber: phone_number) { error, addressResponse in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                print("OTP sent")
                self.showToast(withMessage: addressResponse?.msg ?? "")
                self.viewModel.addFieldsForAddressForm(isOtpSent: true)
                self.tableView.reloadData()
            }else{
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    func stateListAPI(tag: Int) {
        Utils.showLoading(forTargetVC: self)
        searchAddressManager.getStateList(countryID: viewModel.controller.addAddressDataModel.select_country?.id ?? "") { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    self.showCountryPickerView(delegate: self, selectedIndex: tag, isSearchType: .stateSearch, searchArray: self.searchAddressManager.CountryDataArr)
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            }
        }
    }
}

extension AddAddressViewController : DefaultAddressCellDelegate {
    func refreshTable() {
        self.tableView.beginUpdates()
        self.tableView.endUpdates()
    }
}

extension AddAddressViewController : AddAddressViewModelDelegate {
    func addAddress(_viewModel: AddAddressViewModel, didGetError error: YKApiError) {
        self.showAlert(message: error.localizedDescription)
    }

    func addAddress(_viewModel: AddAddressViewModel, didAddAddressSuccessfully message: String) {
        self.addAddressDelegate?.updateAddress()
        self.navigationController?.popViewController(animated: true)
    }
}
extension AddAddressViewController : NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}

