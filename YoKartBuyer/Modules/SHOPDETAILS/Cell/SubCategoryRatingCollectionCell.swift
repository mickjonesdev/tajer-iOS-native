import UIKit

class SubCategoryRatingCollectionCell: UICollectionViewCell {
        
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


class RatingAspectsCellVM {
   var ratingsModel: RatingAspects?
   var ratingType: NSMutableAttributedString?
   let rating : NSMutableAttributedString?
    
    init(model: RatingAspects) {
        self.ratingsModel = model
        self.ratingType  = model.ratingtype_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        self.rating = model.sprating_rating?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 12.0)!).addForgroundColor(.textBlackColor)
    }
}
