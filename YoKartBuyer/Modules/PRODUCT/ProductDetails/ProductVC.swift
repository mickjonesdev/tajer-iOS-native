//
//  ProductVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/13/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import FirebaseAnalytics
import Alamofire

enum ProductViewCellType: Int {
    case productDetails = 0
    case colorDetails
    case services
    case couponsDisciount
    case reviewDetails
    case specification
    case shopDetail
    case AddonsProduct
    case smillarProduct
    case recommened
    case recentView
}

//Mark:-  Model for TabLayoutData

struct TablayoutModel {
    var tabname : String?
    var tabindex : Int?
}

private var xoStickyHeaderKey: UInt8 = 0
extension UIScrollView {
    
    public var stickyHeader: StickyHeader! {
        
        get {
            var header = objc_getAssociatedObject(self, &xoStickyHeaderKey) as? StickyHeader
            
            if header == nil {
                header = StickyHeader()
                header!.scrollView = self
                objc_setAssociatedObject(self, &xoStickyHeaderKey, header, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            }
            return header!
        }
    }
}

class ProductVC: BaseVC {
     private lazy var viewModel: YKProductDetailsManger = {
        return YKProductDetailsManger()
   }()
    
     private lazy var cartviewModel: PostVM = {
           return PostVM()
       }()
    
    //MARK:- IBOutlets
    @IBOutlet weak var buttonHeight: NSLayoutConstraint!
    @IBOutlet weak var topView: UIView!
   // @IBOutlet weak var productDetailsTblView: UITableView!
    @IBOutlet weak var productDetailsTblView: MyOwnTableView!
    @IBOutlet weak var tablayoutCollectionView: UICollectionView!
    @IBOutlet weak var addtoCartBtn: UIButton!
    @IBOutlet weak var buyNowBtn: UIButton!
    @IBOutlet weak var buttonStackVuiew: UIStackView!
    

    
    //MARK:- Variabls
    var tablayoutData = [String]()
    var productID = ""
    var productName = ""
    var tabLayout = [TablayoutModel]()
    var selectedIndex = 0
    var seletdAddons : Dictionary<String,String> = [:]
    var cellTypes: [ProductViewCellType] = []
    var collectionType : [ProductViewCellType] = []
    
    var isExpand = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupView()
        _setNavigationbarButton()
        productDetailsApi(productID: productID, isSeeOverlayTutorial: true)
     }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
    }
    
    
    //MARK:- setup Sticky View
     func stickyHeaderView(){
        topView.isHidden = true
      //  let headerView = MyHeaderView(products: viewModel.productDetailsData?.productImagesArr ?? [])
        let headerView = MyHeaderView(products: viewModel.productDetailsData?.productImagesArr ?? [], videothumbPath: viewModel.productDetailsData?.product?.data?.youtubeUrlThumbnail, videoLink: viewModel.productDetailsData?.product?.data?.product_youtube_video)
        headerView.seeImageDelegate = self
        productDetailsTblView.stickyHeader.view = headerView
        productDetailsTblView.stickyHeader.height = 400
        productDetailsTblView.stickyHeader.minimumHeight = 54
        // tablayoutCollectionView.isHidden = true
        tablayoutCollectionView.frame = CGRect(x: 0, y: 0, width: headerView.frame.width, height: headerView.frame.height)
        tablayoutCollectionView.backgroundColor = .white
        topView.alpha = 0
        productDetailsTblView.stickyHeader.view = topView
        headerView.reloadView()
    }
    
    private  func _setNavigationbarButton() {
        let button = UIButton(type: .custom)
        button.setImage(UIImage (named: "white_search"), for: .normal)
        button.frame = CGRect(x: 0.0, y: 0.0, width: 35.0, height: 35.0)
        let barButtonItem = UIBarButtonItem(customView: button)
        button.addTarget(self, action: #selector(self.searchBtnpres(_:)), for: .touchUpInside)
        let button2 = UIButton(type: .custom)
        button2.setImage(UIImage (named: "cart_grey"), for: .normal)
        button2.frame = CGRect(x: 0.0, y: 0.0, width: 35.0, height: 35.0)
        button2.tintColor = UIColor.buttonTextColor
        button2.addTarget(self, action: #selector(self.cartBtnPress(_:)), for: .touchUpInside)
        let barButtonItem2 = UIBarButtonItem(customView: button2)
        self.navigationItem.rightBarButtonItems = [barButtonItem, barButtonItem2]
     }
    
    @objc func searchBtnpres(_ sender: Any) {
        let storyboard = AppStoryboard.CategorySearch.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCategoryListVC") as! MainCategoryListVC
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
      }
    
    @objc func cartBtnPress(_ sender: Any) {
         self.tabBarController?.selectedIndex = 2
        self.navigationController?.popToRootViewController(animated: false)
     }
    
   
    private func _setupView(){
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        addtoCartBtn.backgroundColor = UIColor.buttonbagroundColor.withAlphaComponent(0.2)
        addtoCartBtn.setTitleColor(UIColor.appThemeNavigationColor, for: .normal)
        buyNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        buyNowBtn.backgroundColor = UIColor.buttonbagroundColor
        addtoCartBtn.setTitle("app_add_to_cart".localized, for: .normal)
        buyNowBtn.setTitle("app_buy_now".localized, for: .normal)
        navigationItem.title = productName
    }
    
    @IBAction func addtoCartBtnActn(_ sender: Any) {
        addCartApi(type: "0")
    }
    
    @IBAction func buyNowBtn(_ sender: Any) {
        addCartApi(type: "1")
    }
    
    
}

//MARK:- Collection View Methods for Tablayout

extension ProductVC : UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return collectionType.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "paginingCell", for: indexPath) as! paginingCell
        if indexPath.item == selectedIndex {
            cell.seletedview.backgroundColor = UIColor.appThemeNavigationColor
        }
        else{
            cell.seletedview.backgroundColor = UIColor.white
        }
        cell.typeLblTxt.text = tablayoutData[indexPath.item]
        
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedIndex = indexPath.item
        tablayoutCollectionView.reloadData()
        let cellIndex = collectionType[indexPath.item]
        if let section = cellTypes.firstIndex(of: cellIndex) {
            let sectionRect = productDetailsTblView.rect(forSection: section)
            productDetailsTblView.scrollRectToVisible(sectionRect, animated: true)
        }
      }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 135, height: 44)
    }
    
    
}


//MARK:- Table View Methods

extension ProductVC : UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return cellTypes.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellType = cellTypes[indexPath.section]
        
        switch cellType {
        
        case .productDetails:
            tableView.register(UINib.init(nibName: "DetailCellXib", bundle: nil), forCellReuseIdentifier: "DetailCellXib")
            let cell = tableView.dequeueReusableCell(withIdentifier: "DetailCellXib", for: indexPath) as! DetailCellXib
            cell.productDetails(productDetails: viewModel.productDetailsData?.product, currencSymbol: viewModel.productDetailsData?.currencySymbol ?? "",isDescExpand : isExpand)
            cell.delegate = self
            cell.reloadDelegate = self
            cell.productReviewDelegate = self
            cell.selectionStyle = .none
            return cell
        
        case .couponsDisciount:
            let cell = tableView.dequeueReusableCell(withIdentifier: "couponsDiscountCell", for: indexPath) as! couponsDiscountCell
            cell.setCouponsData(couponsData: viewModel.productDetailsData?.volumeDiscountRows)
            cell.selectionStyle = .none
            return cell
        
        case .colorDetails:
            let cell = tableView.dequeueReusableCell(withIdentifier: "colordetailCell", for: indexPath) as! ProductMoreOptionsCell
            cell.delegate = self
            cell.setupOptionsData(options: viewModel.productDetailsData?.optionRows ?? [])
            cell.selectionStyle = .none
            return cell
       
        case .reviewDetails:
            let cell = tableView.dequeueReusableCell(withIdentifier: "reviewCell", for: indexPath) as! reviewCell
            cell.selectionStyle = .none
            return cell
       
        case .specification:
            let cell = tableView.dequeueReusableCell(withIdentifier: "specificationCelllxib", for: indexPath) as! specificationCelllxib
            cell.setspecficationUI(specficationData: viewModel.productDetailsData?.productSpecifications)
            cell.selectionStyle = .none
            return cell
            
        case .shopDetail:
            let cell = tableView.dequeueReusableCell(withIdentifier: "sellerInfo", for: indexPath) as! sellerInfo
            cell.setupSellerOptions(sellerData: viewModel.productDetailsData?.shop, moreSellerOptions: viewModel.productDetailsData?.product?.data?.moreSellersArr ?? [])
            cell.askQusDelegate = self
            cell.shopDelegate = self
            cell.sellerListDelegate = self
            cell.selectionStyle = .none
            return cell
            
        case .AddonsProduct:
            let cell = tableView.dequeueReusableCell(withIdentifier: "togetherProductCell", for: indexPath) as! togetherProductCell
            cell.addonDelegates = self
            cell.addonsDetailsDelegate = self
            cell.addonsData(addonsData: viewModel.productDetailsData?.buyTogether,currencySymbol: viewModel.productDetailsData?.currencySymbol ?? "")
            cell.addonProductsTblView.reloadData()
            cell.selectionStyle = .none
            return cell
        
        case .smillarProduct:
            let cell = tableView.dequeueReusableCell(withIdentifier: "smililarProductCell", for: indexPath) as! smililarProductCell
            cell.detailDelegate = self
            cell.currencycode = viewModel.productDetailsData?.currencySymbol ?? ""
            cell.setupSimilarview(similarData: viewModel.productDetailsData?.relatedProducts)
            cell.selectionStyle = .none
            return cell
        
        case .recommened:
            let cell = tableView.dequeueReusableCell(withIdentifier: "recommendedCellXib", for: indexPath) as! recommendedCellXib
            cell.recommendedDelegate = self
            cell.currencycode = viewModel.productDetailsData?.currencySymbol ?? ""
            cell.setupRecommendView(recommendedData: viewModel.productDetailsData?.recommendedProducts)
            cell.selectionStyle = .none
            return cell
        
        case .recentView:
            let cell = tableView.dequeueReusableCell(withIdentifier: "recentViewcell", for: indexPath) as! recentViewcell
            cell.selectionStyle = .none
            return cell
       
        case .services:
            let cell = tableView.dequeueReusableCell(withIdentifier: "serviceCell", for: indexPath) as! serviceCell
            cell.productService(productPolicy: viewModel.productDetailsData?.product?.data?.productPolicies ?? [])
            cell.selectionStyle = .none
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        let cellType = cellTypes[indexPath.section]
        switch cellType {
            
        case .productDetails:
            let originalHeightOfTxt = (viewModel.productDetailsData?.product?.data?.product_description?.count ?? 0)
           // return CGFloat(originalHeightOfTxt)
             return UITableView.automaticDimension
        case .couponsDisciount:
            return 80
        case .colorDetails:
            let height = (viewModel.productDetailsData?.optionRows?.count ?? 0) * 85
            return CGFloat(height + 5)
            
        case .reviewDetails:
            return 45
            
        case .shopDetail:
            return 105
            
        case .specification:
            let height = UITableView.automaticDimension
            return height
            
        //Mathmatically Caluculation for Height
        case .AddonsProduct:
            let height = (viewModel.productDetailsData?.buyTogether?.data?.count ?? 0) * 112
            return CGFloat(height + 30)
            
            
        //Mathmatically Caluculation for Height
        case .smillarProduct:
            var height = 0
            let relatedProductcount = viewModel.productDetailsData?.relatedProducts?.data?.count ?? 0
            if  (relatedProductcount % 2 == 0){
                height = relatedProductcount / 2
            } else {
                height = relatedProductcount / 2 + 1
            }
            height = (height * 230) + 40
            return CGFloat(height)
            
        case .recommened:
            var height = 0
            let relatedProductcount = viewModel.productDetailsData?.recommendedProducts?.data?.count ?? 0
            if  (relatedProductcount % 2 == 0){
                height = relatedProductcount / 2
                
            } else {
                height = relatedProductcount / 2 + 1
            }
            height = (height * 230) + 40
            return CGFloat(height)
            
        case .recentView:
            return 280
            
        case .services:
            let height = (viewModel.productDetailsData?.product?.data?.productPolicies?.count ?? 0) * 30
            return CGFloat(height + 40)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let cellType = cellTypes[indexPath.section]
        switch cellType {
            
        case .productDetails:
            let originalHeightOfTxt = (viewModel.productDetailsData?.product?.data?.product_description?.count ?? 0)
            //return CGFloat(originalHeightOfTxt)
            return UITableView.automaticDimension
        case .couponsDisciount:
            return 80
        case .colorDetails:
            let height = (viewModel.productDetailsData?.optionRows?.count ?? 0) * 85 
            return CGFloat(height + 5)
        
        case .reviewDetails:
            return 45
        
        case .shopDetail:
            return 105
        
        case .specification:
            //let height = UITableView.automaticDimension
            return UITableView.automaticDimension //CGFloat(height + 50)
         
        //Mathmatically Caluculation for Height
        case .AddonsProduct:
            let height = (viewModel.productDetailsData?.buyTogether?.data?.count ?? 0) * 112
            return CGFloat(height + 30)
            
        
        //Mathmatically Caluculation for Height
          case .smillarProduct:
            var height = 0
            let relatedProductcount = viewModel.productDetailsData?.relatedProducts?.data?.count ?? 0
            if  (relatedProductcount % 2 == 0){
                height = relatedProductcount / 2
            } else {
                height = relatedProductcount / 2 + 1
            }
            height = (height * 230) + 40
            return CGFloat(height)
            
        case .recommened:
            var height = 0
            let relatedProductcount = viewModel.productDetailsData?.recommendedProducts?.data?.count ?? 0
            if  (relatedProductcount % 2 == 0){
                height = relatedProductcount / 2
                
            } else {
                height = relatedProductcount / 2 + 1
            }
            height = (height * 230) + 40
            return CGFloat(height)
            
        case .recentView:
            return 280
            
        case .services:
            let height = (viewModel.productDetailsData?.product?.data?.productPolicies?.count ?? 0) * 30
            return CGFloat(height + 40)
        }
    }
    
    
           
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offset = scrollView.contentOffset.y
        let changeStartOffset: CGFloat = -180
        let changeSpeed: CGFloat = 100
        print(offset)
        tablayoutCollectionView.alpha = 1
        tablayoutCollectionView.alpha = min(1.0, (offset - changeStartOffset) / changeSpeed)
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let cellType = cellTypes[indexPath.section]
        switch cellType {
        case .productDetails: break
            
        case .couponsDisciount: break
            
        case .colorDetails: break
            
            
        case .reviewDetails: break
            
        case .shopDetail: break
            
        case .specification: break
            
        case .AddonsProduct: break
            
        case .smillarProduct: break
            
        case .recommened: break
            
        case .recentView: break
            
        case .services: break
            
        }
    }
    
}


//MARK:- Prase DataModel for Different Cell

extension ProductVC {
    func fetchData() {
        let productData = viewModel.productDetailsData
        self.cellTypes = []
        self.collectionType = []
        
        //Product Details
        if productData?.product?.data != nil {
            self.cellTypes.append(.productDetails)
            tabLayout.append(TablayoutModel.init(tabname: productData?.product?.title ?? "", tabindex: 0))
            self.tablayoutData.append(productData?.product?.title ?? "")
            self.collectionType.append(.productDetails)
        }
        
        //Product Color and Size Data
        if productData?.optionRows?.count != 0 {
            self.cellTypes.append(.colorDetails)
            self.tablayoutData.append("app_options".localized)
            tabLayout.append(TablayoutModel.init(tabname: productData?.optionRows?.first?.option_name ?? "", tabindex: 3))
            self.collectionType.append(.colorDetails)
        }
        
        if productData?.product?.data?.productPolicies?.count != nil{
            self.cellTypes.append(.services)
            tabLayout.append(TablayoutModel.init(tabname: productData?.product?.data?.selprod_return_policies?.ppoint_title, tabindex: 2))
             self.tablayoutData.append("app_services".localized)
            self.collectionType.append(.services)
        }
        
        //Product Coupons Data
        if productData?.volumeDiscountRows?.count != 0 {
            self.cellTypes.append(.couponsDisciount)
            self.tablayoutData.append("app_volume_discount".localized)
            tabLayout.append(TablayoutModel.init(tabname: productData?.volumeDiscountRows?.first?.voldiscount_percentage ?? "", tabindex: 2))
            self.collectionType.append(.couponsDisciount)
        }
        
        
        //Specification List
        if productData?.productSpecifications?.data?.count != 0 {
            self.cellTypes.append(.specification)
            self.tablayoutData.append(productData?.productSpecifications?.title ?? "")
            tabLayout.append(TablayoutModel.init(tabname: productData?.productSpecifications?.title ?? "", tabindex: 4))
            self.collectionType.append(.specification)
        }
        
        //Shop
        
        if productData?.shop?.shop_name != nil {
            self.cellTypes.append(.shopDetail)
            tabLayout.append(TablayoutModel.init(tabname: productData?.shop?.shop_name ?? "", tabindex: 4))
            self.tablayoutData.append(productData?.shop?.shop_name ?? "")
            self.collectionType.append(.shopDetail)
        }
        
        //Buytogether List
        if productData?.buyTogether?.data?.count != 0 {
            self.cellTypes.append(.AddonsProduct)
            self.tablayoutData.append(productData?.buyTogether?.title ?? "")
            tabLayout.append(TablayoutModel.init(tabname: productData?.buyTogether?.title ?? "", tabindex: 5))
            self.collectionType.append(.AddonsProduct)
        }
        
        //Similar List
        if productData?.relatedProducts?.data?.count != 0 {
            self.cellTypes.append(.smillarProduct)
            self.tablayoutData.append(productData?.relatedProducts?.title ?? "")
            tabLayout.append(TablayoutModel.init(tabname: productData?.relatedProducts?.title ?? "", tabindex: 6))
            self.collectionType.append(.smillarProduct)
        }
        
        //Recomended Products
        if productData?.recommendedProducts?.data?.count != 0 {
            self.cellTypes.append(.recommened)
            self.collectionType.append(.recommened)
            self.tablayoutData.append(productData?.recommendedProducts?.title ?? "")
            tabLayout.append(TablayoutModel.init(tabname: productData?.recommendedProducts?.title ?? "", tabindex: 7))
        }
        if productData?.product?.data?.selprod_stock == "0"{
            buttonStackVuiew.isHidden = true
            buttonHeight.constant = 0
        } else {
             buttonStackVuiew.isHidden = false
             buttonHeight.constant = 45
        }
        self.productDetailsTblView.reloadData()
        self.tablayoutCollectionView.reloadData()
        DispatchQueue.main.asyncAfter(deadline: .now()+1) {
            self.productDetailsTblView.reloadData()
        }
        self.stickyHeaderView()
        
    }
}


//MARK:- Protocol Delegate Method

extension ProductVC : SeletedOptionTVCellDelegate {
    func seltedOption(_ cell: FilterOptionTVCell, seletdOption optionID: Int) {
        productDetailsApi(productID : optionID.toString, isSeeOverlayTutorial: false)
    }
 }


extension ProductVC : ShareProductLinkDelegate {
    func productLink(_ cell: DetailCellXib, productLink: String) {
        let productImg = viewModel.productDetailsData?.socialShareContent?.image ?? ""
        Utils.showLoading(forTargetVC: self)
        let url = URL(string: productImg)!
        ImageLoader.image(for: url) { image in
            Utils.hideLoading(forTargetVC: self)
         let imageDa = image
            let Applink = self.viewModel.productDetailsData?.product?.data?.productUrl
            let activityViewController = UIActivityViewController(activityItems: [imageDa as Any,Applink as Any] , applicationActivities: nil)
            activityViewController.popoverPresentationController?.sourceView = self.buttonStackVuiew
            // activityViewController.popoverPresentationController?.sourceView = self.view
           // activityViewController.popoverPresentationController?.sourceRect =
            self.present(activityViewController, animated: true, completion: nil)
       }
        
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

//MARK:- Protocol Delegate Methods

 extension ProductVC : AddaddonsTVCellDelegate {
    func seletedAddonProducts(_ cell: togetherProductCell, didSelectOptionWithID addonsArray: [WishListProductsModel]) {
        seletdAddons = [:]
        addonsArray.forEach { addon  in
            if addon.isSeletedItem == true, let quantity = addon.selprod_min_order_qty {
                seletdAddons["\(addon.selprod_id)"] = quantity
            }
        }
     }
  }


extension ProductVC : showAddonsDetailsCellDelegate {
    func showAddonsDetailsdata(_ cell: togetherProductCell, didSelectOptionWithID addonsDetails: WishListProductsModel) {
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "ProductVC") as! ProductVC
        detailVC.productID = addonsDetails.selprod_id
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.productName = addonsDetails.selprod_title ?? ""
        self.navigationController?.pushViewController(detailVC, animated: true)
    }
 }

extension ProductVC : SmilliarProductDetailsTVCellDelegate {
    func smillarProductDetails(_ cell: smililarProductCell, didSelectOptionWithID similarProduct: WishListProductsModel) {
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "ProductVC") as! ProductVC
        detailVC.productID = similarProduct.selprod_id
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.productName = similarProduct.selprod_title ?? ""
        self.navigationController?.pushViewController(detailVC, animated: true)
     }
 }

extension ProductVC : RecommendedTVCellDelegate {
    func recommendedProducts(_ cell: recommendedCellXib, didSelectOptionWithID recommendedArray: WishListProductsModel) {
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "ProductVC") as! ProductVC
        detailVC.productID = recommendedArray.selprod_id
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.productName = recommendedArray.selprod_title ?? ""
        self.navigationController?.pushViewController(detailVC, animated: true)
    }
  
}//ShopReview

extension ProductVC : reviewPageDelegate {
    func productReview(_ cell: DetailCellXib) {
        let storyboard = AppStoryboard.ShopReview.instance
        let reviewVC = storyboard.instantiateViewController(withIdentifier: "ShopReviewVC") as! ShopReviewVC
        reviewVC.hidesBottomBarWhenPushed = true
        reviewVC.isSeeProductReview = true
        reviewVC.productId = viewModel.productDetailsData?.product?.data?.selprod_id.toInt ?? 0
        self.navigationController?.pushViewController(reviewVC, animated: true)
    }
    
    
}

extension ProductVC : moreSellerInfoListDelegate {
    func sellerDetails(_ cell: sellerInfo) {
        let storyboard = AppStoryboard.Product.instance
        let moreSellerVC = storyboard.instantiateViewController(withIdentifier: "MoresellerListViewController") as! MoresellerListViewController
        moreSellerVC.hidesBottomBarWhenPushed = true
        moreSellerVC.productName = productName
        moreSellerVC.currencycode = viewModel.productDetailsData?.currencySymbol ?? ""
        moreSellerVC.sellerArray = viewModel.productDetailsData?.product?.data?.moreSellersArr ?? []
        self.navigationController?.pushViewController(moreSellerVC, animated: true)
    }
    
}

extension ProductVC : askQuestiontoShopDelegate {
    func askQuestion(_ cell: sellerInfo) {
        let storyboard = AppStoryboard.ShopReview.instance
        let reviewVC = storyboard.instantiateViewController(withIdentifier: "SendshopMessageVC") as! SendshopMessageVC
        reviewVC.hidesBottomBarWhenPushed = true
        reviewVC.shopID = viewModel.productDetailsData?.shop?.shop_id?.toInt ?? 0
        reviewVC.shopName = viewModel.productDetailsData?.shop?.shop_name ?? ""
        self.navigationController?.pushViewController(reviewVC, animated: true)
    }
    
    
}

extension ProductVC : seeProductImagesdelegate {
    func seeProductImages(_ productImage: MyHeaderView, didUpdateOptionRow images: [ProductImagesArr]) {
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "SeeProductImagesVC") as! SeeProductImagesVC
        detailVC.productImgArr = images
        detailVC.productname = productName
        detailVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(detailVC, animated: true)
    }
   
}

extension ProductVC : viewSellerShopDelegate {
    func viewShop(_ cell: sellerInfo) {
        let storyboard = AppStoryboard.ShopReview.instance
        let shoppageVC = storyboard.instantiateViewController(withIdentifier: "ShopDetailVC") as! ShopDetailVC
        let shopInfo = viewModel.productDetailsData?.shop
        shoppageVC.shopId = shopInfo?.shop_id?.toInt ?? 0
        shoppageVC.shopName = shopInfo?.shop_name ?? ""
        shoppageVC.shopBannerImg = shopInfo?.shop_banner ?? ""
        shoppageVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(shoppageVC, animated: true)
    }
}

extension ProductVC : reloadTableViewDelegate {
    func reloadProductDetailTableview(_ cell: DetailCellXib, isDescrExpand: Bool) {
        guard let indexPath = self.productDetailsTblView.indexPath(for: cell) else { return }
        self.productDetailsTblView.reloadRows(at: [indexPath], with: .automatic)
        //self.productDetailsTblView.beginUpdates()
        //let sectionToReload = 0
        //isExpand = isDescrExpand
        //let indexSet: IndexSet = [sectionToReload]
        //self.productDetailsTblView.endUpdates()
    }
 
}




//MARK:- API Method
extension ProductVC {
    func productDetailsApi(productID : String,isSeeOverlayTutorial : Bool){
        Utils.showLoading(forTargetVC: self)
        viewModel.productDetailsData = nil
        viewModel.productDetail(productId: productID){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                 self.navigationItem.title = self.viewModel.productDetailsData?.product?.data?.selprod_title
                    Analytics.logEvent(AnalyticsEventViewItem, parameters: [
                    AnalyticsParameterItemID: productID ])
                    self.isExpand = false
                    if isSeeOverlayTutorial == true {
                    if UserDeafultData.isSeeProductDetailsOverlayTutorial == false || UserDeafultData.isSeeProductDetailsOverlayTutorial == nil {
                        Utils.addOverLayView(inView: self.view, overlayType: "6")
                    }
                }
                self.fetchData()
                }else{
                    self.showAlert(message: message)
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    //MARK:- Add to Cart Api
    
    func addCartApi(type : String){
        let productId = viewModel.productDetailsData?.product?.data?.selprod_id.toInt ?? 0
        let addonsStr = seletdAddons.prettyPrintedJSON ?? ""
        Utils.showLoading(forTargetVC: self)
        cartviewModel.addtoCart(selprod_id: productId, quantity: viewModel.productDetailsData?.product?.data?.selprod_min_order_qty?.toInt ?? 1,addons: addonsStr){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    let Quantity = self.viewModel.productDetailsData?.product?.data?.selprod_min_order_qty
                    Analytics.logEvent("AnalyticsEventAddToCart", parameters: [
                        "AnalyticsParameterItemID": self.productName as String ,
                        "AnalyticsParameterItemName": productId.toString as String ,
                        "AnalyticsParameterQuantity": Quantity ?? ""
                        ])
                    if type == "0"{
                        currentViewController?.showToast(withMessage: message ?? "")
                    }
                    else{
                        self.tabBarController?.selectedIndex = 2
                        self.navigationController?.popToRootViewController(animated: false)
                     }
                }else {
                    self.showAlert(message: message)
                }
             } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}


