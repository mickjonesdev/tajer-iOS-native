//
//  NewPartyDressCVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 27/05/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class NewPartyDressCVC: UICollectionViewCell {
    
    //MARK: IBOutlets
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var perfumeBackImage: UIImageView!
    @IBOutlet weak var perfumeShadowImage: UIImageView!
    @IBOutlet weak var perfumeImage: UIImageView!
    @IBOutlet weak var perfumeNameLbl: UILabel!
    @IBOutlet weak var perfumePriceLbl: UILabel!
    @IBOutlet weak var addToCartView: MSBView!
    @IBOutlet weak var addToCartBtn: MSBButton!
    @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!
    @IBOutlet weak var btnSoldOut: MSBButton!
    @IBOutlet weak var notAvliableView: UIView!
    @IBOutlet weak var notAvliablelbl: UILabel!
    @IBOutlet weak var addToCartImage: UIImageView!
    
    
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var bottomPerfumeBackImage: UIImageView!
    @IBOutlet weak var bottomPerfumeShadowImage: UIImageView!
    @IBOutlet weak var bottomPerfumeImage: UIImageView!
    @IBOutlet weak var bottomPerfumeNameLbl: UILabel!
    @IBOutlet weak var bottomPerfumePriceLbl: UILabel!
    @IBOutlet weak var bottomAddToCartView: MSBView!
    @IBOutlet weak var bottomAddToCartBtn: MSBButton!
    @IBOutlet private weak var bottomRibbonContainerView: RibbonsContainerView!
    @IBOutlet weak var bottomBtnSoldOut: MSBButton!
    @IBOutlet weak var bottomNotAvliableView: UIView!
    @IBOutlet weak var bottomNotAvliablelbl: UILabel!
    @IBOutlet weak var bottomAddToCartImage: UIImageView!
    
    
    //MARK: Variables
    var topProductCellVm: HomeProductCellViewModel?
    var bottomProductCellVm: HomeProductCellViewModel?
    var cartItemCount = "0"
    private lazy var viewModel : PostVM = {
        return PostVM()
    }()

    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func setupView(topModel: HomeProductCellViewModel?,bottomModel: HomeProductCellViewModel?) {
        topProductCellVm = topModel
        bottomProductCellVm = bottomModel

        //Top Product
        if topModel?.isRibbonsAvailable == true, let ribbonsData = topModel?.ribbons {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
        if let url = URL(string: topModel?.productImage ?? "") {
            perfumeImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        perfumeNameLbl.attributedText = topModel?.productModel?.brand_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 10)!)
        perfumePriceLbl.attributedText = topModel?.productCombinedPrice?.setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 11)!)
        
        btnSoldOut.isUserInteractionEnabled = false
        if UserDeafultData.isGeoLocationEnable == "1" {
            if topModel?.isProductAvliable ?? true {
                notAvliableView.isHidden = true
            } else {
                notAvliableView.isHidden = false
                notAvliableView.backgroundColor = UIColor.black
                notAvliablelbl.textColor = .white
            }
        } else {
            notAvliableView.isHidden = true
        }
        btnSoldOut.isHidden = !(topModel?.isSoldOut ?? false)

        addToCartImage.image = (topModel?.isSoldOut ?? false) ? UIImage(named: "notification") : UIImage(named: "add_to_cart")
        
        //Bottom Product
        if let bottomModel = bottomModel {
            bottomView.alpha = 1.0
            if bottomModel.isRibbonsAvailable == true, let ribbonsData = bottomModel.ribbons {
                    ribbonsData.forEach({
                        if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                            bottomRibbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                        }
                    })
                }
                if let url = URL(string: bottomModel.productImage ?? "") {
                    bottomPerfumeImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
                }
            bottomPerfumeNameLbl.attributedText = bottomModel.productModel?.brand_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 10)!)
            bottomPerfumePriceLbl.attributedText = bottomModel.productCombinedPrice?.setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 11)!)
            bottomBtnSoldOut.isUserInteractionEnabled = false
//            bottomBtnSoldOut.setTitle("app_sold_out".localized, for: .normal)
//            bottomBtnSoldOut.backgroundColor = .redThemeColor
//                bottomBtnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
                if UserDeafultData.isGeoLocationEnable == "1" {
                    if bottomModel.isProductAvliable {
                        bottomNotAvliableView.isHidden = true
                    } else {
                        bottomNotAvliableView.isHidden = false
                        bottomNotAvliableView.backgroundColor = UIColor.black
                        bottomNotAvliablelbl.textColor = .white
                    }
                } else {
                    bottomNotAvliableView.isHidden = true
                }
            print("------------------------")
            print("IS SOLDOUT PRODUCT :- \(bottomModel.isSoldOut)")
            print("------------------------")

            bottomBtnSoldOut.isHidden = !(bottomModel.isSoldOut)
            bottomAddToCartImage.image = bottomModel.isSoldOut ? UIImage(named: "notification") : UIImage(named: "add_to_cart")
        }
        else {
            bottomView.alpha = 0
        }
    }
    
    @IBAction func addToCartBtnAction(_ sender: UIButton) {
        if topProductCellVm?.isSoldOut ?? false {
            handleTopItemNotifyBtn()
        }
        else {
            guard let productId = topProductCellVm?.productModel?.selprod_id else { return }
            guard let buyMinQuanity = topProductCellVm?.productModel?.selprod_min_order_qty?.toInt else { return }
            addCartApi(type: "0",productId: productId,minQuantity: buyMinQuanity, cartSellerId: (topProductCellVm?.productModel?.product_seller_id) ?? "0", selprod_user_id: (topProductCellVm?.productModel?.selprod_user_id) ?? "0")
        }
    }
    
    @IBAction func bottomAddToCartBtnAction(_ sender: UIButton) {
        if bottomProductCellVm?.isSoldOut ?? false {
            handleBottomItemNotifyBtn()
        }
        else {
            guard let productId = bottomProductCellVm?.productModel?.selprod_id else { return }
            guard let buyMinQuanity = bottomProductCellVm?.productModel?.selprod_min_order_qty?.toInt else { return }
            addCartApi(type: "0",productId: productId,minQuantity: buyMinQuanity, cartSellerId: (bottomProductCellVm?.productModel?.product_seller_id) ?? "0", selprod_user_id: (bottomProductCellVm?.productModel?.selprod_user_id) ?? "0")
        }
    }
    
    private func handleTopItemNotifyBtn() {
        let storyboard = AppStoryboard.Product.instance
        guard let productId = topProductCellVm?.productModel?.selprod_id else { return }
        let productName = topProductCellVm?.sellproductTitle?.string ?? ""
        let reportFormVC = storyboard.instantiateViewController(withIdentifier: "NotifyMeVC") as! NotifyMeVC
        reportFormVC.spreportSelprodid = productId
        reportFormVC.productName = productName
        Utils.topViewController()?.present(reportFormVC, animated: true, completion: nil)
    }
    
    private func handleBottomItemNotifyBtn() {
        let storyboard = AppStoryboard.Product.instance
        guard let productId = bottomProductCellVm?.productModel?.selprod_id else { return }
        let productName = bottomProductCellVm?.sellproductTitle?.string ?? ""
        let reportFormVC = storyboard.instantiateViewController(withIdentifier: "NotifyMeVC") as! NotifyMeVC
        reportFormVC.spreportSelprodid = productId
        reportFormVC.productName = productName
        Utils.topViewController()?.present(reportFormVC, animated: true, completion: nil)
    }
}


//MARK: Add to cart api
extension NewPartyDressCVC {
    //ADD to CART API
    func addCartApi(type : String,productId: String, minQuantity: Int,cartSellerId:String,selprod_user_id: String){
        if let isSingleCart = UserDefaults.isSingleVender{
            if !isSingleCart {
                self.addToCart(type: type,productId: productId,minQuantity: minQuantity)
                return
            }
        }
        if cartSellerId == "0" || cartSellerId == selprod_user_id || (cartItemCount.toInt ?? 0) == 0 {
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

