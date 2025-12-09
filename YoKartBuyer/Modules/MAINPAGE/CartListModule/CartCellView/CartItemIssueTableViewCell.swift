//
//  CartItemIssueTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/12/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit



class CartItemIssueTableViewCell: UITableViewCell {

    @IBOutlet weak var productImage: MSBImageView!
    @IBOutlet weak var productNamelbl: UILabel!
    @IBOutlet weak var optionsLbl: UILabel!
    @IBOutlet weak var sellProductPriceLbl: UILabel!
    @IBOutlet weak var deleteBtn: UIButton!
    @IBOutlet weak var movetoWishListBtn: UIButton!
    @IBOutlet weak var saveForLaterBtn: UIButton!
    @IBOutlet weak var shopNameLbl: UILabel!
    @IBOutlet weak var imgContainerView: UIView!

    var cancel:((CartProductCellVM?) -> ())? = nil
    
    var moveCartItemToWishList:((CartProductCellVM?) -> ())? = nil
    
    var saveForLaterCartItem:((CartProductCellVM?) ->())? = nil
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _setupVIew()
    }
    
    //MARK:- Varibale
    
    var cartItemModel:CartProductCellVM?

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
     //   gradientLayer.frame = saveForLaterBtn.bounds
    }
    
    private func _setupVIew() {
        
        var title = "app_wishlist".localized
        if UserDeafultData.isWishlistEnable != "1" {
            title = "app_favorite".localized
        }
        imgContainerView.layer.cornerRadius = 10.0
        imgContainerView.layer.borderWidth = 1
        imgContainerView.clipsToBounds = true
        imgContainerView.layer.borderColor = UIColor.lightGray.withAlphaComponent(0.5).cgColor
        
        saveForLaterBtn.setAttributedTitle("app_save_for_later".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.black), for: .normal)
        
//        if UserDeafultData.isWishlistEnable == "1" {
//            saveForLaterBtn.setAttributedTitle("app_move_to_wishlist".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.black), for: .normal)
//        } else {
//            saveForLaterBtn.setAttributedTitle("app_move_to_fav".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.black), for: .normal)
//        }
        saveForLaterBtn.layer.cornerRadius = 5
        saveForLaterBtn.layer.borderColor = UIColor.black.cgColor
        saveForLaterBtn.layer.borderWidth = 1
        
        deleteBtn.layer.cornerRadius = 5
        deleteBtn.layer.borderColor = UIColor.black.cgColor
        deleteBtn.layer.borderWidth = 1
        
        movetoWishListBtn.layer.cornerRadius = 5
        movetoWishListBtn.layer.borderColor = UIColor.black.cgColor
        movetoWishListBtn.layer.borderWidth = 1
        
//        deleteBtn.tintColor = .redThemeColor
//        deleteBtn.layer.cornerRadius = 4
//        deleteBtn.layer.masksToBounds = true
//        movetoWishListBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
//        saveForLaterBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
//        saveForLaterBtn.layer.cornerRadius = 4
//        saveForLaterBtn.layer.masksToBounds = true
//        movetoWishListBtn.layer.cornerRadius = 4
//        movetoWishListBtn.layer.masksToBounds = true
//        saveForLaterBtn.applyGradient(colours: [buttonTopGradientColor, appGrayColor])
    }
    
    func setupView(model: CartProductCellVM) {
        cartItemModel = model
        self.productImage.sd_setImage(with: model.productImageUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
        self.productNamelbl.attributedText = model.productName
        self.optionsLbl.attributedText = model.options?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        self.sellProductPriceLbl.attributedText = model.productCombinedPrice
        self.shopNameLbl.attributedText = model.shopName
//        if (model.isInAnyWishlist == nil || model.isInAnyWishlist == "0") {
//            movetoWishListBtn.alpha = 1.0
//            movetoWishListBtn.applyGradient(colours: [buttonTopGradientColor, appGrayColor])
//
//        } else {
//            movetoWishListBtn.alpha = 0.7
//            movetoWishListBtn.tintColor = .gray
//        }
        //cancel?(vm)
    }
    
    @IBAction func saveforLaterBtnPress(_ sender: Any) {
        saveForLaterCartItem?(cartItemModel)
    }
    
    @IBAction func movetoWishListBtnPress(_ sender: Any) {
        if (cartItemModel?.isInAnyWishlist != nil && cartItemModel?.isInAnyWishlist != "0") {
            Utils.topViewController()?.showToast(withMessage: "app_already_added_to_your_wishlist".localized)
        }else {
            moveCartItemToWishList?(cartItemModel)
        }
    }
    
    @IBAction func deleteBtnPress(_ sender: Any) {
        
        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_remove_cart_item_label".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
            self.cancel?(self.cartItemModel)
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        Utils.topViewController()?.present(alert, animated: true)
        
    }
    
}
