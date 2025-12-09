import UIKit

class ProductCollectionViewCell: UICollectionViewCell {
    
    //MARK:- IBOutlets
    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var sellingPriceLbl: UILabel!
    @IBOutlet weak var productFavBtn: UIButton!
    @IBOutlet weak var productTitleLbl: UILabel!
    
    @IBOutlet weak var notAvliableView: UIView!
    @IBOutlet weak var notAvliablelbl: UILabel!
    
    @IBOutlet  weak var soldOutContainerView: UIView!
    @IBOutlet  weak var btnSoldOut: MSBButton!
    @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var cartBtnView: MSBView!
    @IBOutlet weak var cartBtn: MSBButton!

    
    private lazy var wishListManagr: AddWishListManager = {
           return AddWishListManager()
       }()
    private lazy var viewModel : PostVM = {
        return PostVM()
    }()
    var cartItemCount = "0"
    var productCellVm: ProductCellViewModel?
    var refreshCartCount: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        _setupFont()
        notAvliablelbl.text = "app_not_avaialble".localized
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        ribbonContainerView.setupView()
    }
    
    private func _setupFont() {
        notAvliablelbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
        productTitleLbl.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        productTitleLbl.textColor =  .textBlackColor
        lblName.font = UIFont.appFont(.NunitoSansMedium, size: 10.0)
        lblName.textColor = .textLightColor
        sellingPriceLbl.textColor = .textBlackColor
        sellingPriceLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 12.0)
    }
    
    @IBAction func wishListBtnPress(_ sender: Any) {
        
        if UserDeafultData.loginToken == nil {
            Utils.topViewController()?.presentLoginPage()
           // currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        
        if UserDeafultData.isWishlistEnable == "1" {
            if productCellVm?.isWishList != "0" {
                guard let productId = productCellVm?.product?.selprod_id else { return }
                let wishListModel = WishItemModel(wishListId: "", productId: productId, rowAction: 0)
                addRemoveWishListItem(item: wishListModel)
            } else {
                Utils.topViewController()?.addProductToWishList(selproductId: productCellVm?.product?.selprod_id ?? "", delegate: self)
            }
            
        } else {
            guard let productId = productCellVm?.product?.selprod_id else { return }
            let rowAction = self.productCellVm?.favouriteId != "0" ? 0 : 1
            self.addRemovefavouriteItem(selproductId: productId, rowAction: rowAction)
        }
    }
    
    
    func setupView(cellVM: ProductCellViewModel?, currency: String,_cartItemCount: String) {
        self.cartItemCount = _cartItemCount
        productCellVm = cellVM
        contentView.layer.cornerRadius = 8
        
        if cellVM?.isRibbonAvailable == true, let ribbonsData = cellVM?.ribbons {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
        
        if let url = URL(string: cellVM?.productImage ?? "") {
            productImageView.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        productTitleLbl.text = cellVM?.sellproductTitle
        lblName.text = cellVM?.prodcat_name
        sellingPriceLbl.attributedText = cellVM?.productCombinedPrice

//        if cellVM?.isDiscountAvailable == true {
//            discountLbl.isHidden = false
//            originalPriceLbl.isHidden = false
//            originalPriceLbl.attributedText = cellVM?.originalPriceAmt.setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
//            originalPriceLbl.textColor = .lightGray
//            discountLbl.text = cellVM?.discount
//        } else {
//            discountLbl.isHidden = true
//            originalPriceLbl.isHidden = true
//        }
        
//        if UserDeafultData.isWishlistEnable == "1" {
//            productFavBtn.setImage(cellVM?.isWishList == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
//        } else {
//            productFavBtn.setImage(cellVM?.favouriteId == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
//        }
            
        btnSoldOut.backgroundColor = .redThemeColor
        btnSoldOut.setTitle("app_sold_out".localized, for: .normal)
        btnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        
        if cellVM?.isProductAvliable ?? true {
            notAvliableView.isHidden = true
            soldOutContainerView.isHidden = (cellVM?.isSoldOut ?? false) ? false : true

        } else {
            notAvliableView.isHidden = false
            notAvliableView.backgroundColor = UIColor.black.withAlphaComponent(0.8)
            notAvliablelbl.textColor = .white
            soldOutContainerView.isHidden = (cellVM?.isSoldOut ?? false) ? true : true
        }
        soldOutContainerView.isHidden = true
        btnSoldOut.isHidden = true
        notAvliableView.isHidden = true
        cartBtn.isHidden = false
        cartBtnView.isHidden = false
//        btnSoldOut.isHidden = soldOutContainerView.isHidden
//        cartBtn.isHidden = !soldOutContainerView.isHidden
//        cartBtnView.isHidden = !soldOutContainerView.isHidden
    }
    
    
    func setupUI(withCellViewModels cellVMs: MapProductsVM?,_cartItemCount: String) {
        cartItemCount = _cartItemCount
        lblName.attributedText = cellVMs?.prodtCat
        productTitleLbl.attributedText = cellVMs?.selprodTitle
        sellingPriceLbl.attributedText = cellVMs?.combineProductPrice
        productImageView.sd_setImage(with: cellVMs?.productImg, placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
        
    }
    
    @IBAction func cartBtnAct(_ sender: UIButton) {
//        addCartApi(type: "0")
        if self.productCellVm?.product?.optionRows?.count ?? 0 > 0 {
            let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "OptionsViewController") as! OptionsViewController
            vc.otionsdata = self.productCellVm?.product?.optionRows ?? []
            vc.itemPrice = self.productCellVm?.product?.selprod_price ?? "0"
            vc.isComingSoon = self.productCellVm?.product?.isComingsoon ?? "0"
            vc.currency = self.productCellVm?.currency ?? "0"
            vc.delegate = self
            vc.modalPresentationStyle = .overCurrentContext
            Utils.topViewController()?.tabBarController?.present(vc, animated: true)
        }
        else {
            guard let productId = productCellVm?.product?.selprod_id else { return }
            guard let buyMinQuanity = productCellVm?.product?.selprod_min_order_qty?.toInt else { return }
            addCartApi(type: "0",productId: productId,minQuantity: buyMinQuanity)
        }

    }

}

//MARK: Add to cart api
extension ProductCollectionViewCell {
    //ADD to CART API
    
    func addCartApi(type : String,productId: String, minQuantity: Int){
        if let isSingleCart = UserDefaults.isSingleVender{
            if !isSingleCart {
                self.addToCart(type: type,productId: productId,minQuantity: minQuantity)
                return
            }
        }
        guard let cartSellerId = self.productCellVm?.product?.product_seller_id else{
            return
        }
        if cartSellerId == "0" || cartSellerId == self.productCellVm?.product?.selprod_user_id || (cartItemCount.toInt ?? 0) == 0 {
            self.addToCart(type: type,productId: productId,minQuantity: minQuantity)
        }else{
            BaseVC().showAlertWithOkCancelCompliton(message: "app_cart_existing".localized) {
                self.addToCart(type: type,productId: productId,minQuantity: minQuantity)
            }
        }
    }
    
    func addToCart(type : String,productId: String, minQuantity: Int){
        let addonsStr = [:].prettyPrintedJSON ?? ""
        Utils.showLoading(forTargetVC: Utils.topViewController())
        viewModel.addtoCart(selprod_id: productId.toInt ?? 0, quantity: minQuantity,addons: addonsStr){ (success, message, error) in
            Utils.hideLoading(forTargetVC: Utils.topViewController())
            if error == nil{
                if success {
                    if type == "0"{
                        currentViewController?.showToast(withMessage: message ?? "")
                        self.refreshCartCount?()
                    } else {
                        let storyboard = AppStoryboard.Main.instance
                                let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
                                mainCategoryVC.hidesBottomBarWhenPushed = true
                        Utils.topViewController()?.navigationController?.pushViewController(mainCategoryVC, animated: true)
                    }
                } else {
                    BaseVC().showAlert(message: message)
                }
            } else {
                if error?.code == -1009 {
                }
            }
        }
    }
}


//MARK:- Delegate Method

extension ProductCollectionViewCell: AddItemtoWishListDelegate {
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
                self.productFavBtn.setImage(self.productCellVm?.isWishList == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
            }
        }
    }
    
    func addRemovefavouriteItem(selproductId: String, rowAction: Int) {
        Utils.showLoading()
        self.wishListManagr.FavouriteToggleItem(rowAction: rowAction, selproductId: selproductId) { (sucess) in
            Utils.hideLoading()
            if sucess {
                let image = rowAction == 1 ? UIImage(named: "add_fav") : UIImage(named: "remove_fav")
                self.productFavBtn.setImage(image, for: .normal)
                let favId = rowAction == 1 ? "1" : "0"
                self.productCellVm?.favouriteId = favId
            }
        }
    }
}


extension ProductCollectionViewCell: AddNewWishListViewControllerDelegate {
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        guard let selproductId = productCellVm?.product?.selprod_id else { return }
          Utils.showLoading()
        self.wishListManagr.createNewWishList(selproductId: selproductId, title: wishListName) { (wishListId, sucess) in
            Utils.hideLoading()
            if sucess {
                self.productCellVm?.wishListId = wishListId
                self.productFavBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        }
    }
}


extension ProductCollectionViewCell: PassSelectedOption {
    func passSelectedOption(selectedId: Values?) {
        guard let productId = selectedId?.selprod_id else { return }
        guard let buyMinQuanity = productCellVm?.product?.selprod_min_order_qty?.toInt else { return }
        addCartApi(type: "0",productId: productId,minQuantity: buyMinQuanity)
    }
}
