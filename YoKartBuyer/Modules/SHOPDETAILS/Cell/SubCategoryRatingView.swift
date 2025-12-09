import UIKit

class SubCategoryRatingView: UIView {
    
    //MARK:- CONSTANT'S
    
    //MARK:- IBOUTLET'S
    @IBOutlet weak var vwContent: UIView!
    @IBOutlet weak var lblReviewTitle : UILabel!
    @IBOutlet weak var ratingImg : UIImageView!
    @IBOutlet weak var lblRating : UILabel!

    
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
        Bundle.main.loadNibNamed("SubCategoryRatingView", owner: self, options: nil)
        vwContent.fixInView(self)
        self.setupView()
    }
    
    func setupView() {
        lblReviewTitle.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        lblRating.font = UIFont.appFont(.NunitoSansBold, size: 12.0)
    }
    
}
