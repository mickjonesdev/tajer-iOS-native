import UIKit

class SignupTermsCell: UITableViewCell {
    
    // MARK: - IBOUTLET'S
    @IBOutlet weak var txtViewTermAndCondition: UITextView!
    @IBOutlet weak var btnTermsCheckmark : UIButton!
    @IBOutlet weak var lblTermsConditions : UILabel!
    
    @IBOutlet weak var btnSignMeUpCheckmark : UIButton!
    @IBOutlet weak var lblSignMeUp : UILabel!
    
    @IBOutlet weak var termsStackView : UIStackView!
    @IBOutlet weak var newsLetterStackView : UIStackView!
    
    var termsAndConditionsURL = BASE_URL.appending("/terms")
    var privacyURL            = BASE_URL.appending("/cms/view/3")
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCellUI()
    }
    
    // MARK: - GENERAL_METHOD'S
    func setupCellUI() {
        
        contentView.backgroundColor = UIColor.white
        lblTermsConditions.textColor = UIColor.userAunteticationPageColor
        btnSignMeUpCheckmark.tintColor = UIColor.radioSelect
        btnTermsCheckmark.tintColor = UIColor.radioSelect
        
        // ADD FONT CUSTOMISATIONS FOR REGISTER
        let str = "app_agree_terms_conditions".localized
        let attributedString = NSMutableAttributedString(string: str)
        var foundRange = attributedString.mutableString.range(of: "app_terms".localized, options: .caseInsensitive)
        attributedString.addAttribute(.link, value: termsAndConditionsURL, range: foundRange)
        attributedString.addUnderline(range: foundRange)
        let privacyRange = attributedString.mutableString.range(of: "app_privacy_policy".localized, options: .caseInsensitive)
        attributedString.addAttribute(.link, value: privacyURL, range: privacyRange)
        attributedString.addUnderline(range: privacyRange)
        txtViewTermAndCondition.isEditable = false
        txtViewTermAndCondition.isUserInteractionEnabled = true
        txtViewTermAndCondition.attributedText = attributedString.addForgroundColor(.yellow, range: privacyRange)
        txtViewTermAndCondition.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        txtViewTermAndCondition.linkTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.textBlackColor]
        //lblTermsConditions.isUserInteractionEnabled = true
//        let tapGesture = UITapGestureRecognizer.init(target: self, action: #selector(tappedOnLabel(_:)))
//        tapGesture.numberOfTouchesRequired = 1
//        lblTermsConditions.addGestureRecognizer(tapGesture)
        
        
        lblSignMeUp.text = "app_caption_newsletter_text".localized.localized
        lblSignMeUp.textColor = UIColor.userAunteticationPageColor
        lblSignMeUp.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        lblTermsConditions.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
       
    }
    
    // MARK: - TAP_GESTURE
    @objc func tappedOnLabel(_ gesture: UITapGestureRecognizer) {
        guard let text = lblTermsConditions.text else { return }
        let termsConditionRange = (text as NSString).range(of: "app_terms".localized, options: .caseInsensitive)
        let privacyPolicyRange = (text as NSString).range(of: "app_privacy_policy".localized, options: .caseInsensitive)

        if gesture.didTapAttributedTextInLabel(label: lblTermsConditions, inRange: termsConditionRange) {
            if let url = Utils.topViewController()?.handleLanguageCurrency(urlString: &termsAndConditionsURL, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode) {
                UIApplication.shared.open(url)
            }
            
        } else if gesture.didTapAttributedTextInLabel(label: lblTermsConditions, inRange: privacyPolicyRange) {
            if let url = Utils.topViewController()?.handleLanguageCurrency(urlString: &privacyURL, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode){
                UIApplication.shared.open(url)
            }
        } else {
            print("Tapped none") // Showing any one page from privacy + terms as in arabic content is not macthing
            if let url = Utils.topViewController()?.handleLanguageCurrency(urlString: &termsAndConditionsURL, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode) {
                UIApplication.shared.open(url)
            }
        }
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}

