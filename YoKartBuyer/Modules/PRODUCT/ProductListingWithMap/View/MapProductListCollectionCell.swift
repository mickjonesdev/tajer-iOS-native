import UIKit

class MapProductListCollectionCell: UICollectionViewCell {

    // MARK: - IBAction's

    @IBOutlet weak var productListingView: MapProductsList!
    
    // MARK: - CellDefaultMethods
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    // MARK: - General_Method
    func setupUI(withCellViewModels cellVMs: MapProductsVM?) {
        productListingView.mapCellVM = cellVMs
        productListingView.lblProductName.attributedText = cellVMs?.selprodTitle
        productListingView.lblProductCat.attributedText = cellVMs?.prodtCat
        productListingView.lblCombinePrice.attributedText = cellVMs?.combineProductPrice
        productListingView.productImgView.sd_setImage(with: cellVMs?.productImg, placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
        
        let favImage: UIImage?
        if UserDeafultData.isWishlistEnable == "1" {
            favImage = cellVMs?.isWishList == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav")
        } else {
            favImage = cellVMs?.favouriteId == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav")
        }
        productListingView.btnFavourite.setImage(favImage, for: .normal)

    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}
