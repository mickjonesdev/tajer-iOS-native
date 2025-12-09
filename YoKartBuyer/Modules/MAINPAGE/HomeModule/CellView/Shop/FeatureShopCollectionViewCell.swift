import UIKit

class FeatureShopCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var shopLogoImage: MSBImageView!
    @IBOutlet weak var lblShopName: UILabel!
    @IBOutlet weak var lblShopAddress: UILabel!
    @IBOutlet weak var lblShopRating: UILabel!
    @IBOutlet weak var imgContainerView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
    }
    
    func setupView(model: HomeShopCellViewModel?) {
        lblShopName.attributedText = model?.shopNamee
        lblShopAddress.attributedText = model?.shopAddress
        lblShopRating.attributedText = model?.shopRating
        if let url =  model?.shopLogo {
            shopLogoImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
    }
}
