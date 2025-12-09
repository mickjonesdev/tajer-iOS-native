//
//  NotifyMeVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 17/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit
import SKCountryPicker
protocol CustPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country)
}

class NotifyMeVC: UIViewController {
    
    // MARK: - IBOUTLET'S Configuration
    @IBOutlet weak var notifyHeaderLbl: UILabel!
    @IBOutlet weak var crossView: UIView!
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var emailView: UIView!
    @IBOutlet weak var emailTopViewLbl: UILabel!
    @IBOutlet weak var emaiTxtField: UITextField!
    @IBOutlet weak var phoneTxtField: UITextField!
    @IBOutlet weak var countryFlag: UIImageView!
    @IBOutlet weak var dropDown: UIImageView!
    @IBOutlet weak var countyCodeTextField: UITextField!
    
    @IBOutlet weak var phoneTopLbl: UILabel!
    // @IBOutlet weak var phoneLbl: UILabel!
    var selctedCountry: Country?
    var delegate : CustomPhoneNumberFieldDelegate?
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    var spreportSelprodid:String?
    var productName:String?
    override func viewDidLoad() {
        super.viewDidLoad()
        setupPhoneField()  // Call this method to display the country flag and code
    }
    func isNotify(spno_email:String,spno_phone:String,spno_phone_dcode:String,spno_selprod_id:String){
        Utils.showLoading()
        viewModel.isNotify(spno_email: spno_email, spno_phone: spno_phone, spno_phone_dcode: spno_phone_dcode, spno_selprod_id:spno_selprod_id ){ (success, message, error) in
            Utils.hideLoading()
            self.showToast(withMessage: message ?? "")
            if error == nil{
                if success{
                    self.dismiss(animated: true, completion: nil)
                    self.showToast(withMessage: message ?? "") // Default fallback message

                }else{
                    
                }
            }else{
                if error?.code == -1009 {
                    //self.showToast(withMessage: "Internet connection lost.")
                } else {
                    self.showToast(withMessage: error?.localizedDescription ?? "")
                }
            }
        }
    }
    private func setupPhoneField() {
        saveBtn.setTitle("app_submit".localized, for: .normal)
        notifyHeaderLbl.text = "app_notify_me".localized
        emaiTxtField.placeholder = "app_email".localized
        phoneTxtField.placeholder = "app_phone_number".localized
        crossView.layer.cornerRadius = crossView.frame.size.width / 2
        crossView.clipsToBounds = true
        crossView.backgroundColor = defaultBackgroundColor
        saveBtn.layer.cornerRadius = 5
        emaiTxtField.delegate = self
        phoneTxtField.delegate = self
      //  crossView.layer.cornerRadius = 4
        // Initially hide the labels
       // phoneLbl.isHidden = true
        emailTopViewLbl.isHidden = true
        phoneTopLbl.isHidden = true
        // Set default country to current locale country
        let locale = Locale.current
        let country = Country(countryCode:  "QA")//locale.regionCode ??
        
        selctedCountry = country
        countryFlag.image = country.flag  // Display the country's flag
        countyCodeTextField.text = country.dialingCode  // Display the dialing code in the text field
        
    }
    
    @IBAction func didPressSaveBtn(_ sender: Any) {
//        "app_email_cannot_be_empty" = "Email cannot be empty";
//        "app_please_enter_a_valid_email" = "Please enter a valid email";
//        "app_phone_number_cannot_be_empty" = "Phone number cannot be empty";
//        "app_phone_number_must_be_between_digits" = "Phone number must be between 7 to 15 digits";
//        "app_please_select_a_country" = "Please select a country";
//        guard let email = emaiTxtField.text, !email.isEmpty else {
//            showAlert(message: "app_email_cannot_be_empty".localized)
//            return
//        }
//
//        // Validate Email
//        if !validateEmail(email) {
//            showAlert(message: "app_please_enter_a_valid_email".localized)
//            return
//        }
//
//        guard let phone = phoneTxtField.text, !phone.isEmpty else {
//            showAlert(message: "app_phone_number_cannot_be_empty".localized)
//            return
//        }
//
//        // Validate Phone Number length (between 9 and 15 digits)
//        if !validatePhoneNumber(phone) {
//            showAlert(message: "app_phone_number_must_be_between_digits".localized)
//            return
//        }
//
//        // Ensure country is selected
//        guard let country = selctedCountry else {
//            showAlert(message: "app_please_select_a_country".localized)
//            return
//        }

        // Prepare phone number with country dialing code
       // let phoneWithCode = (country.dialingCode ?? "") + phone

        // Ensure product ID exists before making the API call
        

        // Proceed with the API call
        isNotify(spno_email: emaiTxtField.text ?? "", spno_phone: phoneTxtField.text ?? "", spno_phone_dcode: countyCodeTextField.text ?? "", spno_selprod_id: spreportSelprodid ?? "")

    }
    func validateEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailTest = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailTest.evaluate(with: email)
    }
    
    func validatePhoneNumber(_ phone: String) -> Bool {
        let phoneRegex = "^[0-9]{7,15}$" // Updated for 7 to 15 digits
        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phoneTest.evaluate(with: phone)
    }
    
    // MARK: - Helper Methods
    func showAlert(message: String) {
        let alert = UIAlertController(title: "", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: nil))
        self.present(alert, animated: true, completion: nil)
    }
    
    @IBAction func didPressBackBtn(_ sender: Any) {
        dismiss(animated: true)
    }
    @IBAction func didPressCountyCodeBtn(_ sender: Any) {
        guard let topViewController = Utils.topViewController() else { return }
        
        let countryController = CountryPickerWithSectionViewController.presentController(on: topViewController) { [weak self] (country: Country) in
            guard let self = self else { return }
            self.selctedCountry = country
            self.countryFlag.image = country.flag
            self.countyCodeTextField.text = country.dialingCode
            self.delegate?.updateSelectedCountry(country: country)
        }
        
        countryController.detailColor = UIColor.appThemeNavigationColor
        countryController.modalPresentationStyle = .fullScreen
    }
}
extension NotifyMeVC: UITextFieldDelegate {
    
    // Called when a text field starts editing
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == phoneTxtField {
            // Check if the replacement string contains only digits
            let allowedCharacterSet = CharacterSet.decimalDigits
            let replacementCharacterSet = CharacterSet(charactersIn: string)
            
            // Ensure the replacement string contains only digits
            guard allowedCharacterSet.isSuperset(of: replacementCharacterSet) else {
                return false
            }
            
            // Ensure the total length does not exceed 16 characters
            let currentText = textField.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 15
        }
        return true
    }

    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == emaiTxtField {
            // Show email label and hide phone label
            emailTopViewLbl.isHidden = false
            phoneTopLbl.isHidden = true
        } else if textField == phoneTxtField {
            // Show phone label and hide email label
            phoneTopLbl.isHidden = false
            emailTopViewLbl.isHidden = true
        }
    }
    
    // Called when editing ends in a text field
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == emaiTxtField {
            emailTopViewLbl.isHidden = true
        } else if textField == phoneTxtField {
            phoneTopLbl.isHidden = true
        }
    }
}
