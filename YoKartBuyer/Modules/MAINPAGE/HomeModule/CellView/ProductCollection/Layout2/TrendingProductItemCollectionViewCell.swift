//
//  TrendingProductItemCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos
class TrendingProductItemCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var containerView: UIView!
    //  @IBOutlet private weak var containerView: MSBView!
    @IBOutlet private weak var productImge: UIImageView!
    @IBOutlet private weak var productNameLbl: UILabel!
    @IBOutlet private weak var sellproductPriceLbl: UILabel!
  //  @IBOutlet weak var wishListBtn: UIButton!
    @IBOutlet weak var notAvliableView: UIView!
    @IBOutlet weak var notAvliablelbl: UILabel!
   // @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var lblProductCategoryName: UILabel!
   // @IBOutlet weak var ratingView: CosmosView!
    
    @IBOutlet  weak var soldOutContainerView: UIView!
    @IBOutlet  weak var btnSoldOut: MSBButton!
    @IBOutlet weak var cartBtnView: MSBView!
    @IBOutlet weak var cartBtn: MSBButton!
    
   
    @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!
    
    var productCellVm: HomeProductCellViewModel?
    var cartItemCount = "0"
    var isSaveitem: ((Int) -> ())? = nil
    private lazy var viewModel : PostVM = {
        return PostVM()
    }()
    
    private lazy var wishListManagr: AddWishListManager = {
        return AddWishListManager()
    }()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        notAvliablelbl.attributedText =  "app_not_avaialble".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 11.0)!)
    
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
        self.containerView.layoutIfNeeded() // Ensure proper layout before setting shadow
        self.setupShadow()
    }
}
override func layoutSubviews() {
    super.layoutSubviews()
    
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
        self.containerView.layoutIfNeeded()
        self.setupShadow()
    }
}
    private func setupShadow() {
        containerView.layer.borderColor = UIColor.borderColorGray.cgColor
        containerView.layer.borderWidth = 1
        containerView.layer.cornerRadius = 8
        containerView.layer.shadowColor = UIColor.gray.cgColor
        containerView.layer.shadowOpacity = 0.4
        containerView.layer.shadowOffset = CGSize(width: 0, height: 1)
        containerView.layer.shadowRadius = 2
        containerView.layer.masksToBounds = false
        
        let cornerRadius: CGFloat = containerView.layer.cornerRadius
        
        let shadowPath = UIBezierPath(roundedRect: containerView.bounds, cornerRadius: cornerRadius)
        containerView.layer.shadowPath = shadowPath.cgPath
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        ribbonContainerView.setupView()
    }
    
    func setupView(model: HomeProductCellViewModel?,_cartItemCount: String) {
        cartItemCount = _cartItemCount
        if model?.isRibbonsAvailable == true, let ribbonsData = model?.ribbons {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
        
        lblProductCategoryName.attributedText = model?.categoryName
        productCellVm = model
        contentView.layer.cornerRadius = 8
        if let url = URL(string: model?.productImage ?? "") {
            productImge.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        productNameLbl.attributedText = model?.sellproductTitle
        sellproductPriceLbl.attributedText = model?.productCombinedPrice
        productImge.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        productImge.layer.cornerRadius = 10
        
//        if UserDeafultData.isWishlistEnable == "1" {
//            wishListBtn.setImage(model?.isWishList == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
//        } else {
//           wishListBtn.setImage(model?.favouriteId == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
//        }
                
        btnSoldOut.backgroundColor = .redThemeColor
        btnSoldOut.setTitle("app_sold_out".localized, for: .normal)
        btnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)

        if UserDeafultData.isGeoLocationEnable == "1" {
            if model?.isProductAvliable ?? true {
                notAvliableView.isHidden = true
                soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? false : true
            } else {
                notAvliableView.isHidden = false
                notAvliableView.backgroundColor = UIColor.black.withAlphaComponent(0.8)
                notAvliablelbl.textColor = .white
                soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? true : true
            }
        }else {
            notAvliableView.isHidden = true
            soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? false : true
        }
        
        //lblDescription.attributedText = model?.description
       // ratingView.rating = model?.ratings ?? 0.0
        btnSoldOut.isHidden = soldOutContainerView.isHidden
        cartBtn.isHidden = !soldOutContainerView.isHidden
        cartBtnView.isHidden = !soldOutContainerView.isHidden
    }
    
    @IBAction func wishListBtnPress(_ sender: UIButton) {
        
        if UserDeafultData.loginToken == nil {
            Utils.topViewController()?.presentLoginPage()
            //currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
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
    
    @IBAction func cartBtnAct(_ sender: UIButton) {
        if self.productCellVm?.productModel?.optionRows?.count ?? 0 > 0 {
            let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "OptionsViewController") as! OptionsViewController
            vc.otionsdata = self.productCellVm?.productModel?.optionRows ?? []
            vc.isComingSoon = self.productCellVm?.productModel?.isComingsoon ?? "0"
            vc.itemPrice = self.productCellVm?.productModel?.selprod_price ?? "0"
            vc.currency = self.productCellVm?.currency ?? "0"
            vc.delegate = self
            vc.modalPresentationStyle = .overCurrentContext
            Utils.topViewController()?.tabBarController?.present(vc, animated: true)
        }
        else {
            guard let productId = productCellVm?.productModel?.selprod_id else { return }
            guard let buyMinQuanity = productCellVm?.productModel?.selprod_min_order_qty?.toInt else { return }
            addCartApi(type: "0",productId: productId,minQuantity: buyMinQuanity)
        }
    }
}

//MARK: Add to cart api
extension TrendingProductItemCollectionViewCell {
    //ADD to CART API
    
    func addCartApi(type : String,productId: String, minQuantity: Int){
        if let isSingleCart = UserDefaults.isSingleVender{
            if !isSingleCart {
                self.addToCart(type: type,productId: productId,minQuantity: minQuantity)
                return
            }
        }
        guard let cartSellerId = self.productCellVm?.productModel?.product_seller_id else{
            return
        }
        if cartSellerId == "0" || cartSellerId == self.productCellVm?.productModel?.selprod_user_id || (cartItemCount.toInt ?? 0) == 0 {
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

extension TrendingProductItemCollectionViewCell: AddItemtoWishListDelegate {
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
                //self.wishListBtn.setImage(self.productCellVm?.isWishList == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
            }
        }
    }
    
    func addRemovefavouriteItem(selproductId: String, rowAction: Int) {
         Utils.showLoading()
        self.wishListManagr.FavouriteToggleItem(rowAction: rowAction, selproductId: selproductId) { (sucess) in
             Utils.hideLoading()
            if sucess {
                let image = rowAction == 1 ? UIImage(named: "add_fav") : UIImage(named: "remove_fav")
              //  self.wishListBtn.setImage(image, for: .normal)
                let favId = rowAction == 1 ? "1" : "0"
                self.productCellVm?.favouriteId = favId
            }
        }
    }
}


extension TrendingProductItemCollectionViewCell: AddNewWishListViewControllerDelegate {
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        guard let selproductId = productCellVm?.productModel?.selprod_id else { return }
        Utils.showLoading()
        self.wishListManagr.createNewWishList(selproductId: selproductId, title: wishListName) { (wishListId, sucess) in
            Utils.hideLoading()
            if sucess {
                self.productCellVm?.wishListId = wishListId
              //  self.wishListBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        }
    }
}


extension TrendingProductItemCollectionViewCell: PassSelectedOption {
    func passSelectedOption(selectedId: Values?) {
        guard let productId = selectedId?.selprod_id else { return }
        guard let buyMinQuanity = productCellVm?.productModel?.selprod_min_order_qty?.toInt else { return }
        addCartApi(type: "0",productId: productId,minQuantity: buyMinQuanity)
    }
}
