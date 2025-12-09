import UIKit

class BankAddressDetail: UITableViewCell {
    
     // MARK: - IBOUTLET's
    @IBOutlet var descriptionTextView: UITextView! {
        didSet {
            guard let textview = descriptionTextView else { return }
            textview.text = "bank_address".localized
            textview.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)!
            textview.layer.borderColor = UIColor.lightGray.cgColor
            textview.layer.borderWidth = 0.5
            textview.layer.cornerRadius = 7
            textview.layer.masksToBounds = true
            textview.textColor =  UIColor.lightGray
            textview.textContainerInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        }
    }
    
     // MARK: - CELL_DEFAULT_METHOD'S
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor =  UIColor.white
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
}
