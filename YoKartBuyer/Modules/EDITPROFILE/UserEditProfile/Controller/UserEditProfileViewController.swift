import Foundation
import UIKit
import Alamofire
import SDWebImage
import SKCountryPicker

class UserEditProfileViewController : BaseVC {
    
    //MARK:- IBOUTLET'S
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var profileImage : MSBImageView!
    @IBOutlet weak var btnAddImage : MSBButton!
    @IBOutlet weak var btnUpdateDetail : MSBButton!
    
    @IBOutlet weak var editProfileLbl: UILabel!
    @IBOutlet weak var navigationView: UIView!
    // MARK: - Variable's
    var picker = UIImagePickerController();
    var alert =  UIAlertController()
    var viewController: UIViewController?
    var pickImageCallback : ((UIImage) -> ())?;
    var selectedImage : UIImage?
    var localDateOfBirth:String?
    //MARK:- PRIVATE_ACCESS_VARIABLES'S
    private var seletedIndex: UserEditProfileFields?
   
    private lazy var searchAddressManager: YKAddressSearchManager = {
        return YKAddressSearchManager()
    }()
    
    lazy var viewModel : UserEditProfileViewModel = {
        return UserEditProfileViewModel(delegate: self)
    }()
    
    //MARK:- VIEW_LIFE_CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        _setUpMainView()
    }
    
    //MARK:- GENERAL_METHODS
    private func _setUpMainView() {
        editProfileLbl.attributedText = "Edit Profile".localized.toAttributedString().addForgroundColor(.white).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 17.0)!)
        _tableViewSetup()
        //_setNavigationBar()
        
        // SET PROFILE IMAGE
        profileImage.layer.borderColor = UIColor.lightGray.cgColor
        profileImage.borderWidth = 1
        profileImage.contentMode = .scaleToFill
        profileImage.isCircular = true
        if UserDeafultData.userImage != nil{
            let profileImage = "\(UserDeafultData.userImage ?? "")" ///\(dateStr)
            if let url = URL(string: profileImage) {
                updateProfileImage(url: url)
            }
        }
        
//        btnAddImage.setImage(UIImage(named:"edit_icon"), for: .normal)
        btnAddImage.backgroundColor = UIColor.appThemeNavigationColor
        btnUpdateDetail.setTitle("app_update".localized, for: .normal)
        btnUpdateDetail.setTitleColor(UIColor.buttonTextColor, for: .normal)
        btnUpdateDetail.backgroundColor = UIColor.buttonbagroundColor
        btnUpdateDetail.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        
        if ((viewModel.editProfileModel.User_phone_dcode?.emptyIsNIL) == nil) && UserDeafultData.isLoginWithMobileEnable != "1" {
            let locale = Locale.current
            let code = locale.regionCode
            let country = Country(countryCode: code ?? "IN")
            viewModel.editProfileModel.User_phone_dcode = "\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())"
        }
    }
    
    private func _setNavigationBar() {
        let back = UIImage(named: "back")?.withRenderingMode(.alwaysTemplate)
        self.navigationItem.leftBarButtonItem = UIBarButtonItem(image: back, style:.plain, target: self, action: #selector(btnBackAction(_:)))
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        navigationController?.navigationBar.isHidden = false
        navigationController?.navigationBar.barTintColor =  UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        navigationItem.title = "app_edit_profile".localized
    }
    
    private func _tableViewSetup() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.estimatedRowHeight = UITableView.automaticDimension
        self.tableView.register(UserEditProfileCell.nib, forCellReuseIdentifier: UserEditProfileCell.identifier)
        self.tableView.register(UserEditPhoneCell.nib, forCellReuseIdentifier: UserEditPhoneCell.identifier)
    }
    func profileFormDidGetError() {
        self.tableView.reloadData()
    }
    
    func refreshTableCell(index: Int, for cellViewModel : EditProfileTextFieldViewModel, name: String = "", refreshTable: Bool = false) {
        cellViewModel.error = nil
        let indexPath = IndexPath.init(row: index, section: 0)
        guard let cell = self.tableView.cellForRow(at: indexPath) as? UserEditProfileCell else {
            
            // PERFORM ACTION FOR PHONE NUMBER FIELD
            guard let cell = self.tableView.cellForRow(at: indexPath) as? UserEditPhoneCell else { return }
            cell.phoneView.isHidden = true
            cell.customNumberView.txtFldPhone.leadingAssistiveLabel.text = cellViewModel.error?.localizedDescription
            let textfieldType = cellViewModel.textFieldType
            if textfieldType != .dateOfBirth{
                viewModel.setValue(forFieldType: textfieldType, value: name)
            }
            if refreshTable{
                self.tableView.reloadData()
            }
            return
        }
        
        cell.txtFldUserDetail.leadingAssistiveLabel.text = cellViewModel.error?.localizedDescription
        let textfieldType = cellViewModel.textFieldType
        if textfieldType != .dateOfBirth{
            viewModel.setValue(forFieldType: textfieldType, value: name)
        }else{
            self.localDateOfBirth = name
        }
        if refreshTable{
            self.tableView.reloadData() //reloadRows(at: [IndexPath.init(row: index, section: 0)], with: .automatic)
        }
        
    }
    
    func updateProfileImage(url: URL? = nil) {
        let date = Date()
        let profileImage = "\(url?.absoluteString ?? "")/\(date.toString(dateFormat: DateFormatterType.fullDateWithTimeSeconds.rawValue))"
        let imgUrl = URL.init(string: profileImage)
        self.profileImage.image = nil
        self.profileImage.sd_setImage(with: imgUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
         NotificationCenter.default.post(name: .profileTabBarSeleted, object: nil)
    }
    
    //MARK:- IBACTION
    
    @IBAction func dismissBtn(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
    
    
    @IBAction func editProfileImage() {
        self.selectImage(self) { image in
            self.selectedImage = image
            if self.selectedImage != nil {
                self.changeImage(image: self.selectedImage ?? UIImage())
            } else {
                self.viewModel.removeProfileImage()
            }
        }
    }
    
    @IBAction func btnUpdateUserDetail(_ sender : UIButton) {
        viewModel.setValue(forFieldType: .dateOfBirth, value: self.localDateOfBirth)
        self.viewModel.tryValidateEditProfileDetails()
    }
    
    @objc func btnBackAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @objc func handleDatePicker() {
        guard let seletedRow = seletedIndex?.rawValue else { return }
        let indexPath = IndexPath(row: seletedRow, section: 0)
        
        guard let cell = self.tableView.cellForRow(at: indexPath) as? UserEditProfileCell else { return }
        if let datePicker = cell.txtFldUserDetail.inputView as? UIDatePicker {
            datePicker.maximumDate = Date()
//            let dateFormatter = DateFormatter()
//            dateFormatter.dateFormat = "yyyy-MM-dd"
//           // let now = Date()
//            let formatter = DateFormatter()
//            formatter.timeZone = TimeZone.current
//            formatter.dateFormat = "yyyy-MM-dd"
//            let selectedDate = formatter.string(from: datePicker.date)
            
            let selectedDate =  datePicker.date.toString(dateFormat: DateFormatterType.yearMonthDay.rawValue)
            cell.txtFldUserDetail.text = selectedDate
            self.view.endEditing(true)
            let cellVM = viewModel.editProfileTextFieldViewModels[seletedRow]
            self.refreshTableCell(index: seletedRow, for: cellVM, name: selectedDate, refreshTable: true)
        }
    }
}

//MARK:- UITABLE_VIEW_DELEGATE
extension UserEditProfileViewController : UITableViewDelegate {
    
}

//MARK:- UITABLE_VIEW_DATA_SOURCE
extension UserEditProfileViewController : UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.editProfileTextFieldViewModels.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cellVM = viewModel.editProfileTextFieldViewModels[indexPath.row]
        let editProfileFields = cellVM.textFieldType
        guard let cell = tableView.dequeueReusableCell(withIdentifier: UserEditProfileCell.identifier, for: indexPath) as? UserEditProfileCell else { return UITableViewCell() }
        cell.selectionStyle = .none
        cell.txtFldUserDetail.keyboardType = cellVM.textFieldType.keyboardType
        cell.txtFldUserDetail.tag = cellVM.textFieldType.rawValue
        cell.txtFldUserDetail.label.text = cellVM.textFieldType.title()
        cell.txtFldUserDetail.textColor = .textBlackColor
        cell.txtFldUserDetail.setTextColor(.textBlackColor, for: .normal)
        cell.txtFldUserDetail.text = viewModel.getValue(forFieldType: cellVM.textFieldType)
        cell.txtFldUserDetail.delegate = self
        cell.txtFldUserDetail.leadingAssistiveLabel.text = cellVM.error?.localizedDescription
        cell.txtFldUserDetail.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
                                        for: .editingChanged)
        cell.btnForward.isHidden = true
        
        switch editProfileFields {
            
            
            
        case .dateOfBirth:
            if viewModel.editProfileModel.dateOfBirth != "0000-00-00" &&  viewModel.editProfileModel.dateOfBirth != nil {
                cell.isUserInteractionEnabled = false
                cell.txtFldUserDetail.setTextColor(.lightGray, for: .normal)
                cell.txtFldUserDetail.textColor = .lightGray
                cell.txtFldUserDetail.text = viewModel.editProfileModel.dateOfBirth
                self.localDateOfBirth = viewModel.editProfileModel.dateOfBirth
            } else {
                cell.txtFldUserDetail.text = self.localDateOfBirth
                cell.txtFldUserDetail.setInputViewDatePicker(target: self, selector: #selector(handleDatePicker))
            }
            return cell
        case .email:
            cell.isUserInteractionEnabled = false
            cell.txtFldUserDetail.setTextColor(.lightGray, for: .normal)
            cell.txtFldUserDetail.textColor = .lightGray

            return cell
        
        case .phone:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: UserEditPhoneCell.identifier, for: indexPath) as? UserEditPhoneCell else { return UITableViewCell() }
            cell.phoneView.isHidden = true
            cell.selectionStyle = .none
            cell.phoneTF.keyboardType = cellVM.textFieldType.keyboardType
            cell.phoneTF.tag = cellVM.textFieldType.rawValue
            cell.phoneTF.text = cellVM.textFieldType.title()
            cell.phoneTF.text = viewModel.getValue(forFieldType: cellVM.textFieldType)
            cell.phoneTF.delegate = self
            cell.phoneAlertLbl.text = cellVM.error?.localizedDescription
            cell.phoneTF.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
                                            for: .editingChanged)
            if let code = viewModel.editProfileModel.User_phone_dcode?.components(separatedBy: "-"),(code.last?.emptyIsNIL) != nil {
                let country = Country(countryCode: code.last?.uppercased() ?? "IN")
                cell.selectedCountry = country
                cell.countryImage.image = country.flag
                cell.countryCodeLbl.text = country.dialingCode
            }
            if UserDeafultData.isLoginWithMobileEnable != "1" {
                cell.isUserInteractionEnabled = true
                cell.customNumberView.btnCountryPicker.isUserInteractionEnabled = true
                cell.customNumberView.txtFldPhone.isUserInteractionEnabled = true
                cell.customNumberView.countryCodeLabel.textColor = .textBlackColor
                cell.customNumberView.txtFldPhone.textColor = .textBlackColor
                cell.customNumberView.txtFldPhone.setTextColor(.textBlackColor, for: .normal)
            }else {
                cell.isUserInteractionEnabled = false
                cell.customNumberView.btnCountryPicker.isUserInteractionEnabled = false
                cell.customNumberView.txtFldPhone.isUserInteractionEnabled = false
                cell.customNumberView.countryCodeLabel.textColor = .lightGray
                cell.customNumberView.txtFldPhone.setTextColor(.lightGray, for: .normal)
            }
            
            return cell
        case .name:
            cell.isUserInteractionEnabled = true
            cell.txtFldUserDetail.keyboardType = .default
           return cell
        case .country, .state:
            cell.btnForward.isHidden = false
            fallthrough
            
        default:
             cell.isUserInteractionEnabled = true
            return cell
        }
    }
}

// MARK:- CustomPhoneNumberFieldDelegate'S
extension UserEditProfileViewController : CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country) {
        viewModel.editProfileModel.User_phone_dcode = "\(country.dialingCode ?? "+91")-\(country.countryCode.lowercased())"
    }
}

//MARK:- UITEXTFIELD_DELEGATE_METHODS
extension UserEditProfileViewController : UITextFieldDelegate {
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        let cellVM = viewModel.editProfileTextFieldViewModels[textField.tag]
        seletedIndex = cellVM.textFieldType
        
        switch cellVM.textFieldType {
            
        case .name:
            textField.inputView = nil
            textField.inputAccessoryView = nil
            textField.reloadInputViews()
            
        case .country:
            textField.resignFirstResponder()
            self.countryListApi(tag: textField.tag)
            return false
            
        case .state:
            textField.resignFirstResponder()
            if let _ = viewModel.editProfileModel.state?.name.emptyIsNIL {
                self.stateListAPI(tag: textField.tag)
            }else {
                if (viewModel.editProfileModel.country?.name.emptyIsNIL == nil) {
                    self.showToast(withMessage: "app_please_select_country_name".localized)
                }else {
                    self.stateListAPI(tag: textField.tag)
                }
            }
            return false
            
        default:
            break
        }
        
        cellVM.error = nil
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        let cellVM = viewModel.editProfileTextFieldViewModels[textField.tag]
        self.refreshTableCell(index: textField.tag, for: cellVM, name:  textField.text ?? "", refreshTable: false)
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard let textfieldType = UserEditProfileFields(rawValue: textField.tag) else {return false }
        if textfieldType == .dateOfBirth { // USER SHOULD BE UNABLE TO EDIT TEXT FOR DATE OF BIETH FIELD
            return false
        }
        
        if textfieldType == .phone { // CHECK THAT TEXTFIELD SHOULD ACCEPT ONLY NUMBERIC VALUES
            guard CharacterSet(charactersIn: "1234567890").isSuperset(of: CharacterSet(charactersIn: string)) else {
                return false
            }
            return range.location < 12 // SHOULD ACCEPT ONLY 12 NUMBERS
        }
        return true
    }
}

//MARK:- Seleted Country Delegate Methods

extension UserEditProfileViewController: CountryPickerViewControllerDelegate {
    
    func updateSearchAddress(_class: CountryPickerViewController, countryModel: LocationData, searchType: SearchAddressType?, selectedTextFieldIndex: Int?) {
        guard let index = selectedTextFieldIndex else { return }
        if searchType == SearchAddressType.countrySearch {
            if viewModel.editProfileModel.country?.id != countryModel.id {
                viewModel.editProfileModel.country = countryModel
                let cellVM = viewModel.editProfileTextFieldViewModels[index]
                viewModel.editProfileModel.state = nil
                self.refreshTableCell(index: index, for: cellVM, name:countryModel.name, refreshTable: true)
                
            }
        } else if (searchType == SearchAddressType.stateSearch) {
            if viewModel.editProfileModel.state?.id != countryModel.id {
                viewModel.editProfileModel.state = countryModel
                let cellVM = viewModel.editProfileTextFieldViewModels[index]
                self.refreshTableCell(index: index, for: cellVM, name:countryModel.name, refreshTable: true)
            }
        }
    }
}

//MARK:- APIs Integration

extension UserEditProfileViewController {
    
    func countryListApi(tag: Int){
        Utils.showLoading(forTargetVC: self)
        searchAddressManager.getCountries{ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.showCountryPickerView(delegate: self, selectedIndex: tag, isSearchType: .countrySearch, searchArray: self.searchAddressManager.CountryDataArr)
                }else{
                    self.showToast(withMessage: message ?? "")
                }
            }
        }
    }
    
    func stateListAPI(tag: Int) {
        Utils.showLoading(forTargetVC: self)
        searchAddressManager.getStateList(countryID: viewModel.editProfileModel.country?.id ?? "") { (success, message, error) in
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
    
    func changeImage(image: UIImage) {
        var dict  = [String: Any]()
        dict["cropped_image"] = image
        dict["action"] = "avatar"
        Utils.showLoading(forTargetVC: self)
        viewModel.userEditProfileManager.changeUserImage(image: dict, completion: { (isSucess, message) in
            Utils.hideLoading(forTargetVC: self)
            if isSucess {
                self.viewModel.editProfileModel.profileImgUrl = self.viewModel.userEditProfileManager.updateImageResponseModel.file
                self.profileImage.sd_setImage(with: URL(string: self.viewModel.editProfileModel.profileImgUrl ?? ""), placeholderImage: nil, options: [], progress: nil, completed: nil)
                NotificationCenter.default.post(name: .profileTabBarSeleted, object: nil)
                if UserDeafultData.currentLanguage?.language_code == "AR" {
                    self.showToast(withMessage: "تحميل الملف بنجاح")
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            }
        })
    }
}

extension UserEditProfileViewController : UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    // MARK: - General Method's
    func selectImage(_ viewController: UIViewController, _ callback: @escaping ((UIImage) -> ())) {
        pickImageCallback = callback;
        self.viewController = viewController;
        
        let cameraAction = UIAlertAction(title: "app_camera".localized, style: .default){
            UIAlertAction in
            self.openCamera()
        }
        let gallaryAction = UIAlertAction(title: "app_gallery".localized, style: .default){
            UIAlertAction in
            self.openGallery()
        }
        
        let removeImageActionButton = UIAlertAction(title: "app_remove_image".localized, style: .default) { _ in
            guard UserDeafultData.loginToken != nil else {
                return
            }
            self.viewModel.removeProfileImage()
        }
        
        let cancelAction = UIAlertAction(title: "app_cancel".localized, style: .cancel){
            UIAlertAction in
        }
        
        picker.delegate = self
        
        alert = UIAlertController(title: "app_choose_image".localized, message: nil, preferredStyle: .actionSheet)
        alert.addAction(cameraAction)
        alert.addAction(gallaryAction)
        alert.addAction(removeImageActionButton)
        alert.addAction(cancelAction)
        alert.popoverPresentationController?.sourceView = self.viewController!.view
        viewController.present(alert, animated: true, completion: nil)
    }
    
    func openCamera(){
        alert.dismiss(animated: true, completion: nil)
        if(UIImagePickerController .isSourceTypeAvailable(.camera)){
            picker.sourceType = .camera
            picker.allowsEditing = true
            picker.modalPresentationStyle = .overCurrentContext
            self.viewController!.present(picker, animated: true, completion: nil)
        }
    }
    

    func openGallery() {
        
        if UIImagePickerController.isSourceTypeAvailable(.savedPhotosAlbum){
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
            imagePicker.modalPresentationStyle = .overCurrentContext
            self.present(imagePicker, animated: true, completion: nil)
            
        } else {
            let alert  = UIAlertController(title: "Warning", message: "You don't have permission to access gallery.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true, completion: nil)
        
        if let image = info[.editedImage] as? UIImage {
            self.profileImage.image = image
            pickImageCallback?(image)
        } else if let image = info[.originalImage] as? UIImage {
            self.profileImage.image = image
            pickImageCallback?(image)
        }
    }
}

