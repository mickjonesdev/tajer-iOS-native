//
//  ProductItemCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductItemCell: UICollectionViewCell {
   
    //MARK:- IBOutlets 
   // @IBOutlet weak var viewbackground: MSBView!
    @IBOutlet weak var outerBackgroundView: UIView!
    @IBOutlet weak var viewbackground: UIView!
  //  @IBOutlet weak var contentViewviewbackground: UIView!
    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var productCategoty: UILabel!
    @IBOutlet weak var sellingPriceLbl: UILabel!
    @IBOutlet weak var productFavBtn: UIButton!
    @IBOutlet weak var productTitleLbl: UILabel!
    
    @IBOutlet weak var notAvliableView: UIView!
    @IBOutlet weak var notAvliablelbl: UILabel!
    
    @IBOutlet private weak var soldOutContainerView: UIView!
    @IBOutlet private weak var btnSoldOut: MSBButton!
    @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!
    @IBOutlet weak var cartBtnView: MSBView!
    @IBOutlet weak var cartBtn: MSBButton!

    var productDataModel: WishListProductsModel?
    
    private lazy var wishListManagr: AddWishListManager = {
        return AddWishListManager()
    }()
    
    //MARK:- Variables
    var tapFavBtnIndex = 0
     var isWishList = Bool()
    var currency = "$"
    var cartItemCount = "0"

    override func awakeFromNib() {
        super.awakeFromNib()
        outerBackgroundView.layer.borderColor = UIColor.borderColorGray.cgColor
        outerBackgroundView.layer.borderWidth = 1
        outerBackgroundView.layer.cornerRadius = 8
        outerBackgroundView.layer.shadowColor = UIColor.gray.cgColor
        outerBackgroundView.layer.shadowOpacity = 0.4
        outerBackgroundView.layer.shadowOffset = CGSize(width: 0, height: 1)
        outerBackgroundView.layer.shadowRadius = 2
        
    
        outerBackgroundView.layer.masksToBounds = false
        
        productCategoty.font = UIFont.appFont(.NunitoSansSemiBold, size: 12.0)
        sellingPriceLbl.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
        productTitleLbl.font = UIFont.appFont(.NunitoSansMedium, size: 10.0)
        notAvliablelbl.attributedText = "app_not_avaialble".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!)
      //  self.contentView.layer.cornerRadius = 5
       // self.contentView.layer.borderWidth = 1
        let color = hexStringToUIColor(hex: "#D8D8D8")
       // self.contentView.layer.borderColor = color.cgColor
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        ribbonContainerView.isHidden = true
    }
    
    func setProductItemView(productData productDataModel : WishListProductsModel?, currency : String,cartItemCount: String = "0") {
        self.cartItemCount = cartItemCount
        self.currency = currency
        self.productDataModel = productDataModel
        productFavBtn.tintColor = .systemGray
        
        if let ribbonsData = productDataModel?.ribbons, ribbonsData.count > 0 {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
        
        if let imageUrl = URL(string: productDataModel?.product_image_url ?? "") {
            productImageView.sd_setImage(with: imageUrl, placeholderImage: UIImage.init(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
        }
        productTitleLbl.text = productDataModel?.prodcat_name ?? ""
        productCategoty.text = productDataModel?.selprod_title ?? ""
       
       if UserDeafultData.isWishlistEnable == "1" {
           let image = productDataModel?.is_in_any_wishlist == "0" ? UIImage(named: "remove_fav") : UIImage(named: "add_fav")
            productFavBtn.setImage(image, for: .normal)
        } else {
            let image = productDataModel?.ufp_id == "0" ? UIImage(named: "remove_fav") : UIImage(named: "add_fav")
            productFavBtn.setImage(image, for: .normal)
        }
        let space = " ".toAttributedString()
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: productDataModel?.theprice ?? "")
        let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice.append(space)
        if let discount = productDataModel?.discount?.emptyIsNIL {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(productDataModel?.selprod_price  ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 10.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 10.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice.append(discount)
        }
        sellingPriceLbl.attributedText = productCombinedPrice
        
        
        var stockItemsCount = 1
        var selelr_Qty = 0
        var isSoldOut = false
        if let stockItemsCoun = productDataModel?.selprod_stock?.emptyIsNIL {
            stockItemsCount = stockItemsCoun.toInt ?? 0
        }
        
        if let seller_prod_qty = productDataModel?.selprod_min_order_qty?.emptyIsNIL {
            selelr_Qty = seller_prod_qty.toInt ?? 0
        }
        
        var isOutOfMinOrderQty = 0
        
        if let isOutOfMinOrderQtyStr = productDataModel?.isOutOfMinOrderQty?.emptyIsNIL {
            isOutOfMinOrderQty = isOutOfMinOrderQtyStr.toInt ?? 0
        }
        //selelr_Qty > stockItemsCount
        if stockItemsCount == 0 || isOutOfMinOrderQty != 0 {
            isSoldOut = true
        }  else {
            isSoldOut = false
        }
        
        
        btnSoldOut.backgroundColor = .redThemeColor
        btnSoldOut.setTitle("app_sold_out".localized, for: .normal)
        btnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        
        if productDataModel?.availableInLocation == "0" {
            notAvliableView.isHidden = false
            notAvliableView.backgroundColor = UIColor.white.withAlphaComponent(0.8)
            notAvliablelbl.textColor = .redThemeColor
            soldOutContainerView.isHidden = isSoldOut ? true : true

        } else {
            soldOutContainerView.isHidden = isSoldOut ? false : true
            notAvliableView.isHidden = true
        }
        
//        btnSoldOut.isHidden = soldOutContainerView.isHidden
        soldOutContainerView.isHidden = true
        
    }
    
    func userToggleFavoriteStatus(_ status: Bool) {
        refreshProductFavUI(withFavStatus: status)
    }
    
    func refreshProductFavUI(withFavStatus isFav: Bool) {
        productFavBtn.setImage(UIImage(named: isFav ? "add_fav" : "remove_fav"), for: .normal)
    }
    
    @IBAction func cartBtnAct(_ sender: UIButton) {
        if self.productDataModel?.optionRows?.count ?? 0 > 0 {
            let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "OptionsViewController") as! OptionsViewController
            vc.otionsdata = self.productDataModel?.optionRows ?? []
            vc.isComingSoon = self.productDataModel?.isComingsoon ?? "0"
            vc.itemPrice = self.productDataModel?.selprod_price ?? "0"
            vc.currency = self.currency
            vc.delegate = self
            vc.modalPresentationStyle = .overCurrentContext
            Utils.topViewController()?.tabBarController?.present(vc, animated: true)
        }
        else {
            guard let productId = productDataModel?.selprod_id else { return }
            guard let buyMinQuanity = productDataModel?.selprod_min_order_qty?.toInt else { return }
            addCartApi(type: "0",productId: productId,minQuantity: buyMinQuanity)
        }
    }
    
    @IBAction func addRemovefavBtnPress(_ sender: Any) {
        if UserDeafultData.loginToken == nil {
            Utils.topViewController()?.presentLoginPage()
          //  currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        
        
        if UserDeafultData.isWishlistEnable == "1" {
            if productDataModel?.is_in_any_wishlist != "0" {
                guard let productId = productDataModel?.selprod_id else { return }
                let wishListModel = WishItemModel(wishListId: "", productId: productId, rowAction: 0)
                addRemoveWishListItem(item: wishListModel)
            } else {
                Utils.topViewController()?.addProductToWishList(selproductId: productDataModel?.selprod_id ?? "", delegate: self)
            }
            
        } else {
            guard let productId = productDataModel?.selprod_id else { return }
            let rowAction = self.productDataModel?.ufp_id != "0" ? 0 : 1
            self.addRemovefavouriteItem(selproductId: productId, rowAction: rowAction)
        }
 }
    
}


extension ProductItemCell: AddItemtoWishListDelegate {
    func addItemtoWishList(addProductInNewWishList selproductId: String) {
        Utils.topViewController()?.openAddNewWishListPage(delegate: self)
    }
    
    func addItemtoWishList(additemSucessfully item: MainWishListCellViewModel, selproductId: String?) {
        let wishListId = item.wishListId
        let rowAction = productDataModel?.is_in_any_wishlist != "0" ? 0 : 1
        let wishListModel = WishItemModel(wishListId: wishListId, productId: selproductId ?? "", rowAction: rowAction)
        addRemoveWishListItem(item: wishListModel)
       
    }
    
    func addRemoveWishListItem(item: WishItemModel) {
        Utils.showLoading()
        self.wishListManagr.wishListToggleItem(item: item) { (sucess) in
            Utils.hideLoading()
            if sucess {
                let changeValue = self.productDataModel?.is_in_any_wishlist == "0" ? "1" : "0"
                let wishListId = item.rowAction == 0 ? nil : item.wishListId
                self.productDataModel?.uwlp_uwlist_id = wishListId
                self.productDataModel?.is_in_any_wishlist = changeValue
                self.productFavBtn.setImage(self.productDataModel?.is_in_any_wishlist == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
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
                self.productDataModel?.ufp_id = favId
            }
        }
    }
}


extension ProductItemCell: AddNewWishListViewControllerDelegate {
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        guard let selproductId = productDataModel?.selprod_id else { return }
          Utils.showLoading()
        self.wishListManagr.createNewWishList(selproductId: selproductId, title: wishListName) { (wishListId, sucess) in
            Utils.hideLoading()
            if sucess {
                self.productDataModel?.uwlp_uwlist_id = wishListId
                self.productFavBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        }
    }
}




//MARK: Add to cart api
extension ProductItemCell {
    //ADD to CART API
    
    func addCartApi(type : String,productId: String, minQuantity: Int){
        if let isSingleCart = UserDefaults.isSingleVender{
            if !isSingleCart {
                self.addToCart(type: type,productId: productId,minQuantity: minQuantity)
                return
            }
        }
        guard let cartSellerId = self.productDataModel?.product_seller_id else{
            return
        }
        if cartSellerId == "0" || cartSellerId == self.productDataModel?.selprod_user_id || (self.cartItemCount.toInt ?? 0) == 0 {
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
        wishListManagr.addtoCart(selprod_id: productId.toInt ?? 0, quantity: minQuantity,addons: addonsStr){ (success, message, error) in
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

extension ProductItemCell: PassSelectedOption {
    func passSelectedOption(selectedId: Values?) {
        guard let productId = selectedId?.selprod_id else { return }
        guard let buyMinQuanity = productDataModel?.selprod_min_order_qty?.toInt else { return }
        addCartApi(type: "0",productId: productId,minQuantity: buyMinQuanity)
    }
}
