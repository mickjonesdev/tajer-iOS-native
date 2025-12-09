import Foundation
import UIKit

class FilterSortByCel: UITableViewCell {

    @IBOutlet weak var btnIsSelected: UIButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblColor: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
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
