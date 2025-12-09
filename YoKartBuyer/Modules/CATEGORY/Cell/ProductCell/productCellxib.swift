//
//  productCellxib.swift
//  YoKartBuyer
//
//  Created by Mac on 6/13/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class productCellxib: UICollectionViewCell {
    @IBOutlet weak var productImage: UIImageView!
  //  @IBOutlet weak var wishlistBtn: UIButton!
    @IBOutlet weak var productName: UILabel!
 //   @IBOutlet weak var productDescLbl: UILabel!
    @IBOutlet weak var currentPriceLbl: UILabel!

  //  @IBOutlet weak var ratingImg: UIImageView!
  //  @IBOutlet weak var ratingLbl: UILabel!
  //  @IBOutlet weak var totalRatingLbl: UILabel!
    
    @IBOutlet weak var notAvliableView: UIView!
    @IBOutlet weak var notAvliablelbl: UILabel!
    
    @IBOutlet private weak var soldOutContainerView: UIView!
    @IBOutlet private weak var btnSoldOut: MSBButton!
    @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!
    
    @IBOutlet weak var lblCategory: UILabel!
    var productCellVm: WishListProductsModel?
    
    private lazy var wishListManagr: AddWishListManager = {
        return AddWishListManager()
    }()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupLabelssize()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        ribbonContainerView.setupView()
    }
    
    func setupLabelssize(){
        currentPriceLbl.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 13.0)
        productName.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 15.0)
        lblCategory.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 15.0)
       // ratingLbl.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        notAvliablelbl.attributedText = "app_not_avaialble".localized.toAttributedString().setFont(font: UIFont(name: DefaultFont.NunitoSansRegular.rawValue, size: 13.0)!, range: nil)
    }

    func setupShopProductCell(caregoriesViewDetail: WishListProductsModel, currencySymbol: String) {
        productCellVm = caregoriesViewDetail
        productName.text = caregoriesViewDetail.selprod_title
        lblCategory.text = caregoriesViewDetail.brand_name
        
        if let ribbonsData = caregoriesViewDetail.ribbons, ribbonsData.count > 0 {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
//
//        if UserDeafultData.isWishlistEnable == "1" {
//            let image = caregoriesViewDetail.is_in_any_wishlist == "0" ? UIImage(named: "remove_fav") : UIImage(named: "add_fav")
//            wishlistBtn.setImage(image, for: .normal)
//        } else {
//            let image = caregoriesViewDetail.ufp_id == "0" ? UIImage(named: "remove_fav") : UIImage(named: "add_fav")
//            wishlistBtn.setImage(image, for: .normal)
//        }
        
        if let url = URL(string: caregoriesViewDetail.product_image_url ?? "") {
            productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
     //   ratingLbl.text = caregoriesViewDetail.prod_rating
        
        let space = " ".toAttributedString()
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: caregoriesViewDetail.theprice ?? "")
          let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 13.0)!).addForgroundColor(.black)
                productCombinedPrice.append(space)
        if let discount = caregoriesViewDetail.discount?.emptyIsNIL {
            let finalPrice =  Utils.topViewController()?.getFormattedPrice(cost: "\(caregoriesViewDetail.selprod_price ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice.append(discount)
        }
        currentPriceLbl.attributedText = productCombinedPrice

        
//        currentPriceLbl.text = "\(caregoriesViewDetail.theprice ?? "")"
//        //MARK:- Calculations Regarding Find Discount
//        if let discount = caregoriesViewDetail.discount?.emptyIsNIL {
//            discountLbl.text =  discount
//            let price = (caregoriesViewDetail.selprod_price ?? "")
//            orginalPriceLbl.attributedText = price.toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
//            orginalPriceLbl.textColor = .lightGray
//        } else {
//            discountLbl.text = ""
//            orginalPriceLbl.text = ""
//        }
        
        var stockItemsCount = 1
        var selelr_Qty = 0
        var isSoldOut = false
       
        if let stockItemsCoun = caregoriesViewDetail.selprod_stock?.emptyIsNIL {
            stockItemsCount = stockItemsCoun.toInt ?? 0
        }
        
        if let seller_prod_qty = caregoriesViewDetail.selprod_min_order_qty?.emptyIsNIL {
            selelr_Qty = seller_prod_qty.toInt ?? 0
        }
        
        
        var isOutOfMinOrderQty = 0
        if let isOutOfMinOrderQtyStr = caregoriesViewDetail.isOutOfMinOrderQty?.emptyIsNIL {
            isOutOfMinOrderQty = isOutOfMinOrderQtyStr.toInt ?? 0
        }
        if stockItemsCount == 0 || isOutOfMinOrderQty != 0{
            isSoldOut = true
        }  else {
            isSoldOut = false
        }
        
        btnSoldOut.backgroundColor = .redThemeColor
        btnSoldOut.setTitle("app_sold_out".localized, for: .normal)
        btnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        
        if UserDeafultData.isGeoLocationEnable == "1" {
            if caregoriesViewDetail.availableInLocation == "0" {
                notAvliableView.isHidden = false
                notAvliableView.backgroundColor = UIColor.black
                notAvliablelbl.textColor = .white
                soldOutContainerView.isHidden = isSoldOut ? true : true
            } else {
                soldOutContainerView.isHidden = isSoldOut ? false : true
                notAvliableView.isHidden = true
            }
        } else {
            notAvliableView.isHidden = true
            soldOutContainerView.isHidden = isSoldOut ? false : true
        }
        btnSoldOut.isHidden = soldOutContainerView.isHidden
    }
    
    @IBAction func wishListBtnPress(_ sender: UIButton) {
        if UserDeafultData.loginToken == nil {
            Utils.topViewController()?.presentLoginPage()
           // currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        
        if UserDeafultData.isWishlistEnable == "1" {
            if productCellVm?.is_in_any_wishlist != "0" {
                guard let productId = productCellVm?.selprod_id else { return }
                let wishListModel = WishItemModel(wishListId: "", productId: productId, rowAction: 0)
                addRemoveWishListItem(item: wishListModel)
            } else {
                Utils.topViewController()?.addProductToWishList(selproductId: productCellVm?.selprod_id ?? "", delegate: self)
            }
            
        } else {
            guard let productId = productCellVm?.selprod_id else { return }
            let rowAction = self.productCellVm?.ufp_id != "0" ? 0 : 1
            self.addRemovefavouriteItem(selproductId: productId, rowAction: rowAction)
        }
    }
}


extension productCellxib: AddItemtoWishListDelegate {
    func addItemtoWishList(addProductInNewWishList selproductId: String) {
        Utils.topViewController()?.openAddNewWishListPage(delegate: self)
    }
    
    func addItemtoWishList(additemSucessfully item: MainWishListCellViewModel, selproductId: String?) {
        let wishListId = item.wishListId
        let rowAction = productCellVm?.is_in_any_wishlist != "0" ? 0 : 1
        let wishListModel = WishItemModel(wishListId: wishListId, productId: selproductId ?? "", rowAction: rowAction)
        addRemoveWishListItem(item: wishListModel)
       
    }
    
    func addRemoveWishListItem(item: WishItemModel) {
        Utils.showLoading()
        self.wishListManagr.wishListToggleItem(item: item) { (sucess) in
            Utils.hideLoading()
            if sucess {
                let changeValue = self.productCellVm?.is_in_any_wishlist == "0" ? "1" : "0"
                let wishListId = item.rowAction == 0 ? nil : item.wishListId
                self.productCellVm?.uwlp_uwlist_id = wishListId
                self.productCellVm?.is_in_any_wishlist = changeValue
              //  self.wishlistBtn.setImage(self.productCellVm?.is_in_any_wishlist == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
            }
        }
    }
    
    func addRemovefavouriteItem(selproductId: String, rowAction: Int) {
        Utils.showLoading()
        self.wishListManagr.FavouriteToggleItem(rowAction: rowAction, selproductId: selproductId) { (sucess) in
            Utils.hideLoading()
            if sucess {
                let image = rowAction == 1 ? UIImage(named: "add_fav") : UIImage(named: "remove_fav")
              //  self.wishlistBtn.setImage(image, for: .normal)
                let favId = rowAction == 1 ? "1" : "0"
                self.productCellVm?.ufp_id = favId
            }
        }
    }
}


extension productCellxib: AddNewWishListViewControllerDelegate {
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        guard let selproductId = productCellVm?.selprod_id else { return }
          Utils.showLoading()
        self.wishListManagr.createNewWishList(selproductId: selproductId, title: wishListName) { (wishListId, sucess) in
            Utils.hideLoading()
            if sucess {
                self.productCellVm?.uwlp_uwlist_id = wishListId
              //  self.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        }
    }
}




