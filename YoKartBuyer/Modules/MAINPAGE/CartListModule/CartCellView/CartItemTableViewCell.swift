//
//  CartItemTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class CartItemTableViewCell: UITableViewCell {
    @IBOutlet weak var checkBtn: UIButton!
    
    @IBOutlet weak var checkMarkImgLeading: NSLayoutConstraint!
    @IBOutlet weak var checkMarkWidth: NSLayoutConstraint!
    @IBOutlet weak var checkImg: UIImageView!
    @IBOutlet weak var viewBackground: UIView!
    @IBOutlet weak var productImage: MSBImageView!
    @IBOutlet weak var productNamelbl: UILabel!
    @IBOutlet weak var optionsLbl: UILabel!
    @IBOutlet weak var sellProductPriceLbl: UILabel!
    @IBOutlet weak var deleteBtn: UIButton!
    @IBOutlet weak var movetoWishListBtn: UIButton!
    @IBOutlet weak var btnDecrement: UIButton!
    @IBOutlet weak var btnIncrement: UIButton!
    @IBOutlet weak var itemQuntyLbl: UILabel!
    @IBOutlet weak var shopNameLbl: UILabel!
    @IBOutlet weak var saveForLaterBtn: UIButton!
    @IBOutlet weak var imgContainerView: UIView!
    @IBOutlet weak var addCommentBtn: UIButton!
    @IBOutlet weak var shippingView: UIView!
    @IBOutlet weak var shippingPriceLbl: UILabel!
    @IBOutlet weak var mainStack: UIStackView!
    @IBOutlet weak var bottomButtonStack: UIStackView!
    @IBOutlet weak var outOfStockView: UIView!
    @IBOutlet weak var outOfStockLbl: UILabel!
    @IBOutlet weak var quantityView: UIView!
    
    
    //MARK: Variables
    var regulerOptionSelected:Int?
    var isChecked: Bool = false
    var isAllProductsChecked = true
    var aviuableData: Int = 0
    var addCommentAct: ((String)->())?
    var idSelProd = ""
    var messagesDataDict : [String:String] = [:]
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _setupVIew()
        // Initialization code
    }
    
    
    private func _setupVIew() {
        //NotificationCenter.default.addObserver(self,selector: #selector(self.didReceiveUnSelectProductStatus),name: NSNotification.Name("unSelectProductStatus"),object: nil)
//        var title = "app_wishlist".localized
//        if UserDeafultData.isWishlistEnable != "1" {
//            title = "app_favorite".localized
//        }
//        imgContainerView.layer.cornerRadius = 10.0
//        imgContainerView.layer.borderWidth = 1
//        imgContainerView.clipsToBounds = true
//        imgContainerView.layer.borderColor = UIColor.lightGray.withAlphaComponent(0.5).cgColor
//
//        saveForLaterBtn.applyGradient(colours: [buttonTopGradientColor, appGrayColor])
//        saveForLaterBtn.setTitleColor(.userAunteticationPageColor, for: .normal)
//        saveForLaterBtn.setTitle("app_save_for_later".localized, for: .normal)
//        if UserDeafultData.isWishlistEnable == "1" {
//        movetoWishListBtn.setTitle("app_move_to_wishlist".localized, for: .normal)
//        } else {
//            movetoWishListBtn.setTitle("app_move_to_fav".localized, for: .normal)
//        }
//        deleteBtn.tintColor = .redThemeColor
//        deleteBtn.layer.cornerRadius = 4
//        deleteBtn.layer.masksToBounds = true
//        saveForLaterBtn.layer.cornerRadius = 4
//        saveForLaterBtn.layer.masksToBounds = true
//        movetoWishListBtn.layer.cornerRadius = 4
//        movetoWishListBtn.layer.masksToBounds = true
        var title = "app_wishlist".localized
        if UserDeafultData.isWishlistEnable != "1" {
            title = "app_favorite".localized
        }
        imgContainerView.layer.cornerRadius = 10.0
        imgContainerView.layer.borderWidth = 1
        imgContainerView.clipsToBounds = true
        imgContainerView.layer.borderColor = UIColor.lightGray.withAlphaComponent(0.5).cgColor
        self.isUserInteractionEnabled = true
        saveForLaterBtn.setAttributedTitle("app_save_for_later".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.black), for: .normal)
        deleteBtn.setAttributedTitle("app_remove".localized.capitalized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.black), for: .normal)
        
//        if UserDeafultData.isWishlistEnable == "1" {
//            saveForLaterBtn.setAttributedTitle("app_move_to_wishlist".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.black), for: .normal)
//        } else {
//            saveForLaterBtn.setAttributedTitle("app_move_to_fav".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.black), for: .normal)
//        }
//        saveForLaterBtn.layer.cornerRadius = 5
//        saveForLaterBtn.layer.borderColor = UIColor.black.cgColor
//        saveForLaterBtn.layer.borderWidth = 1
        
//        deleteBtn.layer.cornerRadius = 5
//        deleteBtn.layer.borderColor = UIColor.black.cgColor
//        deleteBtn.layer.borderWidth = 1
        
//        movetoWishListBtn.layer.cornerRadius = 5
//        movetoWishListBtn.layer.borderColor = UIColor.black.cgColor
//        movetoWishListBtn.layer.borderWidth = 1
        
        btnIncrement.setTitleColor(UIColor.textBlackColor, for: .normal)
        btnIncrement.layer.cornerRadius = 5
        btnIncrement.layer.borderColor = UIColor.systemGray5.cgColor
        btnIncrement.layer.borderWidth = 1

        btnDecrement.setTitleColor(UIColor.textBlackColor, for: .normal)
        btnDecrement.layer.cornerRadius = 5
        btnDecrement.layer.borderColor = UIColor.systemGray5.cgColor
        btnDecrement.layer.borderWidth = 1
      //  NotificationCenter.default.addObserver(self, selector: #selector(self.ChangeCheckUncheckStatus(notification:)), name: NSNotification.Name("allProduct"), object: nil)
//        viewBackground.layer.cornerRadius = 10
        self.selectionStyle = .none
        
        productNamelbl.alpha = 1
        optionsLbl.alpha = 1
        shopNameLbl.alpha = 1
        addCommentBtn.isHidden = false
        outOfStockView.isHidden = true
        sellProductPriceLbl.alpha = 1
        quantityView.isUserInteractionEnabled = true
        quantityView.alpha = 1
    }
    
    //MARK:- Variables
    var cartItemModel: CartProductCellVM?
    var saveForLaterCartItem:((CartProductCellVM?) ->())? = nil
    var cancel:((CartProductCellVM?) -> ())? = nil
    
    var moveCartItemToWishList:((CartProductCellVM?) -> ())? = nil

    
    func setupView(model: CartProductCellVM) {
        shippingView.roundCorners(corners: [.topLeft,.topRight], radius: 10)
        viewBackground.roundCorners(corners: ((isAllProductsChecked && regulerOptionSelected == 4) || regulerOptionSelected == 5) ? [.allCorners] : [.bottomLeft,.bottomRight],radius: 10)
        //updateCheckboxState()
        self.idSelProd = model.selproductId
        cartItemModel = model
        if let parent = Utils.topViewController() as? ShippingOrdeCartListVC,
           let selected = parent.selectedPreOrder,
           selected == .GeneralProduct {
            checkMarkImgLeading.constant = 0
            checkMarkWidth.constant = 0
        }
        if regulerOptionSelected == 5 {
            checkMarkImgLeading.constant = 0
            checkMarkWidth.constant = 0
        }else{
            
            shippingView.isHidden = isAllProductsChecked
           
            let productId = aviuableData
//            let shouldHide = productId <= 2
            let shouldHide = true
            
            checkMarkImgLeading.constant = shouldHide ? 0 : 8
            checkMarkWidth.constant = shouldHide ? 0 : 20
            checkBtn.isHidden = shouldHide
            checkImg.isHidden = shouldHide
        }
        //cartItemModel?.isSelected = isChecked
        updateCheckboxStatus(isSelected: cartItemModel?.isSelected ?? false)
        self.productImage.sd_setImage(with: model.productImageUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
        self.productNamelbl.attributedText = model.productName
        
        if let options = model.options?.emptyIsNIL{
            self.optionsLbl.isHidden = false
            self.optionsLbl.attributedText = options.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.deepOceanGrey)
        }else {
            self.optionsLbl.isHidden = true
        }
      
        if let shopName = model.shopName?.string.emptyIsNIL {
            self.shopNameLbl.isHidden = false
            self.shopNameLbl.attributedText = model.shopName
        }else {
            self.shopNameLbl.isHidden = true
        }
        
        self.sellProductPriceLbl.attributedText = model.productCombinedPrice
        self.shopNameLbl.attributedText = model.shopName
        self.itemQuntyLbl.attributedText = model.itemQntStr
      
        addCommentBtn.setAttributedTitle("app_add_comment".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 12)!).addUnderline(), for: .normal)
        messagesDataDict.enumerated().forEach({ (index, element) in
             if element.key.contains(idSelProd) {
                 addCommentBtn.setAttributedTitle("app_edit_comment".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 12)!).addUnderline(), for: .normal)
             }
         })
        
//        if (model.isInAnyWishlist == nil || model.isInAnyWishlist == "0") {
//            movetoWishListBtn.alpha = 1.0
//            movetoWishListBtn.applyGradient(colours: [buttonTopGradientColor, appGrayColor])
//
//        } else {
//            movetoWishListBtn.alpha = 0.7
//            movetoWishListBtn.tintColor = .gray
//        }
        

        if model.itemQuantity == 0 {
            if let image = productImage.image,
               let ciImage = CIImage(image: image) {
                
                let filter = CIFilter(name: "CIPhotoEffectMono") // Grayscale filter
                filter?.setValue(ciImage, forKey: kCIInputImageKey)
                
                let context = CIContext()
                if let output = filter?.outputImage,
                   let cgImage = context.createCGImage(output, from: output.extent) {
                    productImage.image = UIImage(cgImage: cgImage)
                }
            }
            productNamelbl.alpha = 0.6
            optionsLbl.alpha = 0.6
            shopNameLbl.alpha = 0.6
            addCommentBtn.isHidden = true
            outOfStockView.isHidden = false
            outOfStockView.backgroundColor = .systemGray
            outOfStockView.layer.cornerRadius = 5
            sellProductPriceLbl.alpha = 0.6
            outOfStockLbl.attributedText = "APP_LABEL_OUT_OF_STOCK".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12)!).addForgroundColor(.white)
            quantityView.isUserInteractionEnabled = false
            quantityView.alpha = 0.6
        }
    }
    @IBAction func didPressCheckBtn(_ sender: Any) {
        
        NotificationCenter.default.post(name: NSNotification.Name("Sel_Unsel_prod"),
                                        object: nil,
                                        userInfo: ["data": ["id": self.cartItemModel?.selproductId ?? "","is_selected":self.cartItemModel?.isSelected ?? false]])
    }
    
    deinit {
        // Remove observers when the cell is deinitialized
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name("Sel_Unsel_prod"), object: nil)
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name("selectProductStatus"), object: nil)
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name("unSelectProductStatus"), object: nil)
    }

    @objc func didReceiveSelectProductStatus(notification: Notification) {
        if let userInfo = notification.userInfo,
           let productID = userInfo["data"] as? [String: String],
           let id = productID["id"],
           id == self.cartItemModel?.selproductId {
            isChecked = true
            updateCheckboxState()
            
        }else {
           // isChecked = true
        }
    }
    
    @objc func didReceiveUnSelectProductStatus(notification: Notification) {
        if let userInfo = notification.userInfo,
           let productID = userInfo["data"] as? [String: String],
           let id = productID["id"],
           id == self.cartItemModel?.selproductId {
            isChecked = false
            updateCheckboxState()
        }else {
            //isChecked = true
        }
    }
//    @objc func ChangeCheckUncheckStatus(notification: Notification) {
//        if let isSelected = notification.userInfo?["is_selected"] as?Bool{
//            isAllProductsChecked = isSelected
//            updateCheckboxState()
//            //self.didChengeUIForStatus()
//        }
//    }
    
    func updateCheckboxState() {
        let imageName = isChecked ? "checkbox" : "uncheck_box"
        checkImg.image = UIImage(named: imageName)?.withRenderingMode(.alwaysTemplate)
        checkImg.tintColor = .black
    
    
    }
    func updateCheckboxStatus(isSelected:Bool) {
        let imageName = isSelected ? "checkbox" : "uncheck_box"
        checkImg.image = UIImage(named: imageName)?.withRenderingMode(.alwaysTemplate)
        checkImg.tintColor = .black
    
    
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
       // present(alert, animated: true)
        
        
    }
    
    @IBAction func increaseQtyBtnPress(_ sender: Any) {
       

        cartItemModel?.itemQuantity! += 1
        Utils.showLoading()
        cartItemModel?.updateQuanity(key: cartItemModel?.key ?? "", quantity:  cartItemModel?.itemQuantity! ?? 1)
        
    }
    
    @IBAction func saveForLaterBtnPress(_ sender: Any) {
     //   print("cartItemModel?.selproductId")
        saveForLaterCartItem?(cartItemModel)
   
    }
   
    @IBAction func btnIncrementPressed(_ sender: Any) {
        cartItemModel?.itemQuantity! += 1
        Utils.showLoading()
        cartItemModel?.updateQuanity(key: cartItemModel?.key ?? "", quantity:  cartItemModel?.itemQuantity! ?? 1)
    }
    @IBAction func btnDecrementPressed(_ sender: Any) {
        guard let quanity = cartItemModel?.itemQuantity else { return }
        guard let miniumPurchaseQty = cartItemModel?.miniumPurchaseOrderQty else { return }
        
        if quanity > miniumPurchaseQty {
            cartItemModel?.itemQuantity! -= 1
            itemQuntyLbl.attributedText = cartItemModel?.itemQntStr
            Utils.showLoading()
            cartItemModel?.updateQuanity(key: cartItemModel?.key ?? "", quantity:  cartItemModel?.itemQuantity! ?? 1)
        } else {
            Utils.topViewController()?.showToast(withMessage: "\("app_min_order_qty".localized) \(miniumPurchaseQty)")
        }
    }
    @IBAction func decreaeQtyBtnPress(_ sender: Any) {
        
        guard let quanity = cartItemModel?.itemQuantity else { return }
        guard let miniumPurchaseQty = cartItemModel?.miniumPurchaseOrderQty else { return }
        
        if quanity > miniumPurchaseQty {
            cartItemModel?.itemQuantity! -= 1
            itemQuntyLbl.attributedText = cartItemModel?.itemQntStr
            Utils.showLoading()
            cartItemModel?.updateQuanity(key: cartItemModel?.key ?? "", quantity:  cartItemModel?.itemQuantity! ?? 1)
        } else {
            Utils.topViewController()?.showToast(withMessage: "\("app_min_order_qty".localized) \(miniumPurchaseQty)")
        }
        
        
    }
    
    
    @IBAction func addCommentBtnAct(_ sender: UIButton) {
        self.addCommentAct?(idSelProd)
    }
}



