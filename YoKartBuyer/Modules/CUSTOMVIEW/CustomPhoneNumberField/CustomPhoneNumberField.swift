import UIKit
import PureLayout
import SKCountryPicker

protocol CustomPhoneNumberFieldDelegate {
    func updateSelectedCountry(country: Country)
}
class CustomPhoneNumberField: UIView {
    
    //MARK:- CONSTANT'S
    
    //MARK:- IBOUTLET'S
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var vwContent: UIView!
    @IBOutlet weak var viewTextFieldContainer : UIView!
    @IBOutlet var lblError : EdgeInsetLabel!
    @IBOutlet weak var containerView: MSBView!
    @IBOutlet weak var countryCodeView: UIView!
    @IBOutlet weak var countryFlagImageView: UIImageView!
    @IBOutlet weak var btnCountryPicker: UIButton!
    
    lazy var txtFldPhone: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    @IBOutlet weak var countryCodeLabel: UILabel! {
        didSet {
            guard let label = self.countryCodeLabel else {return}
            label.textColor = UIColor.userAunteticationPageColor
        }
    }
    
    var selctedCountry: Country?
    var delegate : CustomPhoneNumberFieldDelegate?
    var identifier: String {
        return String(describing: self)
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.commonInit()
    }
    
    func commonInit() {
        Bundle.main.loadNibNamed("CustomPhoneNumberField", owner: self, options: nil)
        vwContent.fixInView(self)
        self.setupView()
    }
    
    func setupView() {
        viewTextFieldContainer.addSubview(txtFldPhone)
        txtFldPhone.autoPinEdgesToSuperviewEdges()
        txtFldPhone.backgroundColor = UIColor.clear
        
        let locale = Locale.current
        let country = Country(countryCode: locale.regionCode ?? "IN")
        self.selctedCountry = country
        self.countryFlagImageView.image = country.flag
        self.countryCodeLabel.text = country.dialingCode
        
        txtFldPhone.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 16.0)
        txtFldPhone.backgroundColor = UIColor.clear
        txtFldPhone.keyboardType = .numberPad
        
        
        lblTitle.attributedText = "Phone Number*".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        addCountryPickerViewINTextField()
    }
    
    func addCountryPickerViewINTextField() {
        let view = UIView(frame: CGRect(x: 0, y: 0, width: self.countryCodeView.frame.size.width, height: self.countryCodeView.frame.height-5))
        view.addSubview(self.countryCodeView)
        countryCodeView.autoPinEdgesToSuperviewEdges()
        self.txtFldPhone.leftViewMode = UITextField.ViewMode.always
        self.txtFldPhone.leftView = view
    }
    
    @IBAction func didTapOnSelectCountryCodeButtonAction(_ sender: UIButton) {
        guard let topViewController = Utils.topViewController() else { return }
        
        if let code = selctedCountry?.countryCode.emptyIsNIL {
            let country = Country.init(countryCode: code)
            CountryManager.shared.lastCountrySelected = country
        }
        
        let countryController = CountryPickerWithSectionViewController.presentController(on: topViewController) { [weak self] (country: Country) in
            guard let self = self else { return }
            self.selctedCountry = country
            self.countryFlagImageView.image = country.flag
            self.countryCodeLabel.text = country.dialingCode
            self.delegate?.updateSelectedCountry(country: country)
        }
        countryController.detailColor = UIColor.appThemeNavigationColor
        //countryController.modalPresentationStyle = .fullScreen
        //countryController.providesPresentationContextTransitionStyle = true
        //countryController.definesPresentationContext = true
        vwContent.layoutIfNeeded()
        self.layoutIfNeeded()
    }
}


