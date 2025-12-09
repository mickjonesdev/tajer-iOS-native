import UIKit

class BadgesCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var badgeImView: MSBImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    func setupView(badges: Badges?) {
        if let url = URL(string: badges?.url ?? "") {
            badgeImView.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder") , options: [], progress: nil, completed: nil)
        }
       
        }
    
}
