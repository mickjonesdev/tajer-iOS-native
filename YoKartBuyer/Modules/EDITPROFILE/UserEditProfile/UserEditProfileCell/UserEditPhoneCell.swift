import UIKit
import SKCountryPicker

class UserEditPhoneCell: UITableViewCell {

    @IBOutlet var customNumberView: CustomPhoneNumberField!
    //Phone
    @IBOutlet weak var verifyBtn: MSBButton!
    @IBOutlet weak var phoneTitle: UILabel!
    @IBOutlet weak var countryCodeLbl: UILabel!
    @IBOutlet weak var countryImage: UIImageView!
    @IBOutlet weak var phoneStack: UIStackView!
    @IBOutlet weak var phoneView: MSBView!
    @IBOutlet weak var phoneTF: UITextField!
    @IBOutlet weak var phoneAlertLbl: UILabel!
    
    var selectedCountry: Country?
    var delegate : CustomPhoneNumberFieldDelegate?
    var verifiedNumbers = [String]()
    var alreadyContainNumber = false
    var verifyBtnTap: (() -> ())?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        customiseUI()
    }
    
    func customiseUI() {
        verifyBtn.backgroundColor = .black
        verifyBtn.layer.cornerRadius = 15
        verifyBtn.setTitleColor(.white, for: .normal)
        verifyBtn.setAttributedTitle("app_verify_now".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14)!), for: .normal)
        let locale = Locale.current
        let code = locale.regionCode
        let country = Country(countryCode: code ?? "IN")
//            self.customNumberView.selctedCountry = country
        self.countryImage.image = country.flag
        self.countryCodeLbl.text = country.dialingCode
        self.selectedCountry = country
        self.delegate?.updateSelectedCountry(country: country)
    }

    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    @IBAction func countryBtnAct(_ sender: UIButton) {
        CountryPickerWithSectionViewController.presentController(on: Utils.topViewController()!) { country in
            print("Selected Country: \(country.countryName)")
            self.selectedCountry = country
//            self.countryPickerBtn.setTitle(country.countryName, for: .normal)
            self.countryCodeLbl.text = country.dialingCode
            self.countryImage.image = country.flag
            self.delegate?.updateSelectedCountry(country: country)
        }
    }
    @IBAction func verifyBtnTap(_ sender: UIButton) {
        verifyBtnTap?()
    }    
}

