import UIKit

class AgreeReviewTerms: UITableViewCell {

    @IBOutlet weak var btnTermsCheckmark : UIButton!
    @IBOutlet weak var lblTermsConditions : UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        btnTermsCheckmark.tintColor = .buttonbagroundColor
        lblTermsConditions.text = "I Agree That My Review, Including My Name, Username, May Be Shared By Tajer - تاجر On Its Website And Mobile App To The Public. Further Details Of Which Are Set Out In The Privacy Policy Which I Have Previously Consented";
    //    lblTermsConditions.attributedText = "app_i_agree_that_my_review_including_my_name".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.textBlackColor)
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}
