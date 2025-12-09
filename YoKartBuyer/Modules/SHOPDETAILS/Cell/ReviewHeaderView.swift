import UIKit
import Cosmos

class ReviewHeaderView: UITableViewCell {

    // Mark: - IBOutlet's
    @IBOutlet weak var headerContaierView: UIView!
    @IBOutlet weak var lblOverAllRating: UILabel!
    @IBOutlet weak var ratingView: CosmosView!
    @IBOutlet weak var lblTotalRatings: UILabel!
    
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
