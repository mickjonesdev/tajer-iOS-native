
import UIKit

class SubCategoryRatingTableCell: UITableViewCell {

    @IBOutlet weak var ratingView: SubCategoryRatingView!
    
    var setModelData : RatingAspectsCellVM? {
        didSet {
            guard let model = setModelData else { return }
            ratingView.lblReviewTitle.attributedText = model.ratingType
            ratingView.lblRating.attributedText = model.rating
        }
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
}
