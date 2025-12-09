//
//  NewProductDetailPageVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/24/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import FirebaseAnalytics
import SDWebImage

protocol NewProductDetailPageVCDelegate {
    func refreshWishlistView()
}
protocol ChangeFavBtnIconDelegate {
    func changeFavBtnIcon(liked: String?, is_in_any_wishlist: String?,ufp_id: String?)
}

protocol ProductDetailNewDataDelegate {
    func didGetNextPageData(pageCount:Int, productId:String)
    func didPopViewController(productId:String,isScrollToBottom:Bool)
}

extension NewProductDetailPageVC:ProductDetailNewDataDelegate{
    func didPopViewController(productId: String, isScrollToBottom: Bool) {
        self.productDetailsApi(productID: productId, isSeeOverlayTutorial: true, isAddNewProductInCart: true, page: 1, complition: ({
            DispatchQueue.main.async {
                self._setupUI(isScrollToBottom: true)
            }
        }))
    }
    
    func didGetNextPageData(pageCount: Int, productId: String) {
        var productDataModel =  self.productDetailsManger.productModelData?.data
        self.productDetailsApi(productID: productId, isSeeOverlayTutorial: true, isAddNewProductInCart: true, page: pageCount, complition: ({
            //DispatchQueue.main.async {
                productDataModel?.append(contentsOf: self.productDetailsManger.productModelData?.data ?? [])
                self.productDetailsManger.productModelData?.data = productDataModel
                self._setupUI(isScrollToBottom: true)
           // }
        }))
    }

}
class NewProductDetailPageVC: BaseVC {
    
    
    //MARK:- IBOutlets
//    @IBOutlet weak var lblNoData: UILabel!
//    @IBOutlet weak var productImgCollectionView: UICollectionView!
    @IBOutlet weak var notifymeImgView: UIImageView!
    @IBOutlet weak var notifymeView: UIView!
    @IBOutlet weak var bugsViewInerView: UIView!
    @IBOutlet weak var notifyMeInnerView: UIView!
    @IBOutlet weak var bugsImgView: UIImageView!
    @IBOutlet weak var bugsView: UIView!
    @IBOutlet weak var btnSearch: UIButton!
    @IBOutlet weak var btnBag: UIButton!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var lblHeaderTop: UILabel!
    @IBOutlet weak var resizeView: UIView!
//    @IBOutlet weak var blurView: UIView!
//    @IBOutlet weak var resizeViewHeight: NSLayoutConstraint!
    @IBOutlet weak var containerView: UIView!
//    @IBOutlet weak var pageController: UIPageControl!
//    @IBOutlet weak var visiualBlur: UIVisualEffectView!
    @IBOutlet weak var favIcon: UIImageView!
    @IBOutlet weak var shareICon: UIImageView!
    @IBOutlet weak var addtoCartBtn: UIButton!
    @IBOutlet weak var buyNowBtn: UIButton!
    @IBOutlet weak var imgAddToBag: UIImageView!
    @IBOutlet weak var backBtnTop: NSLayoutConstraint!
    
    // @IBOutlet private weak var backBtn: UIButton!
   // @IBOutlet private var btnCartIcon: UIButton!
    private var btnCustomCartIcon: UIButton!
   // @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!
    @IBOutlet weak var lblCartCount: MSBLabel!
    var btnCartIcon: BadgeBarButtonItem?
    var pageCount = 1
    @IBOutlet weak var lblAddToBag: UILabel!
    @IBOutlet weak var viewAddToBag: UIView!
    
    @IBOutlet weak var viewFav: UIView!
    //    @IBOutlet private var btnCartIcon: UIButton!
 //   private var btnCustomCartIcon: UIButton!
//    @IBOutlet private var lblCartCount: UILabel!
    
    //MARK:- Variables
    private var startPosition: CGPoint!
    private var originalHeight: CGFloat = 0
    private var topSafeArea: CGFloat = 30.0
    private weak var productDetailObj: ProductDetailsViewController?
    var delegate: NewProductDetailPageVCDelegate?
    var homeProductModel: HomeProductCellViewModel?
  
     lazy var productDetailsManger: YKProductDetailsManger = {
        return YKProductDetailsManger()
    }()
    
     lazy var wishListManagr: AddWishListManager = {
        return AddWishListManager()
    }()
    
    lazy var viewModel : PostVM = {
        return PostVM()
    }()
    var favBtnDelegate :ChangeFavBtnIconDelegate?
    
    var trayOriginalCenter: CGPoint!
    var trayUp: CGPoint!
    var trayDown: CGPoint!
    private var bottomSafeArea: CGFloat {
        if UIDevice.current.hasNotch {
            return 100.0
        }
        return 75.0
    }
    private var isAddNewProductInCart: Bool = true
    
    //Public Variables
    
    //MARK:- Variabls
    var productID = ""
   // var repoert
    var productName = ""
    var isComming: String?
    var reportData: String?
    
    var selectedIndex = 0
    var isProductFav = 0
    var seletdAddonProducts : Dictionary<String,String> = [:]
    var headerImageArray: [ProductImagesArr] = []
    let infiniteSize = 100000
    var cartSellerID:String?
    var stockItemsCount = 1
    var selelr_Qty = 0
    var isOutOfMinOrderQty = 0
    override func viewDidLoad() {
        super.viewDidLoad()
        
      
//        bugsView.isHidden = true
        notifymeImgView.image = notifymeImgView.image?.withRenderingMode(.alwaysTemplate)

           // Set the desired tint color
        notifymeImgView.tintColor = UIColor.white
        bugsViewInerView.layer.cornerRadius = 10
        bugsViewInerView.layer.borderWidth = 1
        bugsViewInerView.layer.borderColor = UIColor.black.cgColor
        notifyMeInnerView.layer.cornerRadius = 10
        notifyMeInnerView.layer.borderWidth = 1
        notifymeView.layer.cornerRadius = 10
        notifyMeInnerView.layer.borderColor = UIColor.black.cgColor
        self.navigationController?.setNavigationBarHidden(true, animated: false)
        self.navigationController?.isNavigationBarHidden = true
        favIcon.tintColor = .userAunteticationPageColor
        _setupUI(isScrollToBottom: false)
      //  resizeViewHeight.constant = 270
        productDetailsApi(productID: productID, isSeeOverlayTutorial: true, isAddNewProductInCart: true, page: pageCount, complition: nil)
      //  pageController.currentPageIndicatorTintColor = .appThemeNavigationColor
        
        
        
        
        
        
        let notificationCenter = NotificationCenter.default
        notificationCenter.addObserver(self, selector: #selector(appMovedToBackground), name: UIApplication.didEnterBackgroundNotification, object: nil)

        let back = UIImage(named: "back")?.withRenderingMode(.alwaysTemplate)
        self.navigationItem.leftBarButtonItem = UIBarButtonItem(image: back, style:.plain, target: self, action: #selector(backBtnPress(_:)))
        
        let cartIcon = UIImage(named: "ic_detail_cart")?.withRenderingMode(.alwaysTemplate).withTintColor(.white)
        btnCartIcon = BadgeBarButtonItem.init(image: cartIcon, style: .plain, target: self, action: #selector(cartBtnPress(_:)))
        navigationItem.rightBarButtonItem = btnCartIcon
       
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0, execute: {
            self.btnCartIcon?.badgeNumber = CARTITEMCOUNT.toInt ?? 0
        })
        
        NotificationCenter.default.addObserver(self, selector: #selector(refershCartCount), name: Notification.Name("RefershcartCount"), object: nil)
        self.addtapGestureAddToBag()
        self._setupFavModule()
        self.setUpTopBar(productName: self.productName)
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .darkContent // or .darkContent for black text/icons
    }

    
    func setupAddtoBagView(){
        self.viewAddToBag.layer.cornerRadius = 10
        self.viewAddToBag.backgroundColor = .buttonbagroundColor
        if self.isComming == "1"{
            // self.lblAddToBag.attributedText = "app_pre_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
            let product_type = productDetailsManger.productDetail?.product_type ?? "1"
            let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_pre_order".localized
            let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
            self.lblAddToBag.attributedText = title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
            self.imgAddToBag.image = UIImage(named: "cart_Bag")?.withRenderingMode(.alwaysOriginal)
            //  self.viewAddToBag.backgroundColor = UIColor.gray
            self.viewAddToBag.isUserInteractionEnabled = true
        }else{
            
            let product_type = productDetailsManger.productDetail?.product_type ?? "1"
            let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_add_to_cart".localized
            let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
            self.lblAddToBag.attributedText = title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
            self.imgAddToBag.image = UIImage(named: "cart_Bag")?.withRenderingMode(.alwaysOriginal)
        }

        if CARTITEMCOUNT.toInt ?? 0 != 0 {
            lblCartCount.isHidden = false
            lblCartCount.backgroundColor = .redThemeColor
            lblCartCount.textColor = .white
            lblCartCount.attributedText =  "\(CARTITEMCOUNT.toInt ?? 0)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 10.0)!)
        } else {
            lblCartCount.isHidden = true
        }
        
        if UserDeafultData.isGeoLocationEnable == "1" {
            let productModel = productDetailsManger.productDetail
            if productModel?.availableInLocation == "0" {
                self.lblAddToBag.attributedText = "app_not_avaialble".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
                self.viewAddToBag.backgroundColor = UIColor.lightTextColor.withAlphaComponent(0.8)
                self.viewAddToBag.isUserInteractionEnabled = false
            }
        }
        self.checkISProductSoldOut()

    }
    func addtapGestureAddToBag(){
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(self.didTapOnAddToBag(_:)))
        self.viewAddToBag.isUserInteractionEnabled = true
        self.viewAddToBag.addGestureRecognizer(tapGesture)
    }
    func setUpTopBar(productName:String){
        DispatchQueue.main.async {
            self.lblHeaderTop.attributedText = productName.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
            self.btnBack.setImage(UIImage(named: "arrow-left-short")?.withRenderingMode(.alwaysTemplate), for: .normal)
            self.btnBack.tintColor = .textBlackColor
        }
    }
    @objc func didTapOnAddToBag(_ sender: UITapGestureRecognizer){
        if isAddNewProductInCart {
            addCartApi(type: "0")
        } else {
//            self.tabBarController?.selectedIndex = 3
//            self.navigationController?.popToRootViewController(animated: false)
            self.pushToMainCart()
        }
    }
    func pushToMainCart(){
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let vc = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController")as?MainCartListViewController{
            self.navigationController?.pushViewController(vc, animated: true)
            
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
        //self.navigationController?.navigationBar.alpha = 1.0
      //  self.visiualBlur.alpha = 1.0
    }
    
    override func viewWillAppear(_ animated: Bool) {
        //_setupNavigationUI()
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        //self._setupUI(isScrollToBottom: false)
//        var stockItemsCount = 1
//        var selelr_Qty = 0
//        if let stockItemsCoun = self.productDetailsManger.productDetail?.selprod_stock?.emptyIsNIL {
//            stockItemsCount = stockItemsCoun.toInt ?? 0
//        }
//        if let seller_prod_qty = self.productDetailsManger.productDetail?.selprod_min_order_qty?.emptyIsNIL {
//            selelr_Qty = seller_prod_qty.toInt ?? 0
//        }
//        if stockItemsCount == 0 || selelr_Qty >= stockItemsCount {
//
//        }else{
            self.isAddNewProductInCart = true
            self.setupAddtoBagView()
//        }
        
        //_setupNavigationUI()
    }
    
    @objc private func appMovedToBackground() {
        print("App moved to Background!")
//        self.navigationController?.popViewController(animated: true)
    }
    
    @objc private func refershCartCount() {
        if let cartCount = CARTITEMCOUNT.emptyIsNIL, cartCount != "0" {
            btnCartIcon?.badgeNumber = CARTITEMCOUNT.toInt ?? 0
            isAddNewProductInCart = false
            self.setupAddtoBagView()
        }else{
            isAddNewProductInCart = true
            self.setupAddtoBagView()
        }
    }
    
    private func _setupNavigationUI() {
        navigationController?.navigationBar.isTranslucent = false
      //  navigationController?.navigationBar.alpha = 0
        navigationController?.navigationBar.tintColor = .buttonTextColor
        navigationController?.navigationBar.barTintColor = .appThemeNavigationColor
      //  blurView.isHidden = true
      //  visiualBlur.isHidden = true
        let trayDownOffset: CGFloat = resizeView.frame.size.height - (bottomSafeArea)
        trayUp = resizeView.center
        trayDown = CGPoint(x: resizeView.center.x ,y: resizeView.center.y + trayDownOffset)
    
    }
    @IBAction func backBtnPress(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }

    //MARK:- SetupUI
    private func _setupUI(isScrollToBottom:Bool) {
        switch UIDevice.current.topDesign {
        case .noNotch:
            backBtnTop.constant = 15
        case .notch:
            backBtnTop.constant = 5
        case .dynamicIsland:
            backBtnTop.constant = 15
        }
        navigationController?.navigationBar.isTranslucent = false
   //     navigationController?.navigationBar.alpha = 0
        navigationController?.navigationBar.tintColor = .buttonTextColor
        navigationController?.navigationBar.barTintColor = .appThemeNavigationColor
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
       // blurView.isHidden = true
       // visiualBlur.isHidden = true
        let trayDownOffset: CGFloat = resizeView.frame.size.height - (bottomSafeArea)
        trayUp = resizeView.center
        trayDown = CGPoint(x: resizeView.center.x ,y: resizeView.center.y + trayDownOffset)
        
      //  let panGesture = UIPanGestureRecognizer(target: self, action: #selector(viewDidDrag(_:)))
      //  resizeView.addGestureRecognizer(panGesture)
        
        favIcon.tintColor = .userAunteticationPageColor
        shareICon.tintColor = .userAunteticationPageColor
        
//        buyNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
//        buyNowBtn.backgroundColor = UIColor.buttonbagroundColor
//        buyNowBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
//        addtoCartBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
//        addtoCartBtn.setTitle("app_add_to_cart".localized, for: .normal)
//        buyNowBtn.setTitle("app_buy_now".localized, for: .normal)
        if self.isComming == "1"{
            // self.lblAddToBag.attributedText = "app_pre_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
            let product_type = productDetailsManger.productDetail?.product_type ?? "1"
            let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_pre_order".localized
            let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
            self.lblAddToBag.attributedText = title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
            //  self.viewAddToBag.backgroundColor = UIColor.gray
            self.viewAddToBag.isUserInteractionEnabled = true
        }
        let product_type = productDetailsManger.productDetail?.product_type ?? "1"
        let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_add_to_cart".localized
        let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
        self.lblAddToBag.attributedText = title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
        let setProductDetailObj : ProductDetailsViewController = self.children[0] as! ProductDetailsViewController
        self.productDetailObj = setProductDetailObj
        self.productDetailObj?.delegateAddons = self
        self.productDetailObj?.productParentVC = self
        self.productDetailObj?.optionSeletedDelegate = self
        self.productDetailObj?.productDataModel = self.productDetailsManger.productModelData
        self.productDetailObj?.currency = self.productDetailsManger.productModelData?.currencySymbol ?? "$"
        self.productDetailObj?.productDetail = self.productDetailsManger.productDetail
        self.productDetailObj?.productDetailNewDataDelegate = self
        self.productDetailObj?.productID = self.productID
        self.productDetailObj?.isScrollToBottom = isScrollToBottom
        self.productDetailObj?.objReloadWithValuesDelegates = self
        self.productDetailObj?.reviewImagesListArr = self.productDetailsManger.reviewImagesListArr
        //self.productDetailObj?.pageCount = pageCount
     //   self.productDetailObj?.productDetailsTblView.panGestureRecognizer.addTarget(self, action: #selector(self.viewDidDrag(_:)))
        addtoCartBtn.backgroundColor = UIColor.buttonbagroundColor //.withAlphaComponent(0.2)
        addtoCartBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        if UserDeafultData.isGeoLocationEnable == "1" {
            let productModel = productDetailsManger.productDetail
            if productModel?.availableInLocation == "0" {
                addtoCartBtn.isUserInteractionEnabled = false
                addtoCartBtn.backgroundColor = UIColor.lightTextColor.withAlphaComponent(0.8)

                var stockItemsCount = 1
                var selelr_Qty = 0

                if let stockItemsCoun = self.productDetailsManger.productDetail?.selprod_stock?.emptyIsNIL {
                    stockItemsCount = stockItemsCoun.toInt ?? 0
                }

                if let seller_prod_qty = self.productDetailsManger.productDetail?.selprod_min_order_qty?.emptyIsNIL {
                    selelr_Qty = seller_prod_qty.toInt ?? 0
                }

//                if stockItemsCount == 0 || selelr_Qty >= stockItemsCount {
//                    //addtoCartBtn.setTitle("app_sold_out".localized, for: .normal)
//                    lblAddToBag.text = "app_sold_out".localized
//
//                } else {
//                   // addtoCartBtn.setTitle("app_add_to_cart".localized, for: .normal)
//                    lblAddToBag.text = "app_add_to_cart".localized
//                }
                lblAddToBag.text = "app_not_avaialble".localized
                self.viewAddToBag.backgroundColor = UIColor.lightTextColor.withAlphaComponent(0.8)
                self.viewAddToBag.isUserInteractionEnabled = false
            } else {
                checkISProductSoldOut()
            }
        } else {
            checkISProductSoldOut()
        }
       
//        // Add Ribbons
//        if let ribbonsData =  self.productDetailsManger.productDetail?.ribbons, ribbonsData.count > 0  {
//            ribbonsData.forEach({
//                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
//                    if selectedShape == .strip {
//                        ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle, width: 20)
//                    }else {
//                        ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
//                    }
//                }
//            })
//        }
//        if self.isComming == "1"{
//            let product_type = productDetailsManger.productDetail?.product_type ?? "1"
//            let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_pre_order".localized
//            let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
//            self.lblAddToBag.attributedText = title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
//            //  self.viewAddToBag.backgroundColor = UIColor.gray
//            self.viewAddToBag.isUserInteractionEnabled = true
////            self.lblAddToBag.attributedText = "app_pre_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
////            //self.viewAddToBag.backgroundColor = UIColor.gray
////            self.viewAddToBag.isUserInteractionEnabled = true
        ///
        if self.isComming == "1" {
            let product_type = productDetailsManger.productDetail?.product_type ?? "1"
            let defaultTitle = (product_type == "3") ? "app_book_services".localized : "app_pre_order".localized
            let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized

            if stockItemsCount == 0 || isOutOfMinOrderQty != 0 {
                viewAddToBag.isUserInteractionEnabled = false
                viewAddToBag.backgroundColor = UIColor.lightTextColor.withAlphaComponent(0.8)
                lblAddToBag.attributedText = "app_sold_out".localized.toAttributedString()
                    .setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
                    .addForgroundColor(.buttonTextColor)
                viewAddToBag.isUserInteractionEnabled = false
            } else {
                lblAddToBag.attributedText = title.localized.toAttributedString()
                    .setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
                    .addForgroundColor(.buttonTextColor)
                viewAddToBag.isUserInteractionEnabled = true
                viewAddToBag.backgroundColor = UIColor.buttonbagroundColor
               // self.viewAddToBag.backgroundColor = UIColor.gray // Replace with your actual active color
            }

        }
        self.productDetailObj?.reloadTableView()
    }
    func isNotify(spno_email:String,spno_phone:String,spno_phone_dcode:String,spno_selprod_id:String){
        Utils.showLoading()
        viewModel.isNotify(spno_email: spno_email, spno_phone: spno_phone, spno_phone_dcode: spno_phone_dcode, spno_selprod_id:spno_selprod_id ){ (success, message, error) in
            Utils.hideLoading()
            if error == nil{
                if success{
                    self.dismiss(animated: true, completion: nil)
                }else{
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    func checkISProductSoldOut() {
        
        if let stockItemsCoun = self.productDetailsManger.productDetail?.selprod_stock?.emptyIsNIL {
            stockItemsCount = stockItemsCoun.toInt ?? 0
        }
        if let seller_prod_qty = self.productDetailsManger.productDetail?.selprod_min_order_qty?.emptyIsNIL {
            selelr_Qty = seller_prod_qty.toInt ?? 0
        }
        
        
        if let isOutOfMinOrderQtyStr = self.productDetailsManger.productDetail?.isOutOfMinOrderQty?.emptyIsNIL {
            isOutOfMinOrderQty = isOutOfMinOrderQtyStr.toInt ?? 0
        }

        if stockItemsCount == 0 || isOutOfMinOrderQty != 0 {
            viewAddToBag.isUserInteractionEnabled = false
            viewAddToBag.backgroundColor = UIColor.lightTextColor.withAlphaComponent(0.8)
            //addtoCartBtn.setTitle("app_sold_out".localized, for: .normal)
            lblAddToBag.tintColor =   UIColor.lightGray
            lblAddToBag.text = "app_sold_out".localized
            
        }  else {
            
            viewAddToBag.isUserInteractionEnabled = true
            viewAddToBag.backgroundColor = UIColor.buttonbagroundColor //.withAlphaComponent(0.2)
           // addtoCartBtn.setTitle("app_add_to_cart".localized, for: .normal)
            //lblAddToBag.text = "app_add_to_cart".localized
            
            if self.isComming == "1"{
                // self.lblAddToBag.attributedText = "app_pre_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
                let product_type = productDetailsManger.productDetail?.product_type ?? "1"
                let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_pre_order".localized
                let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
                //  self.viewAddToBag.backgroundColor = UIColor.gray
                self.viewAddToBag.isUserInteractionEnabled = true
            }else{
                let product_type = productDetailsManger.productDetail?.product_type ?? "1"
                let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_add_to_cart".localized
                let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
                self.lblAddToBag.attributedText = title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
                lblAddToBag.tintColor =   UIColor.buttonTextColor
                // addtoCartBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
            }
        }
//        if self.isComming == "1"{
//           // self.lblAddToBag.attributedText = "app_pre_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
//            let product_type = productDetailsManger.productDetail?.product_type ?? "1"
//            let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_pre_order".localized
//            let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
//            self.lblAddToBag.attributedText = title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
//          //  self.viewAddToBag.backgroundColor = UIColor.gray
//            self.viewAddToBag.isUserInteractionEnabled = true
//        }
        if self.isComming == "1" {
            let product_type = productDetailsManger.productDetail?.product_type ?? "1"
            let defaultTitle = (product_type == "3") ? "app_book_services".localized : "app_pre_order".localized
            let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized

            // Check stock or min qty
            if stockItemsCount == 0 || isOutOfMinOrderQty != 0 {
                viewAddToBag.isUserInteractionEnabled = false
                viewAddToBag.backgroundColor = UIColor.lightTextColor.withAlphaComponent(0.8)
                lblAddToBag.attributedText = "app_sold_out".localized.toAttributedString()
                    .setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
                    .addForgroundColor(.buttonTextColor)
                viewAddToBag.isUserInteractionEnabled = false
            } else {
                lblAddToBag.attributedText = title.localized.toAttributedString()
                    .setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
                    .addForgroundColor(.buttonTextColor)
                viewAddToBag.isUserInteractionEnabled = true
                viewAddToBag.backgroundColor = UIColor.buttonbagroundColor
             
            }
        }

    }
    
    func changeButtonTilte() {
        let product_type = productDetailsManger.productDetail?.product_type ?? "1"
        let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_add_to_cart".localized
        let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
        addtoCartBtn.setTitle(title, for: .normal)
        if self.isComming == "1"{
            //self.lblAddToBag.attributedText = "app_pre_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.buttonTextColor)
            let product_type = productDetailsManger.productDetail?.product_type ?? "1"
            let defaultTitle = (product_type == "3") ?  "app_book_services".localized : "app_add_to_cart".localized
            let title = isAddNewProductInCart ? defaultTitle : "app_go_to_cart".localized
            addtoCartBtn.setTitle(title, for: .normal)
           // self.viewAddToBag.backgroundColor = UIColor.gray
            self.viewAddToBag.isUserInteractionEnabled = true
        }
    }
    
    private func _setupFavModule() {
        let singleProductDataModel = productDetailsManger.productDetail
        productDetailObj?.changeFavBtnIcon(liked: UserDeafultData.isWishlistEnable,is_in_any_wishlist: singleProductDataModel?.is_in_any_wishlist,ufp_id: singleProductDataModel?.ufp_id)
//        favBtnDelegate?.changeFavBtnIcon(liked: UserDeafultData.isWishlistEnable,is_in_any_wishlist: singleProductDataModel?.is_in_any_wishlist,ufp_id: singleProductDataModel?.ufp_id)
    }
    
    //MARK:- Button Press Actions
    @IBAction func cartBtnPress(_ sender: Any) {
//       self.tabBarController?.selectedIndex = 3
//       self.navigationController?.popToRootViewController(animated: false)
        let storyboard = AppStoryboard.Main.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
    }
    @IBAction func didPressNotifyBtnAct(_ sender: Any) {
        
        
        // Proceed with API call even if user is not logged in
        let storyboard = AppStoryboard.Product.instance
        let reportFormVC = storyboard.instantiateViewController(withIdentifier: "NotifyMeVC") as! NotifyMeVC
        
        // Get the selected product ID
        if let products = productDetailsManger.productDetail?.selprod_id {
            reportFormVC.spreportSelprodid = products
//            for product in products {
//                let selectedProductID = product.selprod_id
//                reportFormVC.spreportSelprodid = selectedProductID
//                break
//            }
        } else {
            print("Error: products array is nil or empty")
        }
        
        reportFormVC.productName = productName
        
        // Hit the API even if the user is not logged in
        //reportFormVC.isNotify(spno_email: UserDeafultData.userEmail ?? "", spno_phone: UserDeafultData.userPhone ?? "", spno_phone_dcode: UserDeafultData.dialCode ?? "", spno_selprod_id: reportFormVC.spreportSelprodid ?? "")
        
        // Present the NotifyMeVC
        reportFormVC.modalPresentationStyle = .overCurrentContext
        self.present(reportFormVC, animated: true, completion: nil)
    }
    
    @IBAction func searchButtonPress(_ sender: Any) {
        let storyboard = AppStoryboard.CategorySearch.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCategoryListVC") as! MainCategoryListVC
        mainCategoryVC.isComingFromMenuScreen = false
        mainCategoryVC.isComingFromSearchScreen = true
        mainCategoryVC.isComingFromHomeScreen = false
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
    }
    
    @IBAction func favBtnPress(_ sender: Any) {
        guard let singleProductDataModel = productDetailsManger.productDetail else { return }
        let productId = singleProductDataModel.selprod_id
        if UserDeafultData.loginToken == nil {
            presentLoginPage()
          //  currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }

        if UserDeafultData.isWishlistEnable == "1" {
            if singleProductDataModel.is_in_any_wishlist != "0" {
                let wishListModel = WishItemModel(wishListId: "", productId: productId, rowAction: 0)
                addRemoveWishListItem(item: wishListModel)
            } else {
                addProductToWishList(selproductId: productId, delegate: self)
            }
        } else {
            let rowAction = singleProductDataModel.ufp_id != "0" ? 0 : 1
            self.addRemovefavouriteItem(selproductId: productId, rowAction: rowAction)
        }
    }
    
    @IBAction func didPressBugsBtn(_ sender: Any) {
        if UserDeafultData.loginToken == nil {
            presentLoginPage()
            // currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        let storyboard = AppStoryboard.Product.instance
        let reportFormVC = storyboard.instantiateViewController(withIdentifier: "RepoertFormVC") as! RepoertFormVC
        if let products = viewModel.shopViewList?.products {
            for product in products {
                
                let selectedProductID = product.selprod_id
                reportFormVC.spreportSelprodid = selectedProductID
                break
            }
        } else {
            print("Error: products array is nil or empty")
        }
        reportFormVC.productName = productName
        
        
        self.present(reportFormVC, animated: true, completion: nil)
        
    }
    @IBAction func shareBtnPress(_ sender: Any) {
        guard let productUrl = productDetailsManger.productDetail?.productUrl else { return }
        if productUrl == "" {
            self.showToast(withMessage: "Product not Avliable for Sharing")
            return
        }
        Utils.showLoading(forTargetVC: self)
        let url = URL(string: productUrl)!
        ImageLoader.image(for: url) { image in
            Utils.hideLoading(forTargetVC: self)
            let appLink = self.productDetailsManger.productDetail?.productUrl
            let activityViewController = UIActivityViewController(activityItems: [image as Any,appLink as Any] , applicationActivities: nil)
            activityViewController.popoverPresentationController?.sourceView = self.shareICon
            self.present(activityViewController, animated: true, completion: nil)
        }
    }
    
    @IBAction func addtoCartBtn(_ sender: Any) {
        if isAddNewProductInCart {
            addCartApi(type: "0")
        } else {
            //            self.tabBarController?.selectedIndex = 3
            //            self.navigationController?.popToRootViewController(animated: false)
            let storyboard = AppStoryboard.Main.instance
            let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
            mainCategoryVC.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(mainCategoryVC, animated: true)
        }
        
    }
    
    @IBAction func buyNowBtnPress(_ sender: Any) {
        addCartApi(type: "1")
    }
  
    //MARK:- PanGesture Method
//    @objc private func viewDidDrag(_ sender: UIPanGestureRecognizer) {
//        //  _animateUP()
//        let translation = sender.translation(in: view)
//        if sender.state == .began  {
//            trayOriginalCenter = resizeView.center
//            startPosition = sender.location(in: self.view)
//            originalHeight = resizeViewHeight.constant
//            if originalHeight < bottomSafeArea {
//                visiualBlur.isHidden = true
//                pageController.isHidden = false
//                resizeViewHeight.constant = 250.0
//             //   navigationController?.navigationBar.alpha = 0
//             //   navigationController?.navigationBar.backgroundColor = .clear
//                return
//            }
//        }
//        if sender.state == .changed {
//            let endPosition = sender.location(in: self.view)
//            let difference = endPosition.y - startPosition.y
//            var newHeight = originalHeight - difference
//            print("New Height \(newHeight)")
//            let newCenter = CGPoint(x: trayOriginalCenter.x, y: trayOriginalCenter.y + translation.y)
//            let maxY = trayDown.y
//            let minY = trayUp.y
//            //current Y postion
//            let currentY = newCenter.y
//
//            let alpha = (currentY - minY) / (maxY - minY)
////            print("alpha--\(alpha)")
//            visiualBlur.isHidden = false
//            visiualBlur.alpha = abs(alpha)
//            print(abs(alpha))
////            backBtn.isHidden = abs(alpha) >= 0.2 ? true : false
////            btnCartIcon.isHidden = abs(alpha) >= 0.2 ? true : false
////           // navigationController?.navigationBar.alpha = abs(alpha)
// //           navigationController?.navigationBar.backgroundColor = .appThemeNavigationColor
//           // self.navigationController?.navigationBar.isTranslucent = false
//
//            if view.bounds.height - newHeight < (topSafeArea + bottomSafeArea) {
//                newHeight = view.bounds.height - (topSafeArea + bottomSafeArea)
//            } else if newHeight < 250.0 {
//                visiualBlur.isHidden = true
//                pageController.isHidden = false
// //               navigationController?.navigationBar.alpha = 0
//                resizeViewHeight.constant = 250.0
////                backBtn.isHidden =  false
////                btnCartIcon.isHidden = false
////                navigationController?.navigationBar.backgroundColor = .clear
//                return
//            }
//            pageController.isHidden = true
//            resizeViewHeight.constant = newHeight
//        }
//
//        if sender.state == .ended || sender.state == .cancelled {
//            //Do Something if interested when dragging ended.
//        }
//    }
    
//    fileprivate func _animateUP() {
//        UIView.animate(withDuration: 0.3, animations: { () -> Void in
//            let newHeight = self.view.bounds.height - (self.topSafeArea + self.bottomSafeArea)
//            self.visiualBlur.isHidden = true
//            self.pageController.isHidden = false
//            self.navigationController?.navigationBar.alpha = 1
//            self.resizeViewHeight.constant = newHeight
//        })
//    }
}

extension NewProductDetailPageVC: AddItemtoWishListDelegate {
    func addItemtoWishList(addProductInNewWishList selproductId: String) {
          openAddNewWishListPage(delegate: self)
    }
    
    func addItemtoWishList(additemSucessfully item: MainWishListCellViewModel, selproductId: String?) {
        guard let singleProductDataModel = productDetailsManger.productDetail else { return }
        let wishListId = item.wishListId
        let rowAction = singleProductDataModel.is_in_any_wishlist != "0" ? 0 : 1
        let wishListModel = WishItemModel(wishListId: wishListId, productId: selproductId ?? "", rowAction: rowAction)
        self.homeProductModel?.isWishList = wishListId
        addRemoveWishListItem(item: wishListModel)
        
    }
    
    func addRemoveWishListItem(item: WishItemModel) {
        Utils.showLoading()
        self.wishListManagr.wishListToggleItem(item: item) { (sucess) in
            Utils.hideLoading()
            if sucess {
                guard let singleProductDataModel = self.productDetailsManger.productDetail else { return }
                let changeValue = singleProductDataModel.is_in_any_wishlist == "0" ? "1" : "0"
                let wishListId = item.rowAction == 0 ? nil : item.wishListId
                self.productDetailsManger.productDetail?.uwlp_uwlist_id = wishListId
                self.productDetailsManger.productDetail?.is_in_any_wishlist = changeValue
                self.favIcon.image =  singleProductDataModel.is_in_any_wishlist == "0"  ? UIImage(named: "product_fav"): UIImage(named: "new_remove_fav")//add_fav
                
                self._setupFavModule()
                self.homeProductModel?.isWishList = changeValue
                self.delegate?.refreshWishlistView()
            }
        }
    }
    
    func addRemovefavouriteItem(selproductId: String, rowAction: Int) {
        Utils.showLoading()
        self.wishListManagr.FavouriteToggleItem(rowAction: rowAction, selproductId: selproductId) { (sucess) in
            Utils.hideLoading()
            if sucess {
                let image = rowAction == 1 ? UIImage(named: "new_remove_fav") : UIImage(named: "product_fav")
                self.favIcon.image = image
                let favId = rowAction == 1 ? "1"  :  "0"
                self.productDetailsManger.productDetail?.ufp_id = favId
                self.homeProductModel?.favouriteId = favId
                self._setupFavModule()
                self.delegate?.refreshWishlistView()
            }
        }
    }
}


extension NewProductDetailPageVC: AddNewWishListViewControllerDelegate {
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
         guard let singleProductDataModel = self.productDetailsManger.productDetail else { return }

          Utils.showLoading()
        self.wishListManagr.createNewWishList(selproductId: singleProductDataModel.selprod_id, title: wishListName) { (wishListId, sucess) in
            Utils.hideLoading()
            if sucess {
                guard let singleProductDataModel = self.productDetailsManger.productDetail else { return }
                let changeValue = singleProductDataModel.is_in_any_wishlist == "0" ? "1" : "0"
                self.productDetailsManger.productDetail?.uwlp_uwlist_id = wishListId
                self.productDetailsManger.productDetail?.is_in_any_wishlist = changeValue
                self.homeProductModel?.isWishList = changeValue
                self.favIcon.image =  singleProductDataModel.is_in_any_wishlist == "0"  ? UIImage(named: "product_fav"): UIImage(named: "new_remove_fav")
                
                self._setupFavModule()
                self.delegate?.refreshWishlistView()
            }
        }
    }
}

//MARK:- Protocol Delegate Methods

extension NewProductDetailPageVC : AddAddonsCellDelegate {
    func seletedAddons(_cell: ProductAddoncesCell, didSelectOptionWithID addonsData: [WishListProductsModel]) {
        let setProductDetailObj : ProductDetailsViewController = self.children[0] as! ProductDetailsViewController
        setProductDetailObj.productDetailsTblView.reloadData()
        seletdAddonProducts = [:]
        addonsData.forEach { addon in
            if addon.isSeletedItem == true, let sellproductQty = addon.selprod_min_order_qty {
                seletdAddonProducts["\(addon.selprod_id)"] = sellproductQty
            }
        }
    }
}

extension NewProductDetailPageVC : selectedOptionCellDelegate {
    func selectedProductOption(pageCount: Int) {
        
    }
    
    func selectedProductOption(_cell: ProductOptionTblViewCell, selectdOption OptionId: String) {
        self.productDetailsApi(productID: OptionId, isSeeOverlayTutorial: true, isAddNewProductInCart: true, page: pageCount, complition: nil)
    }
}

////MARK:- CollectionView Delegate Method
//
//extension NewProductDetailPageVC : UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
//
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        let width = collectionView.frame.size.width
//        return CGSize(width: width, height: collectionView.frame.size.height)
//    }
//
//}

//MARK:- CollectionView DataSouce Methods

//extension NewProductDetailPageVC : UICollectionViewDataSource {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        if  headerImageArray.count != 0 {
//            lblNoData.text = ""
//        } else {
//            lblNoData.text = "app_no_image_found"
//        }
//        return headerImageArray.count
//    }
//
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductImgCollectionCell", for: indexPath) as! ProductImgCollectionCell
//
//        if let url = URL(string: headerImageArray[indexPath.row].product_image_url ?? "") {
//            cell.productImages.sd_imageIndicator = SDWebImageActivityIndicator.gray
//            cell.productImages.sd_setImage(with: url, placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
//        }
//
//        if  headerImageArray[indexPath.row].isYouTubeLinkAvliable {
//            cell.youTubeIcon.isHidden = false
//        } else {
//            cell.youTubeIcon.isHidden = true
//        }
//        return cell
//    }
//
//    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
//        pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
//    }
//
//    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
//        pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
//    }
//
//
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//
//        if headerImageArray[indexPath.item].isYouTubeLinkAvliable {
//            UIApplication.shared.open(URL(string: headerImageArray[indexPath.item].youTubeLink ?? "")!, options: [:])
//        } else {
//            let storyboard = AppStoryboard.OldProductDetailPage.instance
//            let detailVC = storyboard.instantiateViewController(withIdentifier: "SeeProductImagesVC") as! SeeProductImagesVC
//            detailVC.productImgArr = headerImageArray
//            detailVC.productname = productDetailsManger.productDetailsData?.product?.data?.selprod_title ?? ""
//            detailVC.hidesBottomBarWhenPushed = true
//            detailVC.modalTransitionStyle = .crossDissolve
//            detailVC.modalPresentationStyle = .overFullScreen
//            self.navigationController?.present(detailVC, animated: true, completion: nil)
//        }
//    }
//}


//MARK Options Delegate

extension NewProductDetailPageVC: SelectedProductOptionsDelegate {
    func seletedOptions(seletedOptions: Values?) {
        guard let id = seletedOptions?.optionUrlValue else { return }
        productDetailsApi(productID: id, isSeeOverlayTutorial: false, isAddNewProductInCart: true, page: pageCount, complition: nil)
    }
    
    
}

//MARK:- API Methods

extension NewProductDetailPageVC {
    
    func productDetailsApi(productID : String,isSeeOverlayTutorial : Bool, isAddNewProductInCart: Bool,page:Int,complition:(()->Void)?){
        if page < 2{
            Utils.showLoading(forTargetVC: self)
            self.seletdAddonProducts = [:]
            self.productDetailsManger.buyTogether?.removeAll()
        }
        productDetailsManger.productModelData = nil
        
        productDetailsManger.productDetail(productId: productID, page: page){ (success, message, error) in
            self.productName = self.productDetailsManger.productDetail?.product_name ?? ""
            self.isComming = self.productDetailsManger.productDetail?.isComingsoon ?? ""
            self.reportData = self.productDetailsManger.productDetail?.reportProduct ?? ""
            
            if self.isComming == "1" {
//                self.viewFav.isHidden = false
                self.notifymeView.isHidden = false
                //self.lblHeaderTop.text = NSLocalizedString("app_coming_soon", comment: "")  // Set header text to "Coming Soon"
                self.addtoCartBtn.isEnabled = false
            }else {
              
//                self.viewFav.isHidden = false
                self.lblHeaderTop.text = ""
                self.addtoCartBtn.isEnabled = true
                self.notifymeView.isHidden = true
            }
            if self.reportData == "1"  {
//                self.bugsView.isHidden = true
            }else {
//                self.bugsView.isHidden = false
            }
//            if let reportData = viewModel.wishListResponse?.products {
//                for product in reportData {
//                    if product.reportProduct == "1" {
//                        // Hide bugsView if reportProduct is "1"
//                        bugsView.isHidden = true
//                    } else {
//                        // Show bugsView otherwise
//                        bugsView.isHidden = false
//                    }
//                }
//            } else {
//                // Handle the case where reportData is nil
//               // bugsView.isHidden = false // Default behavior
//            }
            
            if page < 2{
                Utils.hideLoading(forTargetVC: self)
                self.isAddNewProductInCart = true
            }
            if error == nil {
                if success {
                    //self.isAddNewProductInCart = isAddNewProductInCart
                     //setupThumbView()
                   // self.productImgCollectionView.reloadData()
                    let productDetail = self.productDetailsManger.productModelData?.data?.filter({$0.type == "1" })
                    if productDetail?.count ?? 0 > 0{
                        self.navigationItem.title = productDetail?[0].content?.procuctDetail?.selprod_title ?? ""
                    }
                    if page == 1{
                        if let cartSellerId = self.productDetailsManger.productModelData?.cartSellerId{
                            self.cartSellerID = cartSellerId
                        }
                    }
                    let addonsData = self.productDetailsManger.buyTogether
                    addonsData?.forEach { addon in
                        if addon.isSeletedItem == true, let sellproductQty = addon.selprod_min_order_qty {
                            self.seletdAddonProducts["\(addon.selprod_id)"] = sellproductQty
                        }
                    }
                    self._setupUI(isScrollToBottom: false)
                    self._setupFavModule()
                    
                    self.setUpTopBar(productName: self.productDetailsManger.productDetail?.selprod_title ?? "")
                } else {
                    self.showAlertWithOkCompliton(message: message) {
                        self.navigationController?.popViewController(animated: true)
                    }
                    //self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009 {
                }
            }
            complition?()
        }
        
        
//        func setupThumbView() {
//            headerImageArray = []
//            for item in productDetailsManger.productModelData?.data ?? []{
//                if let productImages = item.content?.productImagesArr as?[ProductImagesArr]{
//                    headerImageArray = productImages
//                    break
//                }
//            }
//            if productDetailsManger.productDetail?.youtubeUrlThumbnail != "" {
//                var videoImage = ProductImagesArr()
//                videoImage.isYouTubeLinkAvliable = true
//                videoImage.youTubeLink = productDetailsManger.productDetail?.product_youtube_video
//                videoImage.product_image_url = productDetailsManger.productDetail?.youtubeUrlThumbnail
//                headerImageArray.append(videoImage)
//            }
//            pageController.numberOfPages = headerImageArray.count
//            pageController.hidesForSinglePage = true
//            self.productImgCollectionView.reloadData()
//
//        }
       
        
    }
    
    //ADD to CART API
    
    func addCartApi(type : String){
        if let isSingleCart = UserDefaults.isSingleVender{
            if !isSingleCart {
                self.addToCart(type: type)
                return
            }
        }
        guard let cartSellerId = self.cartSellerID else{
           // self.addToCart(type: type)
            return
        }
        guard let totalCartCount = self.productDetailsManger.productModelData?.cartItemsCount else{
            self.addToCart(type: type)
            return
        }
        if cartSellerId == "0" || cartSellerId == productDetailsManger.productDetail?.selprod_user_id || (totalCartCount.toInt ?? 0) == 0 {
            self.addToCart(type: type)
        }else{
            self.showAlertWithOkCancelCompliton(message: "app_cart_existing".localized) {
                self.addToCart(type: type)
            }
        }
    }
    
    func addToCart(type : String){
        guard let productId = productDetailsManger.productDetail?.selprod_id else { return }
        guard let buyMinQuanity = productDetailsManger.productDetail?.selprod_min_order_qty?.toInt else { return }
        let addonsStr = seletdAddonProducts.prettyPrintedJSON ?? ""
        Utils.showLoading(forTargetVC: self)
        viewModel.addtoCart(selprod_id: productId.toInt ?? 0, quantity: buyMinQuanity,addons: addonsStr){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success {
                    self.isAddNewProductInCart = false
                    if type == "0"{
                        currentViewController?.showToast(withMessage: message ?? "")
                    } else {
//                        self.tabBarController?.selectedIndex = 3
//                        self.navigationController?.popToRootViewController(animated: false)
                        let storyboard = AppStoryboard.Main.instance
                                let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
                                mainCategoryVC.hidesBottomBarWhenPushed = true
                                self.navigationController?.pushViewController(mainCategoryVC, animated: true)
                    }
                    self.setupAddtoBagView()
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009 {
                }
            }
        }
    }
        
        //MARK:- Fav Module API
        
        func addRemoveWishListApi(productID : String, action : String){
            viewModel.addRemoveWishList(productId: productID, rowAction: action){ (success, message, error) in
                if error == nil{
                    if success {
                    } else {
                    }
                } else {
                    if error?.code == -1009 {
                    }
                }
            }
        }
        
        func addRemoveFavouriteApi(productID : String,action : String){
            viewModel.addRemoveFavourite(ProductId: productID, rowAction: action){ (success, message, error) in
                if error == nil{
                    if success{
                        // self.productsCollectionView.reloadData()
                    } else {
                    }
                } else {
                    if error?.code == -1009{
                    }
                    //self.showAlert(message: error?.domain)
                }
            }
         }
     }


extension UIDevice {
    var hasNotch: Bool {
        var bottom: CGFloat = 0.0
        if #available(iOS 11.0, *) {
            bottom = UIApplication.shared.windows.filter {$0.isKeyWindow}.first?.safeAreaInsets.bottom ?? 0
        }
        return bottom > 0
    }
}

class ImageLoader {

  private static let cache = NSCache<NSString, NSData>()

  class func image(for url: URL, completionHandler: @escaping(_ image: UIImage?) -> ()) {

    DispatchQueue.global(qos: DispatchQoS.QoSClass.background).async {

      if let data = self.cache.object(forKey: url.absoluteString as NSString) {
        DispatchQueue.main.async { completionHandler(UIImage(data: data as Data)) }
        return
      }
       guard let data = NSData(contentsOf: url) else {
        DispatchQueue.main.async { completionHandler(nil) }
        return
      }
      self.cache.setObject(data, forKey: url.absoluteString as NSString)
      DispatchQueue.main.async { completionHandler(UIImage(data: data as Data)) }
    }
  }

}
extension NewProductDetailPageVC:ReloadWithValuesDelegates{
    func willReloadProductShop(productId: String?, complition: (() -> Void)?) {
        self.productDetailsApi(productID: productId ?? "", isSeeOverlayTutorial: true, isAddNewProductInCart: true, page: 1) {
            DispatchQueue.main.async{
                self.productDetailObj?.isScrollToBottom = false
                self.productDetailObj?.isFromUpdatePorduct = true
                self.productDetailObj?.fetchDatModel()
                complition?()
            }
        }
    }
    
    func willReloadProductOption(optionUrlValue: String?, complition: (() -> Void)?) {
        self.productDetailsApi(productID: optionUrlValue ?? "", isSeeOverlayTutorial: true, isAddNewProductInCart: true, page: 1) {
            DispatchQueue.main.async{
                complition?()
            }
        }
    }
}
