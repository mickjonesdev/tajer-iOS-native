import UIKit

class FiltersCollectionCell: UICollectionViewCell {

    @IBOutlet weak var containerView: MSBView!
    @IBOutlet weak var lblTitle: UILabel!
    
    var filterModel: FilterMapVM? {
        didSet {
            guard let model = filterModel else { return }
            lblTitle.attributedText = (model.title).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.white)
            if model.isFilterApplied == true {
                containerView.borderWidth = 2
                containerView.borderColor = .white
            } else {
                containerView.borderWidth = 1
                containerView.borderColor = UIColor.white.withAlphaComponent(0.5)
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
}
