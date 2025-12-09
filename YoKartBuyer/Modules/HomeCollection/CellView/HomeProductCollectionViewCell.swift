//
//  HomeProductCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/24/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

protocol HomeProductCollectionViewCellDelegate {
    func updateWishlist(productId: String, isAddedInWishlist: String, favId: String?)
}

class HomeProductCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet private weak var containerView: UIView!
    @IBOutlet private weak var productImge: UIImageView!
    @IBOutlet private weak var productNameLbl: UILabel!
    @IBOutlet private weak var sellproductPriceLbl: UILabel!
    //@IBOutlet weak var wishListBtn: UIButton!
    
    @IBOutlet  weak var notAvliableView: UIView!
    @IBOutlet  weak var notAvliablelbl: UILabel!
    
    @IBOutlet  weak var soldOutContainerView: UIView!
    @IBOutlet  weak var btnSoldOut: MSBButton!
    
    @IBOutlet weak var ribbonContainerView: RibbonsContainerView!
    @IBOutlet private weak var lblProductCatName: UILabel!
    
    var productCellVm: CollectionProductCellViewModel?
    var deelgate: HomeProductCollectionViewCellDelegate?
    private lazy var wishListManagr: AddWishListManager = {
          return AddWishListManager()
      }()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        notAvliablelbl.attributedText = "app_not_avaialble".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!)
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
        containerView.layer.shadowOpacity = 0.2
        containerView.layer.shadowOffset = CGSize(width: 0, height: 1)
        containerView.layer.shadowRadius = 2

        let width = containerView.bounds.width
        let height = containerView.bounds.height
        let cornerRadius: CGFloat = containerView.layer.cornerRadius

        // ✅ Proper Shadow Path (Only Left, Right & Bottom)
        let shadowPath = UIBezierPath()
        shadowPath.move(to: CGPoint(x: 0, y: cornerRadius)) // Start from top-left rounded corner
        shadowPath.addLine(to: CGPoint(x: width, y: cornerRadius)) // Top-right rounded corner
        shadowPath.addLine(to: CGPoint(x: width, y: height)) // Bottom-right
        shadowPath.addLine(to: CGPoint(x: 0, y: height)) // Bottom-left
        shadowPath.close()

        containerView.layer.shadowPath = shadowPath.cgPath
    }
    override func prepareForReuse() {
        super.prepareForReuse()
        ribbonContainerView.setupView()
    }
    
    func setupcollectionCell(model: CollectionProductCellViewModel?, currency: String) {
        productCellVm = model
        if model?.isRibbonAvailable == true, let ribbonsData = model?.ribbons {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
        
        lblProductCatName.attributedText = model?.categoryName
        contentView.layer.cornerRadius = 8
        if let url = URL(string: model?.productImage ?? "") {
            productImge.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        productNameLbl.attributedText = model?.sellproductTitle?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
        sellproductPriceLbl.attributedText = model?.productCombinedPrice
                
//        if UserDeafultData.isWishlistEnable == "1" {
//            wishListBtn.setImage(model?.isWishList == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
//        } else {
//            wishListBtn.setImage(model?.favouriteId == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
//        }
        btnSoldOut.isUserInteractionEnabled = false
        btnSoldOut.setTitle("app_sold_out".localized, for: .normal)
        btnSoldOut.backgroundColor = .redThemeColor
        btnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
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
        
        
        
//        let finalPriceDouble = 0.0.calculatePrice(currenyValue: currencyModel?.currency_value ?? "1.0", price: String(avliableProduct?.products?.finalprice ?? 0.0))
//        self.productPrice = "".addCurrencySymbolAndPostion(value: finalPriceDouble)
//
//        let space = " ".toAttributedString()
//        var  sellingPriceAttString = "\(self.productPrice ?? "")".toAttributedString()
//            .setFont(font: UIFont.appFont(.MontserratMedium, size: 15.0)!)
//            .addForgroundColor(.fontTextColor)
//
//        sellingPriceAttString.append(space)
//
//        let orginalPriceAttString = "\(self.productOrginalPrice ?? "")".toAttributedString()
//            .setFont(font: UIFont.appFont(.MontserratRegular, size: 14.0)!)
//            .addForgroundColor(.lightFontTextColor).addStrike()
//        sellingPriceAttString.append(orginalPriceAttString)
//
//        sellingPriceAttString.append(space)
//
//
//        let discountAttstring = "\(avliableProduct?.products?.discount?.toString ?? "")% \("app_off".localized)"
//            .toAttributedString()
//            .setFont(font: UIFont.appFont(.MontserratRegular, size: 14.0)!)
//            .addForgroundColor(.redTextColor)
//        sellingPriceAttString.append(discountAttstring)
//        productCombinePrice = sellingPriceAttString
        
        
        
        btnSoldOut.isHidden = soldOutContainerView.isHidden
    }

    @IBAction func wishListBtnPress(_ sender: Any) {
        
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
            let rowAction = self.productCellVm?.favouriteId == "0" ? 1 : 0
            self.addRemovefavouriteItem(selproductId: productId, rowAction: rowAction)
        }
    }
}


//MARK:- Delegate Method

extension HomeProductCollectionViewCell: AddItemtoWishListDelegate {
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
//                self.wishListBtn.setImage(self.productCellVm?.isWishList == "0" ? UIImage(named: "remove_fav"): UIImage(named: "add_fav") , for: .normal)
                self.deelgate?.updateWishlist(productId: item.productId, isAddedInWishlist: wishListId ?? "0", favId: nil)
            }
        }
    }
    
    func addRemovefavouriteItem(selproductId: String, rowAction: Int) {
        Utils.showLoading()
        self.wishListManagr.FavouriteToggleItem(rowAction: rowAction, selproductId: selproductId) { (sucess) in
            Utils.hideLoading()
            if sucess {
                let image = rowAction == 1 ? UIImage(named: "add_fav") : UIImage(named: "remove_fav")
               // self.wishListBtn.setImage(image, for: .normal)
                let favId = rowAction == 1 ? "1" : "0"
                self.productCellVm?.favouriteId = favId
                self.deelgate?.updateWishlist(productId: selproductId, isAddedInWishlist: "0", favId: favId)
            }
        }
    }
}


extension HomeProductCollectionViewCell: AddNewWishListViewControllerDelegate {
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        guard let selproductId = productCellVm?.productModel?.selprod_id else { return }
        Utils.showLoading()
        self.wishListManagr.createNewWishList(selproductId: selproductId, title: wishListName) { (wishListId, sucess) in
            Utils.hideLoading()
            if sucess {
                self.productCellVm?.wishListId = wishListId
               // self.wishListBtn.setImage(UIImage(named: "add_fav"), for: .normal)
                self.deelgate?.updateWishlist(productId: selproductId, isAddedInWishlist: wishListId ?? "0", favId: nil)
            }
        }
    }
}

