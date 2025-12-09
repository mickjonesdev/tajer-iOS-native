
import UIKit

let appGrayColor = UIColor(red: 177.0 / 255.0 , green: 198.0 / 255.0, blue: 207.0 / 255.0, alpha: 1) // #B1C6CF
let buttonTopGradientColor = UIColor.init(red: 221.0 / 255.0, green: 230.0 / 255.0, blue: 235.0 / 255.0, alpha: 1) // #DDE6EB


class WishlistItemCell: UITableViewCell {
    
    
    @IBOutlet weak var cardView : MSBView!
    @IBOutlet weak var productImgView : UIImageView!
    @IBOutlet weak var lblProductTitle : UILabel!
    @IBOutlet weak var lblProductPrice : UILabel!
    @IBOutlet weak var lblRecentPrice : UILabel!
    @IBOutlet weak var lblOffPricePercentage : UILabel!
    @IBOutlet weak var btnDelete : MSBButton!
    @IBOutlet weak var btnMoveToCart : MSBButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.setFont()
        setupStaticView()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func setFont() {
        lblProductTitle.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        lblProductPrice.font = UIFont.appFont(DefaultFont.NunitoSansExtraBold, size: 18.0)
        lblRecentPrice.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 12.0)
        lblOffPricePercentage.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 12.0)
        
        btnDelete.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 12.0)
        btnMoveToCart.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 12.0)
    }
    
    func setupStaticView() {
        productImgView.layer.cornerRadius = 10.0
        productImgView.layer.masksToBounds = true
        productImgView.clipsToBounds = true
        lblRecentPrice.textColor = UIColor.userAunteticationPageColor.withAlphaComponent(0.5)
        lblOffPricePercentage.textColor = .redThemeColor
        lblProductPrice.textColor = UIColor.greemTranstationColor
        lblProductTitle.textColor = .userAunteticationPageColor
        cardView.backgroundColor = .white
        btnMoveToCart.setTitleColor(appThreamColor, for: .normal)
        btnMoveToCart.applyGradient(colours: [buttonTopGradientColor, appGrayColor])
        btnDelete.setTitleColor(appThreamColor, for: .normal)
        btnDelete.applyGradient(colours: [buttonTopGradientColor, appGrayColor])
        contentView.backgroundColor = defaultBackgroundColor
        
    }
    
    
    func setupCellUI(cellVM: ProductCellViewModel?, currency: String) {
        guard let wishListData = cellVM?.product else { return }
        if let imageUrl = URL(string: wishListData.product_image_url ?? "") {
            productImgView.sd_setImage(with: imageUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        lblProductTitle.text = wishListData.selprod_title
        lblProductPrice.attributedText = cellVM?.productCombinedPrice
        
//        lblProductPrice.text = "\(wishListData.theprice ?? "")"
//        if let discount = wishListData.discount?.emptyIsNIL {
//            lblOffPricePercentage.text = discount
//            lblRecentPrice.attributedText = "\(wishListData.selprod_price ?? "")".toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
//        } else {
//            lblRecentPrice.text = ""
//            lblOffPricePercentage.text = ""
//        }
    }
}
