import UIKit
import Cosmos

class FeatureProductItemCollectionViewCell: UICollectionViewCell {
    @IBOutlet private weak var containerView: MSBView!
    @IBOutlet private weak var productImage: MSBImageView!
    @IBOutlet private weak var sellproductTitle: UILabel!
    @IBOutlet private weak var optionLbl: UILabel!
    @IBOutlet private weak var sellproductPriceLbl: UILabel!
    @IBOutlet weak var favBtnPress: UIButton!
    @IBOutlet weak var notAvliableView: UIView!
    @IBOutlet weak var notAvliablelbl: UILabel!
   // @IBOutlet private weak var ratingView: CosmosView!
    @IBOutlet  weak var soldOutContainerView: UIView!
    @IBOutlet  weak var btnSoldOut: MSBButton!
    @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!

    //MARK:- Variables
    
    var productCellVm: HomeProductCellViewModel?
    
    private lazy var wishListManagr: AddWishListManager = {
        return AddWishListManager()
    }()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        notAvliablelbl.attributedText = "app_not_avaialble".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 11.0)!)    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        ribbonContainerView.setupView()
    }
        
    func setupView(model: HomeProductCellViewModel?) {
        productCellVm = model
        if model?.isRibbonsAvailable == true, let ribbonsData = model?.ribbons {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
        self.optionLbl.attributedText = model?.productModel?.prodcat_name?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
//        ratingView.rating = model?.ratings ?? 0.0
        contentView.layer.cornerRadius = 8
        if let url = URL(string: model?.productImage ?? "") {
            productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        sellproductTitle.attributedText = model?.sellproductTitle
        sellproductPriceLbl.attributedText = model?.productCombinedPrice
        
        if UserDeafultData.isWishlistEnable == "1" {
            favBtnPress.setImage(model?.isWishList == "1" ? UIImage(named: "add_fav"): UIImage(named: "remove_fav") , for: .normal)
        } else {
            favBtnPress.setImage(model?.favouriteId == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
        }
        btnSoldOut.backgroundColor = .redThemeColor
        btnSoldOut.setTitle("app_sold_out".localized, for: .normal)
        btnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        
        if UserDeafultData.isGeoLocationEnable == "1" {
            if model?.isProductAvliable ?? true {
                notAvliableView.isHidden = true
                soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? false : true
            } else {
                notAvliableView.isHidden = false
                notAvliableView.backgroundColor = UIColor.black
                notAvliablelbl.textColor = .white
                soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? true : true
            }
        } else {
            notAvliableView.isHidden = true
            soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? false : true
        }
        btnSoldOut.isHidden = soldOutContainerView.isHidden
    }

    @IBAction func wishListBtnPress(_ sender: Any) {
        if UserDeafultData.loginToken == nil {
            Utils.topViewController()?.presentLoginPage()
           // currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        
        if UserDeafultData.isWishlistEnable == "1" {
            if productCellVm?.isWishList != "0" {
                guard let productId = productCellVm?.productModel?.selprod_id else { return }
                let wishListModel = WishItemModel(wishListId: "", productId: productId, rowAction: 0)
                addRemoveWishListItem(item: wishListModel)
            } else {
                Utils.topViewController()?.addProductToWishList(selproductId: productCellVm?.productModel?.selprod_id ?? "", delegate: self)
            }
            
        } else {
            guard let productId = productCellVm?.productModel?.selprod_id else { return }
            let rowAction = self.productCellVm?.favouriteId != "0" ? 0 : 1
            self.addRemovefavouriteItem(selproductId: productId, rowAction: rowAction)
        }
    }
}


extension FeatureProductItemCollectionViewCell: AddItemtoWishListDelegate {
    func addItemtoWishList(addProductInNewWishList selproductId: String) {
        Utils.topViewController()?.openAddNewWishListPage(delegate: self)
    }
    
    func addItemtoWishList(additemSucessfully item: MainWishListCellViewModel, selproductId: String?) {
        let wishListId = item.wishListId
        let rowAction = productCellVm?.isWishList != "0" ? 0 : 1
        let wishListModel = WishItemModel(wishListId: wishListId, productId: selproductId ?? "", rowAction: rowAction)
        addRemoveWishListItem(item: wishListModel)
       
    }
    
    func addRemoveWishListItem(item: WishItemModel) {
        Utils.showLoading()
        self.wishListManagr.wishListToggleItem(item: item) { (sucess) in
            Utils.hideLoading()
            if sucess {
                let changeValue = self.productCellVm?.isWishList == "0" ? "1" : "0"
                let wishListId = item.rowAction == 0 ? nil : item.wishListId
                self.productCellVm?.wishListId = wishListId
                self.productCellVm?.isWishList = changeValue
                self.favBtnPress.setImage(self.productCellVm?.isWishList == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
            }
        }
    }
    
    func addRemovefavouriteItem(selproductId: String, rowAction: Int) {
         Utils.showLoading()
        self.wishListManagr.FavouriteToggleItem(rowAction: rowAction, selproductId: selproductId) { (sucess) in
             Utils.hideLoading()
            if sucess {
                let image = rowAction == 1 ? UIImage(named: "add_fav") : UIImage(named: "remove_fav")
                self.favBtnPress.setImage(image, for: .normal)
                let favId = rowAction == 1 ? "1" : "0"
                self.productCellVm?.favouriteId = favId
            }
        }
    }
}


extension FeatureProductItemCollectionViewCell: AddNewWishListViewControllerDelegate {
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        guard let selproductId = productCellVm?.productModel?.selprod_id else { return }
        Utils.showLoading()
        self.wishListManagr.createNewWishList(selproductId: selproductId, title: wishListName) { (wishListId, sucess) in
            Utils.hideLoading()
            if sucess {
                self.productCellVm?.wishListId = wishListId
                self.favBtnPress.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        }
    }
}


