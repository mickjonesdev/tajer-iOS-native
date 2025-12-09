import UIKit

class PopularProductCell: UICollectionViewCell {

    @IBOutlet weak var productImgView : UIImageView!
    @IBOutlet weak var lblProductName : UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCellUI()
    }

    func setupCellUI() {
        
        lblProductName.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        lblProductName.textColor = .white
        
        productImgView.layer.cornerRadius = 16.0
        productImgView.clipsToBounds = true
        productImgView.layer.masksToBounds = true
    }
}
