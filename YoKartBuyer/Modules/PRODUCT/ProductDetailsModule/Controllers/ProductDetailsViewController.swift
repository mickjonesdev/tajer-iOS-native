//
//  ProductDetailsViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

enum ProductDetailsItemCellType: Int {
    case topImageHeader = 0
    case productDetails
    case options
    case description
    case discountOffers
    case services
    case specification
    case AddonsProduct
    case smillarProduct
    case recommened
    case soldBy
    case topBanner
    case bottomBanner
    case badges
}
enum ProductDetailsCellType: Int {
    case productImages = 0
    case productDetail
    case productOption
    case productPolicies
    case productdescription
    case productSpecifications
    case volumeDiscount
    case buytogether
    case reviews
    case similarProducts
    case recommendedProducts
    case banner
    case bottomBanner
    case badges
    case BuyTogether
    case Shop
    case ReviewsWithImages
    case previewFiles
}
struct ProductDataCellModel {
    var productDetailsCellType:ProductDetailsCellType?
    var data:ProductDataModel?
}

struct ProductDetailsSectionVM {
    var sectionType : ProductDetailsItemCellType
    var cellData : Any
}
struct UpdatedRowHeight{
    var reviewRowHeight:CGFloat?
    var previewRowHeight:CGFloat?
}

class ProductDetailsViewController: UIViewController {
    
    //MARK:- IBOutlets
    
    @IBOutlet weak var productDetailsTblView: UITableView!
    @IBOutlet weak var shopIcon: UIImageView!
    @IBOutlet weak var shopContactIcon: UIImageView!
    @IBOutlet weak var addtoCartBtn: UIButton!
    @IBOutlet weak var buyNowBtn: UIButton!
    @IBOutlet weak var topConstant: NSLayoutConstraint!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    
    //MARK:- Variables
    var productSectionItemData : [ProductDetailsSectionVM] = []
    var productDataModel :  ProductModel?
    weak var delegateAddons : AddAddonsCellDelegate?
    weak var optionSeletedDelegate : SelectedProductOptionsDelegate?
    var productDetail : WishListProductsModel?
    var reviewImagesListArr :[ReviewImages] = []
    var productDetailNewDataDelegate:ProductDetailNewDataDelegate?
    var currency = ""
    var headerItems : [String] = []
    var specificationSectionDisplayRows = 3
    var productID = ""
    private var isLoadingList : Bool = false
    var pageCount = 1
    var isScrollToBottom = false
    var isFromUpdatePorduct = false
    var productDataCellModel:[ProductDataCellModel]?
    var previousCellCount:Int?
    var objReloadWithValuesDelegates:ReloadWithValuesDelegates?
    var isUpdateReviewsRowHeight = false
    var isUpdatedPreviewsRowHeight = false
    var updatedrowHeight = UpdatedRowHeight()
    var isExpendLbl:Bool = false
    weak var productParentVC: NewProductDetailPageVC?
    
    //lazy var reviewViewModel = ReviewWithImageViewModel()
    override func viewDidLoad() {
        super.viewDidLoad()
//        self.productDetailsTblView.sectionHeaderHeight = 0
//        self.productDetailsTblView.estimatedSectionHeaderHeight = 0
        //productDetailsTblView.contentInsetAdjustmentBehavior = .never
        if #available(iOS 15.0, *) {
            productDetailsTblView.sectionHeaderTopPadding = 0
        }
        self.updateLoadingView(showLoading: false)
        _registerTblViewCell()
        _setupUI()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        print("-------------------------")
        print("viewWillDisappear")
        print("-------------------------")
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        print("-------------------------")
        print("viewDidDisappear")
        print("-------------------------")
    }
    
    //ProductSellerTableViewCell
    
    //MARK: - SetupUI
    
    private func _setupUI() {
        productParentVC?.favBtnDelegate = self
        productDetailsTblView.removeAllSpace()
        addtoCartBtn.backgroundColor = UIColor.buttonbagroundColor.withAlphaComponent(0.2)
        addtoCartBtn.setTitleColor(UIColor.appThemeNavigationColor, for: .normal)
        buyNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        buyNowBtn.backgroundColor = UIColor.buttonbagroundColor
        addtoCartBtn.setTitle("app_add_to_cart".localized, for: .normal)
        addtoCartBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        buyNowBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        buyNowBtn.setTitle("app_buy_now".localized, for: .normal)
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        _setNavigationbarButton()
    }
    
    private func _registerTblViewCell() {
        productDetailsTblView.showsVerticalScrollIndicator = false
        productDetailsTblView.register(UINib(nibName: "ProductDescriptonCell", bundle: nil), forCellReuseIdentifier: "ProductDescriptonCell")
        productDetailsTblView.register(UINib(nibName: "ProductSellerTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductSellerTableViewCell")
        productDetailsTblView.register(UINib(nibName: "WholeSaleTVc", bundle: nil), forCellReuseIdentifier: "WholeSaleTVc")
        
        
        productDetailsTblView.register(UINib(nibName: "ProductServicesTVC", bundle: nil), forCellReuseIdentifier: "ProductServicesTVC")
        productDetailsTblView.register(BadgeCell.nib, forCellReuseIdentifier: BadgeCell.identifier)
        productDetailsTblView.register(ProductSpecificationTVC.nib, forCellReuseIdentifier: ProductSpecificationTVC.identifier)
        //productDetailsTblView.register(ProductDetailHeaderView.nib, forCellReuseIdentifier: ProductDetailHeaderView.identifier)
        productDetailsTblView.register(ProductDetailHeaderView.nib, forHeaderFooterViewReuseIdentifier: ProductDetailHeaderView.identifier)
        productDetailsTblView.register(BannerNewTableViewCell.nib, forCellReuseIdentifier: BannerNewTableViewCell.identifier)
        productDetailsTblView.register(SelectSizeTableViewCell.nib, forCellReuseIdentifier: SelectSizeTableViewCell.identifier)
        productDetailsTblView.register(ReviewTVC.nib, forCellReuseIdentifier: ReviewTVC.identifier)
        productDetailsTblView.register(ColorSetTableViewCell.nib, forCellReuseIdentifier: ColorSetTableViewCell.identifier)
        productDetailsTblView.register(ProductDetailFooterView.nib, forHeaderFooterViewReuseIdentifier: ProductDetailFooterView.identifier)
        productDetailsTblView.register(PreviewFilesTVC.nib, forCellReuseIdentifier: PreviewFilesTVC.identifier)
    }

    private func updateLoadingView(showLoading: Bool) {
        if showLoading {
            self.paginationLoadingView.isHidden = false
            self.paginationLoadingViewHeightAnchor.constant = 80
            self.paginationLoadingView.activityindicator?.startAnimating()
            
        }else {
            self.paginationLoadingView.isHidden = true
            self.paginationLoadingViewHeightAnchor.constant = 0
            self.paginationLoadingView.activityindicator?.stopAnimating()
        }
    }
    func reloadTableView() {
        fetchDatModel()
        print(productSectionItemData.count)
    }
    func isHelpFulReview(reviewId : Int,isHelpful : Int){
        Utils.showLoading(forTargetVC: self)
        APIManager.reviewHelpful(reviewId : reviewId,isHelpful : isHelpful,successCallback: { (responseDict) in
            Utils.hideLoading(forTargetVC: self)
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string

            if success == "1"{
                self.parseHelpFullResponse(responseDict : responseData, reviewId: reviewId)
               
            }else{
                
            }
        }) { (errorReason, error) in
            //response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    //Parsing Data
    func parseHelpFullResponse(responseDict : ResponseJSON,reviewId:Int){
        if let responseData = try? responseDict.rawData() {
            do {
                let helpFulBaseReviewDataModel = try JSONDecoder().decode(HelpFulBaseReviewDataModel.self, from: responseData)
//                if let index = self.productDataModel?.data?.firstIndex(where: { $0.customType == .reviews}){
//                    if let indexReview = self.productDataModel?.data?[index].content?.reviewData?.withoutImagesDict?.ReviewsListArr?.firstIndex(where: {$0.spreview_id == String(reviewId)}){
//                        self.productDataModel?.data?[index].content?.reviewData?.withoutImagesDict?.ReviewsListArr?[indexReview].helpful = helpFulBaseReviewDataModel.data?.helpful ?? "0"
//                        self.productDataModel?.data?[index].content?.reviewData?.withoutImagesDict?.ReviewsListArr?[indexReview].notHelpful = helpFulBaseReviewDataModel.data?.notHelpful ?? "0"
//                        self.fetchDatModel()
//
//                    }
//                }
                if let index = self.productDataCellModel?.firstIndex(where: { $0.productDetailsCellType == .reviews}){
                    if let indexReview = self.productDataCellModel?[index].data?.content?.reviewData?.withoutImagesDict?.ReviewsListArr?.firstIndex(where: {$0.spreview_id == String(reviewId)}){
                        self.productDataCellModel?[index].data?.content?.reviewData?.withoutImagesDict?.ReviewsListArr?[indexReview].helpful = helpFulBaseReviewDataModel.data?.helpful ?? "0"
                        self.productDataCellModel?[index].data?.content?.reviewData?.withoutImagesDict?.ReviewsListArr?[indexReview].notHelpful = helpFulBaseReviewDataModel.data?.notHelpful ?? "0"
                        DispatchQueue.main.async {
                            self.productDetailsTblView.reloadData()
                            //Utils.hideLoading()
                        }
                        
                        
                    }
                }
                
            } catch let error {
                print(error)
            }
        }
    }
    func reviewHelpfulApi(isHelpful : Int,reviewID : Int){
        self.isHelpFulReview(reviewId: reviewID, isHelpful: isHelpful)
    }
    func  openLoginPage() {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        loginVC.hidesBottomBarWhenPushed = true
        loginVC.isComingfromCatPage = true
        let navigationVC = UINavigationController(rootViewController: loginVC)
        navigationVC.navigationBar.isHidden = true
        self.present(navigationVC, animated: true)
    }
    //MARK:- Setup Navigation Item
    private  func _setNavigationbarButton() {
        let button2 = UIButton(type: .custom)
        button2.setImage(UIImage(named: "ic_detail_cart")?.withRenderingMode(.alwaysTemplate).withTintColor(.white), for: .normal)
        button2.frame = CGRect(x: 0.0, y: 0.0, width: 35.0, height: 35.0)
        button2.addTarget(self, action: #selector(self.cartBtnPress(_:)), for: .touchUpInside)
        let barButtonItem2 = UIBarButtonItem(customView: button2)
        self.navigationItem.rightBarButtonItems = [barButtonItem2]
    }
    
    @objc func cartBtnPress(_ sender: Any) {
        //        self.tabBarController?.selectedIndex = 3
        //        self.navigationController?.popToRootViewController(animated: false)
        let storyboard = AppStoryboard.Main.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
    }
    
    @IBAction func didPressBugsBtn(_ sender: Any) {
        if UserDeafultData.loginToken == nil {
            presentLoginPage()
            // currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        let storyboard = AppStoryboard.Product.instance
        let reportFormVC = storyboard.instantiateViewController(withIdentifier: "RepoertFormVC") as! RepoertFormVC
        if let products = productParentVC?.viewModel.shopViewList?.products {
            for product in products {
                
                let selectedProductID = product.selprod_id
                reportFormVC.spreportSelprodid = selectedProductID
                break
            }
        } else {
            print("Error: products array is nil or empty")
        }
        reportFormVC.productName = productParentVC?.productName
        reportFormVC.modalPresentationStyle = .overCurrentContext
        
        self.present(reportFormVC, animated: true, completion: nil)
        
    }
    
    @IBAction func favBtnPress(_ sender: MSBButton) {
        guard let singleProductDataModel = productParentVC?.productDetailsManger.productDetail else { return }
        let productId = singleProductDataModel.selprod_id
        if UserDeafultData.loginToken == nil {
            presentLoginPage()
          //  currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }

        if UserDeafultData.isWishlistEnable == "1" {
            if singleProductDataModel.is_in_any_wishlist != "0" {
                let wishListModel = WishItemModel(wishListId: "", productId: productId, rowAction: 0)
                productParentVC?.addRemoveWishListItem(item: wishListModel)
            } else {
                productParentVC?.addProductToWishList(selproductId: productId, delegate: productParentVC)
            }
        } else {
            let rowAction = singleProductDataModel.ufp_id != "0" ? 0 : 1
            productParentVC?.addRemovefavouriteItem(selproductId: productId, rowAction: rowAction)
        }
    }
    
    @IBAction func shareBtnPress(_ sender: MSBButton) {
        guard let productUrl = productParentVC?.productDetailsManger.productDetail?.productUrl else { return }
        if productUrl == "" {
            self.showToast(withMessage: "Product not Avliable for Sharing")
            return
        }
        Utils.showLoading(forTargetVC: self)
        let url = URL(string: productUrl)!
        ImageLoader.image(for: url) { [self] image in
            Utils.hideLoading(forTargetVC: self)
            let appLink = productParentVC?.productDetailsManger.productDetail?.productUrl
            let activityViewController = UIActivityViewController(activityItems: [image as Any,appLink as Any] , applicationActivities: nil)
            activityViewController.popoverPresentationController?.sourceView = productParentVC?.shareICon
            self.present(activityViewController, animated: true, completion: nil)
        }
    }
}

extension ProductDetailsViewController: ChangeFavBtnIconDelegate {
    func changeFavBtnIcon(liked: String?, is_in_any_wishlist: String?,ufp_id: String?) {
        if self.productDataCellModel?.count ?? 0 > 0, let data = self.productDataCellModel?[0] {
            if let cell = self.productDetailsTblView.cellForRow(at: IndexPath(row: 0, section: 0)) as? ProductHeaderTblViewCell {
                
                if UserDeafultData.isWishlistEnable == "1" {
                    if is_in_any_wishlist == "0" || is_in_any_wishlist == nil {
                        //favIcon.image = UIImage(named: "product_fav")
                        cell.favBtn.setImage(UIImage(named: "product_fav"), for: .normal)
                        cell.favBtn.tintColor = .userAunteticationPageColor
                    } else {
                        //favIcon.image = UIImage(named: "new_add_fav")
                        cell.favBtn.setImage(UIImage(named: "new_remove_fav"), for: .normal)
                    }
                } else {
                    if ufp_id == "0" || ufp_id == nil {
                        //favIcon.image = UIImage(named: "product_fav")
                        cell.favBtn.setImage(UIImage(named: "product_fav"), for: .normal)
                        cell.favBtn.tintColor = .userAunteticationPageColor
                    } else {
                        //favIcon.image = UIImage(named: "new_add_fav")
                        cell.favBtn.setImage(UIImage(named: "new_remove_fav"), for: .normal)
                    }
                }
            }
        }
    }
}

//MARK:- TableView Delegate Methods

extension ProductDetailsViewController : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if let data = self.productDataCellModel?[section]{
            if let typeData = data.productDetailsCellType{
                switch typeData {
                case .productDetail:
                    return .leastNonzeroMagnitude
                case .productImages:
                    return .leastNonzeroMagnitude
                case .productOption:
                    return .leastNonzeroMagnitude
                case .productSpecifications:
                    return 40
                case .productdescription:
                    return 40
                case .similarProducts:
                    return 40
                case .recommendedProducts:
                    return 40
                case .buytogether:
                    return 40
                case .volumeDiscount:
                    return 40
                case .previewFiles:
                    return 40
                default:
                    return .leastNonzeroMagnitude
                }
            }
        }
        return .leastNonzeroMagnitude
        
        //        let sectionVm = productSectionItemData[section]
        //
        //        switch sectionVm.sectionType {
        //
        //        case .topImageHeader, .badges, .productDetails, .options, .services, .specification, .soldBy, .topBanner, .bottomBanner:
        //            return 0
        //
        //        case .description, .recommened, .smillarProduct, .AddonsProduct,.discountOffers:
        //            return 50
        //        }
        
    }
    
//    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
//        if let data = self.productDataCellModel?[indexPath.section]{
//            if let typeData = data.productDetailsCellType{
//                switch typeData {
//
//                case .reviews,.previewFiles:
//                    return 10000
//                default:
//                    return UITableView.automaticDimension
//                }
//            }
//        }
//        return UITableView.automaticDimension
//    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if let data = self.productDataCellModel?[indexPath.section]{
            if let typeData = data.productDetailsCellType{
                switch typeData {
                case .productDetail:
                    return UITableView.automaticDimension
                case .productImages:
                    let productImagesArr = data.data?.content?.productImagesArr ?? []
                    if productImagesArr.count > 1{
                        return 470
                    }
                    return 420
                case .productOption:
                    return UITableView.automaticDimension
                case .productSpecifications:
                    return UITableView.automaticDimension
                case .volumeDiscount:
                    return UITableView.automaticDimension
                case .productdescription:
                    tableView.estimatedRowHeight = 2000
                    return UITableView.automaticDimension
                case .productPolicies:
                    return 40
                case .banner:
                    if (data.data?.content?.banners?.count ?? 0) > 0{
                        //return 300
                        let width = UIScreen.main.bounds.width/1.778
                        return width+50
                    }
                    return 0
                case .similarProducts:
                    return  (UIScreen.main.bounds.width/2)+80
                case .recommendedProducts:
                    let productsCount = data.data?.content?.recommendedProduct?.count ?? 0
                    let mutiplier = ceil(Double(productsCount)/2)
                    return CGFloat(mutiplier) * ((UIScreen.main.bounds.width/2)+90)  //300
                case .buytogether:
                    return 115
                case .Shop:
//                    return 200
                    return UITableView.automaticDimension
                case .reviews:
                    if let height = self.updatedrowHeight.reviewRowHeight {
                        return height
                    }
                    return UITableView.automaticDimension
                case .previewFiles:
                    if let height = self.updatedrowHeight.previewRowHeight {
                        return height
                    }
                    return UITableView.automaticDimension
                default:
                    return 0
                }
            }
        }
        return UITableView.automaticDimension
        //       let productSectionVM = productSectionItemData[indexPath.section]
        //        switch productSectionVM.sectionType {
        //        case .topImageHeader:
        //            return 375
        //        case .productDetails, .description, .specification, .soldBy,.discountOffers:
        //            return UITableView.automaticDimension
        //        case .options:
        //            return 65
        //        case .AddonsProduct:
        //            return 115
        //        case .smillarProduct:
        //            return 300
        //        case .recommened:
        //            return 300
        ////        case .discountOffers:
        ////            return 120
        //        case .topBanner:
        //            return 200
        //        case .bottomBanner:
        //            return 200
        //        case .badges:
        //            return 100
        //        case .services:
        //            return 40
        //        }
    }
}

//MARK:- Tableview DataSource Methods

extension ProductDetailsViewController : UITableViewDataSource {
    
    @objc func buttonClicked(sender:UIButton){
        //Utils.topViewController()?.openProductOtherInfoPage(productInfo: productDetailsModel)
        if let data = productDataModel?.data?[sender.tag]{
            switch data.customType {
            case .productSpecifications:
                if specificationSectionDisplayRows == 3{
                    specificationSectionDisplayRows = data.content?.productSpecification?.count ?? 0
                }else{
                    specificationSectionDisplayRows = 3
                }
                UIView.setAnimationsEnabled(false)
                self.productDetailsTblView.beginUpdates()
                let section = IndexSet(integer: sender.tag)
                self.productDetailsTblView.reloadSections(section, with: .none)
                self.productDetailsTblView.endUpdates()
                UIView.setAnimationsEnabled(true)
            case .similarProducts:
                break
            case .recommendedProducts:
                break
            default:
                break
            }
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return self.productDataCellModel?.count ?? 0 //productSectionItemData.count
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductHeaderViewCell") as! ProductHeaderViewCell
        cell.selectionStyle = .none
        cell.viewAllBtn.isHidden = true
        if let data = self.productDataCellModel?[section]{
            if let typeData = data.productDetailsCellType{
                switch typeData {
                case .productDetail:
                    return nil
                case .productImages:
                    return nil
                case .productOption:
                    return nil
                case .volumeDiscount:
                    let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: "ProductDetailHeaderView") as! ProductDetailHeaderView
                    header.viewShowLessMore.isHidden = true
                    header.hederLabel.attributedText =  ("\(data.data?.title ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
                    return header
                case .productSpecifications:
                    let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: "ProductDetailHeaderView") as! ProductDetailHeaderView
                    header.viewShowLessMore.isHidden = false
                    header.btnShowLessMore.tag = section
                    header.btnShowLessMore.addTarget(self,action:#selector(buttonClicked),for:.touchUpInside)
                    header.hederLabel.attributedText =  ("\(data.data?.title ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
                    if data.data?.content?.productSpecification?.count ?? 0 <= 3{
                        header.viewShowLessMore.isHidden = true
                    }else{
                        header.viewShowLessMore.isHidden = false
                    }
                    header.viewImage.isHidden = false
                    if self.specificationSectionDisplayRows == 3{
                        header.lblShowLessMore.attributedText =  "app_show_more".localized.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 14.0)!).addForgroundColor(.appThemeNavigationColor)
                            
                        header.imgShowLessMore.image = UIImage(named: "downward_icon")?.withRenderingMode(.alwaysTemplate)
                        header.imgShowLessMore.tintColor = .appThemeNavigationColor
                    }else{
                        header.lblShowLessMore.attributedText =  "app_show_less".localized.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 14.0)!).addForgroundColor(.appThemeNavigationColor)
                        header.imgShowLessMore.image = UIImage(named: "upward_icon")?.withRenderingMode(.alwaysTemplate)
                        header.imgShowLessMore.tintColor = .appThemeNavigationColor
                    }
                    return header
                    
                case .productdescription:
                    cell.viewAllBtn.tag = section
                    cell.viewAllBtn.addTarget(self,action:#selector(buttonClicked),for:.touchUpInside)
                    cell.hederLabel.attributedText =  ("\(data.data?.title ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
                    cell.viewAllBtn.isHidden = true
                    cell.viewAllBtn.setAttributedTitle("app_view_more_info".localized.htmlStringToAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.userAunteticationPageColor), for: .normal)
                    cell.viewAllBtn.underline()
                    cell.viewAllBtn.tintColor = .userAunteticationPageColor
                    
                case .similarProducts:
                    let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: "ProductDetailHeaderView") as! ProductDetailHeaderView
                    header.viewShowLessMore.isHidden = false
                    header.btnShowLessMore.tag = section
                    header.btnShowLessMore.addTarget(self,action:#selector(buttonClicked),for:.touchUpInside)
                    header.hederLabel.attributedText =  ("\(data.data?.title ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
                    if data.data?.content?.simillerProduct?.count ?? 0 < 4{
                        header.viewShowLessMore.isHidden = true
                    }else{
                        header.viewShowLessMore.isHidden = false
                        header.lblShowLessMore.attributedText =  "app_see_all".localized.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 14.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()
                        header.viewImage.isHidden = true
                    }
                    header.viewShowLessMore.isHidden = true
                    return header
                case .recommendedProducts:
                    let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: "ProductDetailHeaderView") as! ProductDetailHeaderView
                    header.viewShowLessMore.isHidden = false
                    header.btnShowLessMore.tag = section
                    header.btnShowLessMore.addTarget(self,action:#selector(buttonClicked),for:.touchUpInside)
                    header.hederLabel.attributedText =  ("\(data.data?.title ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
                    if data.data?.content?.recommendedProduct?.count ?? 0 < 4{
                        header.viewShowLessMore.isHidden = true
                    }else{
                        header.viewShowLessMore.isHidden = false
                        header.lblShowLessMore.attributedText =  "app_see_all".localized.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 14.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()
                        header.viewImage.isHidden = true
                    }
                    header.viewShowLessMore.isHidden = true
                    return header
                case .buytogether:
                    let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: "ProductDetailHeaderView") as! ProductDetailHeaderView
                    header.viewShowLessMore.isHidden = false
                    header.viewShowLessMore.isHidden = true
                    header.hederLabel.attributedText =  ("\(data.data?.title ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
                    return header
                case .previewFiles:
                    let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: "ProductDetailHeaderView") as! ProductDetailHeaderView
                    header.viewShowLessMore.isHidden = false
                    header.viewShowLessMore.isHidden = true
                    header.hederLabel.attributedText =  ("\(data.data?.title ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
                    return header
                default:
                    return nil
                }
            }
        }
//        let sectionVm = productSectionItemData[section]
//        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductHeaderViewCell") as! ProductHeaderViewCell
//        cell.selectionStyle = .none
//        cell.viewAllBtn.isHidden = true
//
//        switch sectionVm.sectionType {
//
//        case .topImageHeader:
//            return nil
//        case .productDetails:
//            return nil
//        case .options:
//            return nil
//        case .description:
//            //            cell.viewAllBtn.tag = section
//            //            cell.viewAllBtn.addTarget(self,action:#selector(buttonClicked),for:.touchUpInside)
//            //            cell.hederLabel.text = "app_product_detail".localized
//            //            cell.viewAllBtn.isHidden = true
//            //            cell.viewAllBtn.setAttributedTitle("app_view_more_info".localized.htmlStringToAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.userAunteticationPageColor), for: .normal)
//            //            cell.viewAllBtn.underline()
//            //            cell.viewAllBtn.tintColor = .userAunteticationPageColor
//            return nil
//        case .discountOffers:
//            //cell.hederLabel.text = "\("app_wholesale_price".localized) (Piece)"
//            return nil
//        case .services:
//            return nil
//        case .specification:
//            return nil
//        case .AddonsProduct:
//            //            if let cellData = sectionVm.cellData  as? BuyTogether {
//            //                cell.hederLabel.text = cellData.title
//            //            }
//            return nil//cell
//        case .smillarProduct: //
//            //            if let cellData = sectionVm.cellData  as? RelatedProducts {
//            //                cell.hederLabel.text = cellData.title
//            //            }
//            return nil//cell
//        case .recommened: //
//            //            if let cellData = sectionVm.cellData  as? RecommendedProducts {
//            //                cell.hederLabel.text = cellData.title
//            //            }
//            return nil//cell
//        case .soldBy:
//            return nil
//        case .topBanner:
//            return nil
//        case .bottomBanner, .badges:
//            return nil
//        }
        return cell.contentView
        
    }
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableHeaderFooterView(withIdentifier: ProductDetailFooterView.identifier)as!ProductDetailFooterView
        return cell
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        
        if let data = self.productDataCellModel?[section]{
            if let typeData = data.productDetailsCellType{
                switch typeData {
                case .productImages , .productOption,.banner:
                    return .leastNonzeroMagnitude
                default:
                    return 5
                }
            }
        }
        return .leastNonzeroMagnitude
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if let data = self.productDataCellModel?[section]{
            if let typeData = data.productDetailsCellType{
                switch typeData {
                case .productImages:
                    return 1
                case .productDetail:
                    return 1
                case .productOption:
                    return data.data?.content?.optionRows?.count ?? 0
                case .volumeDiscount:
                    return data.data?.content?.volumeDiscount?.count ?? 0
                case .productSpecifications:
                    return data.data?.content?.productSpecification?.count ?? 0 > 3 ? specificationSectionDisplayRows : data.data?.content?.productSpecification?.count ?? 0
                case .productPolicies:
                    if productDetail?.product_type == "3"{
                        return 0
                    }
                    return data.data?.content?.policies?.count ?? 0
                case .productdescription:
                    return 1//data.content?.volumeDiscount?.count ?? 0
                case .banner:
                    return 1
                case .similarProducts:
                    return 1
                case .recommendedProducts:
                    return 1
                case .buytogether:
                    return data.data?.content?.buyTogether?.count ?? 0
                case .Shop:
                    return 1
                case .reviews:
                    return 1
                case .previewFiles:
                    return 1
                default:
                    return 0
                }
            }
        }
//               let productSectionVM = productSectionItemData[section]
//                switch productSectionVM.sectionType {
        //        case .topImageHeader:
        //            return 1
        //        case .productDetails:
        //            return 1
        //        case .options:
        //            return 1
        //        case .description:
        //            return 0
        //        case .services:
        //            return  0//productDetailsModel?.product?.data?.productPolicies?.count ?? 0
        //        case .specification:
        //            return 0//productDetailsModel?.productSpecifications?.data?.count ?? 0
        //        case .AddonsProduct:
        //            return 0//productDetailsModel?.buyTogether?.data?.count ?? 0
        //        case .smillarProduct:
        //            return 0
        //        case .recommened:
        //            return 0
        //        case .discountOffers:
        //            return 0//productDetailsModel?.volumeDiscountRows?.count ?? 0
        //        case .soldBy:
        //            return 0
        //        case .topBanner:
        //            return 0
        //        case .bottomBanner, .badges:
        //            return 0
        //        }
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // let productSectionVM = productSectionItemData[indexPath.section]
        
        if let data = self.productDataCellModel?[indexPath.section]{
            if let typeData = data.productDetailsCellType{
                switch typeData {
                case .productDetail:
                    let cell = tableView.dequeueReusableCell(withIdentifier: "ProductDetailsCell", for: indexPath) as! ProductDetailsCell
                    cell.selectionStyle = .none
                    if let prductDetail = data.data?.content?.procuctDetail {
                        cell.setupProductDetailUI(productData: prductDetail, currenyType: currency)
                    } else {
                        preconditionFailure()
                    }
                    cell.viewMinOrderQTY.isHidden = true
                    cell.viewProductStatus.isHidden = true
                    if productDetail?.product_type == "1"{
                        cell.viewMinOrderQTY.isHidden = /*false*/ true
                        cell.viewProductStatus.isHidden = false
                    }
                    return cell
                case .productImages:
                    
                    let cell = tableView.dequeueReusableCell(withIdentifier: "ProductHeaderTblViewCell", for: indexPath) as! ProductHeaderTblViewCell
                    cell.productImageCollections.isHidden = false
                   
                    cell.headerImageArray = []
                    cell.headerImageArray = data.data?.content?.productImagesArr ?? []
                    //cell.pageControlView.numberOfPages = data.data?.content?.productImagesArr?.count ?? 0
                    //cell.jalapenoPageControll.numberOfPages = data.data?.content?.productImagesArr?.count ?? 0
                    cell.pageController.numberOfPages = data.data?.content?.productImagesArr?.count ?? 0
                    if productDetail?.youtubeUrlThumbnail != "" {
                        var videoImage = ProductImagesArr()
                        videoImage.isYouTubeLinkAvliable = true
                        videoImage.youTubeLink = productDetail?.product_youtube_video
                        videoImage.product_image_url = productDetail?.youtubeUrlThumbnail
                        cell.headerImageArray.append(videoImage)
                        //cell.pageControlView.numberOfPages = cell.headerImageArray.count
                        //cell.pageController.hidesForSinglePage = true
                        //cell.jalapenoPageControll.numberOfPages = cell.headerImageArray.count
                        //cell.jalapenoPageControll.hidesForSinglePage = true
                        cell.pageController.hidesForSinglePage = true
                        cell.pageController.numberOfPages = cell.headerImageArray.count
                    }
                    if cell.headerImageArray.count == 0{
                        cell.productImageCollections.isHidden = true
                    }
                    cell.productName = productDetail?.selprod_title ?? ""
                    
                    // Add Ribbons
                    if let ribbonsData = productDetail?.ribbons, ribbonsData.count > 0  {
                        ribbonsData.forEach({
                            if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                                if selectedShape == .strip {
                                    cell.ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle, width: 20)
                                }else {
                                    cell.ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                                }
                            }
                        })
                    }
                    cell.pageController.isHidden = false
                    //cell.pageControlView.isHidden = false
                    if data.data?.content?.productImagesArr?.count ?? 0 <= 1{
                        cell.pageController.isHidden = true
                        //cell.pageControlView.isHidden = true
                    }
                    cell.selectionStyle = .none
                    cell.productImageCollections.reloadData()
                    cell.layOutBottomImage.constant = 0
                    if cell.headerImageArray.count > 1{
                        cell.layOutBottomImage.constant = 40
                    }
                    return cell
                case .productOption:
                    if let optionsData = data.data?.content?.optionRows?[indexPath.row] {
                        if optionsData.option_is_color == "1"{
                            let cell = tableView.dequeueReusableCell(withIdentifier: ColorSetTableViewCell.identifier, for: indexPath) as! ColorSetTableViewCell
                            cell.setupCell(values: optionsData.values, titleHeader: optionsData.option_name)
                            cell.btnSelectColorComplitionHandler = { [unowned self] optionUrlValue in
                                self.objReloadWithValuesDelegates?.willReloadProductOption(optionUrlValue: optionUrlValue, complition: {
                                    cell.collectionView.reloadData()
                                    self.pageCount = 1
                                })
                            }
                            cell.selectionStyle = .none
                            cell.collectionView.reloadData()
                            return cell
                        }else{
                            let cell = tableView.dequeueReusableCell(withIdentifier: SelectSizeTableViewCell.identifier, for: indexPath) as! SelectSizeTableViewCell
                            cell.imageURL = data.data?.sizeChartImage ?? ""
                            cell.sizeChartBtn.setAttributedTitle("app_size_chart".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15)!), for: .normal)
                            cell.sizeChartBtn.isHidden = data.data?.isSizeChartAvailable == "0"
                            cell.setupCell(values: optionsData.values, titleHeader: optionsData.option_name)
                            cell.btnSelectSizeComplitionHandler = { [unowned self] optionUrlValue in
                                self.objReloadWithValuesDelegates?.willReloadProductOption(optionUrlValue: optionUrlValue, complition: {
                                    cell.collectionView.reloadData()
                                    self.pageCount = 1
                                })
                            }
                            cell.selectionStyle = .none
                            cell.collectionView.reloadData()
                            return cell
                        }
                    }
//                    let cell = tableView.dequeueReusableCell(withIdentifier: "ProductOptionTblViewCell", for: indexPath) as! ProductOptionTblViewCell
//                    // cell.optionDelegate = optionSeletedDelegate
//                    if let optionsData = data.data?.content?.optionRows {
//                        cell.setupOptionsView(optionsData: optionsData[indexPath.row])
//                    } else {
//                        preconditionFailure()
//                    }
//                    cell.selectionStyle = .none
//                    return cell
                    
                case .volumeDiscount:
                    let cell = tableView.dequeueReusableCell(withIdentifier: "WholeSaleTVc", for: indexPath) as! WholeSaleTVc
                    cell.viewDivider.isHidden = false
                    if let volumDiscountData = data.data?.content?.volumeDiscount {
                        cell.setupVolumDiscountView(discountModel: volumDiscountData[indexPath.row])
                        if indexPath.row == volumDiscountData.count-1{
                            cell.viewDivider.isHidden = true
                        }
                    }
                    cell.selectionStyle = .none
                    return cell
                case .productdescription:
                    guard let cell = tableView.dequeueReusableCell(withIdentifier: "ProductDescriptonCell") as? ProductDescriptonCell else { return UITableViewCell()}
                    cell.viewMoreInfoBtn.isHidden = false
                    cell.vwGridLayer.isHidden = false
                    if let descr = data.data?.content?.description{
                        cell.productDesLbl.attributedText = descr.trim.htmlStringToAttributedString()
                    
                        if self.isExpendLbl{
                            cell.vwGridLayer.isHidden = true
                            cell.productDesLbl.numberOfLines = 0
                            cell.viewMoreInfoBtn.setAttributedTitle("app_read_less".localized.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 12.0)!).addForgroundColor(.userAunteticationPageColor).addUnderline(), for: .normal)
                            cell.viewMoreInfoBtn.tintColor = .userAunteticationPageColor
                        }else{
                            if cell.productDesLbl.numberOfVisibleLines <= 2{
                                cell.viewMoreInfoBtn.isHidden = true
                                cell.vwGridLayer.isHidden = true
                            }else{
                                cell.productDesLbl.numberOfLines = 3
                                cell.vwGridLayer.isHidden = false
                                cell.viewMoreInfoBtn.setAttributedTitle("app_read_more".localized.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 12.0)!).addForgroundColor(.userAunteticationPageColor).addUnderline(), for: .normal)
                                cell.viewMoreInfoBtn.tintColor = .userAunteticationPageColor
                            }
                            
                        }
                    }
                    cell.productDesLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
                    cell.callBackReadMore = {[unowned self] isExpend in
                        self.isExpendLbl = !self.isExpendLbl
                        self.productDetailsTblView.reloadData()
                    }
                    cell.selectionStyle = .none
                    return cell
                case .productPolicies:
                    let cell = tableView.dequeueReusableCell(withIdentifier: "ProductServicesTVC", for: indexPath) as! ProductServicesTVC
                    if let policies = data.data?.content?.policies {
                        cell.setupPolicyDataUI(policy: policies[indexPath.row] , index: indexPath.row)
                    }
                    cell.selectionStyle = .none
                    return cell
                    
                case .productSpecifications:
                    let cell = tableView.dequeueReusableCell(withIdentifier: ProductSpecificationTVC.identifier, for: indexPath) as! ProductSpecificationTVC
                    cell.viewDivider.isHidden = false
                    if let productSpecification = data.data?.content?.productSpecification {
                        cell.setupSpecificationData(specification: productSpecification[indexPath.row])
                        if indexPath.row == productSpecification.count-1{
                            cell.viewDivider.isHidden = true
                        }
                       
                    }
                    
                    cell.selectionStyle = .none
                    return cell
                case .banner:

                        let cell = tableView.dequeueReusableCell(withIdentifier: BannerNewTableViewCell.identifier, for: indexPath) as! BannerNewTableViewCell
                        if let topBannerData = data.data?.content?.banners {
                            cell.setupViewForBanners(banners: topBannerData)
                        } else {
                            preconditionFailure()
                        }
                        cell.selectionStyle = .none
                        return cell
//
                case .reviews:
                    
                    let cell = tableView.dequeueReusableCell(withIdentifier: ReviewTVC.identifier, for: indexPath) as! ReviewTVC
                    
                    if let reviewData = data.data?.content?.reviewData {
                        
                        cell.setupViewForReview(reviewData: reviewData, reviewImagesListArr: self.reviewImagesListArr,productId: self.productID)
                        cell.isHelpfulComplitionHandler = { [unowned self] isHelpFul,reviewId in
                            if UserDeafultData.loginToken != nil {
                                self.reviewHelpfulApi(isHelpful: isHelpFul, reviewID: reviewId)
                            }else{
                                //openLoginPage()
                                currentViewController?.showToast(withMessage: "app_please_signin_for_more_options".localized)
                            }
                        }
                        cell.updateRowHeight = { [unowned self] rowHeight in
                            //if !isUpdateReviewsRowHeight{
                            //isUpdateReviewsRowHeight = true
                            self.updatedrowHeight.reviewRowHeight = rowHeight
                            UIView.setAnimationsEnabled(false)
                            self.productDetailsTblView.beginUpdates()
                            self.productDetailsTblView.endUpdates()
                            UIView.setAnimationsEnabled(true)
                            // }
                            
                        }
                    } else {
                        preconditionFailure()
                    }
                    cell.selectionStyle = .none
                    return cell

                case .similarProducts:
                    let cell = tableView.dequeueReusableCell(withIdentifier: "SimilarProductCell", for: indexPath) as! SimilarProductCell
                    if let similarProductData = data.data?.content?.simillerProduct {
                        cell.setupSimilarProductaUI(similarDataVM: similarProductData, currency: currency)
                        cell.similarProductCollView.reloadData()
                    } else {
                        preconditionFailure()
                    }
                    cell.selectionStyle = .none
                    return cell
                case .recommendedProducts:
                    let cell = tableView.dequeueReusableCell(withIdentifier: "RecentProductCell", for: indexPath) as! RecentProductCell
                    let collectionViewLayout = UICollectionViewFlowLayout()
                    collectionViewLayout.scrollDirection = .vertical
                    cell.recommendedProductCollView.collectionViewLayout = collectionViewLayout
                    if let recommendeProductData = data.data?.content?.recommendedProduct {
                        cell.setupRecommendedProductaUI(similarDataVM: recommendeProductData, currency: currency,cartItemCount: self.productDataModel?.cartItemsCount ?? "0")
                        cell.recommendedProductCollView.reloadData()
                    } else {
                        preconditionFailure()
                    }
                    cell.selectionStyle = .none
                    return cell
                case .buytogether:
                    let cell = tableView.dequeueReusableCell(withIdentifier: "ProductAddoncesCell", for: indexPath) as! ProductAddoncesCell
                    cell.addondsDataDelegate = delegateAddons
                    cell.viewDivider.isHidden = false
                    if let productAddonsData = data.data?.content?.buyTogether {
                        cell.setupAddonsProductUI(addonListData: productAddonsData, index: indexPath.row, currencyType: currency)
                        if indexPath.row == productAddonsData.count-1{
                            cell.viewDivider.isHidden = true
                        }
                    } else {
                        preconditionFailure()
                    }
                    
                    cell.selectionStyle = .none
                    return cell
                case .Shop :
                    let cell = tableView.dequeueReusableCell(withIdentifier: "ProductSellerTableViewCell", for: indexPath) as! ProductSellerTableViewCell
                    if let shopData = data.data?.content?.shop {
                        cell.setupCellUI(shopData: shopData, productDetail: self.productDetail, currency: self.currency)
                    }
                    cell.disSelectShopComplition = { [unowned self] proID in
                        
                        //                        productDetailNewDataDelegate?.didPopViewController(productId: proID ?? "", isScrollToBottom: true)
                        //                        let storyboard = AppStoryboard.Product.instance
                        //                        let detailVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
                        //                        detailVC.productID = proID ?? ""
                        //                        detailVC.hidesBottomBarWhenPushed = true
                        //                        //detailVC.productName = productName
                        //                        self.navigationController?.pushViewController(detailVC, animated: false)
                        
                        productSectionItemData.removeAll()
                        productDataModel = nil
                        delegateAddons  = nil
                        optionSeletedDelegate  = nil
                        productDetail  = nil
                        reviewImagesListArr.removeAll()
                        currency = ""
                        specificationSectionDisplayRows = 3
                        isScrollToBottom = false
                        productDataCellModel = nil
                        pageCount = 1
                        self.objReloadWithValuesDelegates?.willReloadProductShop(productId: proID, complition: {
                            
                        })
                    }
                    cell.selectionStyle = .none
                    return cell
                case .previewFiles:
                    let cell = tableView.dequeueReusableCell(withIdentifier: PreviewFilesTVC.identifier)as!PreviewFilesTVC
                    if let previewFiles = data.data?.content?.previewFilesData{
                        cell.setupDetails(previewFilesData: previewFiles)
                    }
                    cell.updateRowHeight = { [unowned self] rowHeight in
                        //if !isUpdatedPreviewsRowHeight{
                            //isUpdatedPreviewsRowHeight = true
                        self.updatedrowHeight.previewRowHeight = rowHeight
                            UIView.setAnimationsEnabled(false)
                            self.productDetailsTblView.beginUpdates()
                            self.productDetailsTblView.endUpdates()
                            UIView.setAnimationsEnabled(true)
                      //  }
                        
                    }
                    cell.coppyedSuccefully = { [unowned self] in
                        self.showToast(withMessage: "app_copied".localized)
                    }
                    return cell
                default:
                    break
                }
            }
        }
        //        switch productSectionVM.sectionType {
        //        case .topImageHeader:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductHeaderTblViewCell", for: indexPath) as! ProductHeaderTblViewCell
        //            cell.headerImageArray = []
        //            cell.headerImageArray = productDetailsModel?.productImagesArr ?? []
        //            cell.pageControlView.numberOfPages = productDetailsModel?.productImagesArr?.count ?? 0
        //            if productDetailsModel?.product?.data?.youtubeUrlThumbnail != "" {
        //                var videoImage = ProductImagesArr()
        //                videoImage.isYouTubeLinkAvliable = true
        //                videoImage.youTubeLink = productDetailsModel?.product?.data?.product_youtube_video
        //                videoImage.product_image_url = productDetailsModel?.product?.data?.youtubeUrlThumbnail
        //                cell.headerImageArray.append(videoImage)
        //            }
        //            cell.productName = productDetailsModel?.product?.data?.selprod_title ?? ""
        //
        //
        //            // Add Ribbons
        //            if let ribbonsData = self.productDetailsModel?.product?.data?.ribbons, ribbonsData.count > 0  {
        //                ribbonsData.forEach({
        //                    if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
        //                        if selectedShape == .strip {
        //                            cell.ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle, width: 20)
        //                        }else {
        //                            cell.ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
        //                        }
        //                    }
        //                })
        //            }
        //
        //
        //
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        case .productDetails:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductDetailsCell", for: indexPath) as! ProductDetailsCell
        //            cell.selectionStyle = .none
        //            if let prductData = productSectionVM.cellData as? WishListProductsModel {
        //                cell.setupProductDetailUI(productData: prductData, currenyType: currency)
        //            } else {
        //                preconditionFailure()
        //            }
        //            return cell
        //
        //        case .options:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductOptionTblViewCell", for: indexPath) as! ProductOptionTblViewCell
        //            // cell.optionDelegate = optionSeletedDelegate
        //            if let optionsData = productSectionVM.cellData as? OptionRows {
        //                cell.setupOptionsView(optionsData: optionsData)
        //            } else {
        //                preconditionFailure()
        //            }
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        case .description:
        //            guard let cell = tableView.dequeueReusableCell(withIdentifier: "ProductDescriptonCell") as? ProductDescriptonCell else { return UITableViewCell()}
        //            cell.productDetailsInfo = productDetailsModel
        //
        //            cell.viewMoreInfoBtn.isHidden = false
        //            cell.productDesLbl.attributedText = productDetailsModel?.product?.data?.product_description?.trim.htmlStringToAttributedString()
        //
        //            //            if cell.productDesLbl.numberOfLines == 6 {
        //            //
        //            //            cell.viewMoreInfoBtn.setAttributedTitle("app_read_more".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.userAunteticationPageColor), for: .normal)
        //            //            cell.viewMoreInfoBtn.underline()
        //            //            cell.viewMoreInfoBtn.tintColor = .userAunteticationPageColor
        //            //            } else {
        //            //                cell.viewMoreInfoBtn.setAttributedTitle("app_read_less".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.userAunteticationPageColor), for: .normal)
        //            //                cell.viewMoreInfoBtn.underline()
        //            //                cell.viewMoreInfoBtn.tintColor = .userAunteticationPageColor
        //            //            }
        //
        //            cell.productDesLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        //            //  cell.vwGridLayer.gradientOfView(withColours: UIColor.red,UIColor.green, UIColor.blue)
        //
        //            cell.callBackReadMore = {[unowned self] numberOfRows in
        //                DispatchQueue.main.async {
        //                    if numberOfRows == 0 {
        //                        cell.vwGridLayer.isHidden = false
        //                        cell.productDesLbl.numberOfLines = 6
        //                        //                        cell.viewMoreInfoBtn.underline()
        //                        //                        cell.viewMoreInfoBtn.setAttributedTitle("app_read_more".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.userAunteticationPageColor), for: .normal)
        //                        self.productDetailsTblView.reloadData()
        //                    } else {
        //                        cell.productDesLbl.numberOfLines = 0
        //                        cell.vwGridLayer.isHidden = true
        //                        //                        cell.viewMoreInfoBtn.underline()
        //                        //                        cell.viewMoreInfoBtn.setAttributedTitle("app_read_less".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.userAunteticationPageColor), for: .normal)
        //
        //                        self.productDetailsTblView.reloadData()
        //                    }
        //
        //                }
        //            }
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        case .services:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductServicesTVC", for: indexPath) as! ProductServicesTVC
        //
        //            if let volumDiscountData = productSectionVM.cellData as? [ProductPolicies] {
        //                cell.setupPolicyDataUI(policy: volumDiscountData[indexPath.row] , index: indexPath.row)
        //            }
        //
        //            // cell.setupPolicyDataUI(policy: productSectionVM.cellData[indexPath.row] as? [ProductPolicies] ?? [], index: indexPath.row)
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        case .specification:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductSpecificationCell", for: indexPath) as! ProductSpecificationCell
        //            if let specificationData = productSectionVM.cellData as? ProductSpecifications  {
        //                cell.setupSpecificationDataUI(specificationData: specificationData, index: indexPath.row)
        //            } else {
        //                preconditionFailure()
        //            }
        //            cell.selectionStyle = .none
        //            return cell
        //
        //
        //        case .AddonsProduct:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductAddoncesCell", for: indexPath) as! ProductAddoncesCell
        //            cell.addondsDataDelegate = delegateAddons
        //            if let productAddonsData = productSectionVM.cellData as? BuyTogether {
        //
        //                cell.setupAddonsProductUI(addonListData: productAddonsData, index: indexPath.row, currencyType: currency)
        //            } else {
        //                preconditionFailure()
        //            }
        //
        //            cell.selectionStyle = .none
        //            return cell
        //
        //
        //        case .smillarProduct:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "SimilarProductCell", for: indexPath) as! SimilarProductCell
        //            if let similarProductData = productSectionVM.cellData as? RelatedProducts {
        //                cell.setupSimilarProductaUI(similarDataVM: similarProductData, currency: currency)
        //                cell.similarProductCollView.reloadData()
        //            } else {
        //                preconditionFailure()
        //            }
        //            cell.selectionStyle = .none
        //            return cell
        //
        //
        //        case .recommened:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "RecentProductCell", for: indexPath) as! RecentProductCell
        //            if let recommendeProductData = productSectionVM.cellData as? RecommendedProducts {
        //                cell.setupRecommendedProductaUI(similarDataVM: recommendeProductData, currency: currency)
        //                cell.recommendedProductCollView.reloadData()
        //            } else {
        //                preconditionFailure()
        //            }
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        case .discountOffers:
        //            // let cell = tableView.dequeueReusableCell(withIdentifier: "DiscountTblViewCell", for: indexPath) as! DiscountTblViewCell
        //
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "WholeSaleTVc", for: indexPath) as! WholeSaleTVc
        //            if let volumDiscountData = productSectionVM.cellData as? [VolumeDiscountRows] {
        //                cell.setupVolumDiscountView(discountModel: volumDiscountData[indexPath.row])
        //            }
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        case .soldBy:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductSellerTableViewCell", for: indexPath) as! ProductSellerTableViewCell
        //            if let shopData = productSectionVM.cellData as? SingleProductModel {
        //                cell.setupCellUI(shopData: shopData)
        //            }
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        case .topBanner:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductTopBanner", for: indexPath) as! ProductTopBanner
        //            if let topBannerData = productSectionVM.cellData as? Banners {
        //                guard  let bannerImage = topBannerData.banner_image_url else { return cell }
        //                if let url = URL(string: bannerImage) {
        //                    cell.productTopBannerImg.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
        //                }
        //            } else {
        //                preconditionFailure()
        //            }
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        case .bottomBanner:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductBottomBanner", for: indexPath) as! ProductBottomBanner
        //            if let bottomBannerData = productSectionVM.cellData as? Banners {
        //                guard  let bannerImage = bottomBannerData.banner_image_url else { return cell }
        //                if let url = URL(string: bannerImage) {
        //                    cell.productBottomBanner.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
        //                }
        //            } else {
        //                preconditionFailure()
        //            }
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        case .badges:
        //            let cell = tableView.dequeueReusableCell(withIdentifier: BadgeCell.identifier, for: indexPath) as! BadgeCell
        //            if let badges = productSectionVM.cellData as? [Badges] {
        //                cell.setupView(model: badges)
        //            }
        //
        //            cell.selectionStyle = .none
        //            return cell
        //
        //        }
        return UITableViewCell()
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let data = self.productDataCellModel?[indexPath.section]{
            if let typeData = data.productDetailsCellType{
                switch typeData {
                case .productImages:
                    break
                case .productDetail:
                    break
                case .productOption:
                    break
                case .volumeDiscount:
                    break
                case .productSpecifications:
                    break
                case .productPolicies:
                    break
                case .productdescription:
                    break
                case .banner:
                    if indexPath.row == 0{
                        if let topBannerData = data.data?.content?.banners {
                            guard let bannerUrl = topBannerData[indexPath.row].banner_url else { return }
                            if topBannerData[indexPath.row].banner_url_type == "1" {
                                if let url = URL(string: bannerUrl), UIApplication.shared.canOpenURL(url) {
                                    let storyboard = AppStoryboard.ShopReview.instance
                                    let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                                    socialLinkVC.hidesBottomBarWhenPushed = true
                                    socialLinkVC.urlString = url
                                    self.navigationController?.pushViewController(socialLinkVC, animated: true)
                                }
                            } else if (topBannerData[indexPath.row].banner_url_type == "2") {
                                Utils.topViewController()?.handleShopDetailsPage(shopId: bannerUrl, shopName: "")
                            } else if (topBannerData[indexPath.row].banner_url_type == "3") {
                                Utils.topViewController()?.openProductDetailPage(productId: bannerUrl, productName: "", delegate: nil, homeProductModel: nil)
                            } else if (topBannerData[indexPath.row].banner_url_type == "4") {
                                Utils.topViewController()?.opencategoryListing(collectionId: bannerUrl, collectionType: "")
                            } else if (topBannerData[indexPath.row].banner_url_type == "5") {
                                Utils.topViewController()?.openAllProductListPage(type: .brandList, id: bannerUrl, title: topBannerData[indexPath.row].banner_title ?? "")
                            }
                        } else {
                            preconditionFailure()
                        }
                    }
                    
                case .similarProducts:
                    break
                case .recommendedProducts:
                    break
                case .buytogether:
                    if let productAddonsData = data.data?.content?.buyTogether{
                        let productId = productAddonsData[indexPath.row].selprod_id
                        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: "", delegate: nil, homeProductModel: nil)
                    } else {
                        preconditionFailure()
                    }
                case .Shop:
                    break
                default:
                    break
                }
            }
        }
//        let productSectionVM = productSectionItemData[indexPath.section]
//        switch productSectionVM.sectionType {
//
//        case .topImageHeader:
//            break
//        case .productDetails:
//            break
//
//        case .options:
//            break
//            //Utils.topViewController()?.openVarientsOptionsPage(optionsVM: productDetailsModel?.optionRows ?? [], productDetailVM: productDetailsModel?.product?.data, currency: productDetailsModel?.currencySymbol, delegate: optionSeletedDelegate)
//        case .description:
//            break
//        case .discountOffers:
//            break
//        case .services:
//            break
//        case .specification:
//            break
//        case .AddonsProduct:
//            if let productAddonsData = productSectionVM.cellData as? BuyTogether {
//                guard let productId = productAddonsData.data?[indexPath.row].selprod_id else { return }
//                Utils.topViewController()?.openProductDetailPage(productId: productId, productName: "", delegate: nil, homeProductModel: nil)
//            } else {
//                preconditionFailure()
//            }
//        case .smillarProduct:
//            break
//        case .recommened:
//            break
//        case .soldBy, .badges:
//            break
//        case .bottomBanner:
//            if let bottomBannerData = productSectionVM.cellData as? Banners {
//                guard let bannerUrl = bottomBannerData.banner_url else { return }
//                if bottomBannerData.banner_url_type == "1" {
//                    if let url = URL(string: bannerUrl), UIApplication.shared.canOpenURL(url) {
//                        let storyboard = AppStoryboard.ShopReview.instance
//                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
//                        socialLinkVC.hidesBottomBarWhenPushed = true
//                        socialLinkVC.urlString = url
//                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
//                        //  UIApplication.shared.open(url, options: [:])
//                    }
//                } else if (bottomBannerData.banner_url_type == "2") {
//                    Utils.topViewController()?.handleShopDetailsPage(shopId: bannerUrl, shopName: "")
//                } else if (bottomBannerData.banner_url_type == "3") {
//                    Utils.topViewController()?.openProductDetailPage(productId: bannerUrl, productName: "", delegate: nil, homeProductModel: nil)
//                } else if (bottomBannerData.banner_url_type == "4") {
//                    Utils.topViewController()?.opencategoryListing(collectionId: bannerUrl, collectionType: "")
//                } else if (bottomBannerData.banner_url_type == "5") {
//                    Utils.topViewController()?.openAllProductListPage(type: .brandList, id: bannerUrl, title: bottomBannerData.banner_title ?? "")
//                }
//            } else {
//                preconditionFailure()
//            }
//        case .topBanner:
//            if let topBannerData = productSectionVM.cellData as? Banners {
//                guard let bannerUrl = topBannerData.banner_url else { return }
//                if topBannerData.banner_url_type == "1" {
//                    if let url = URL(string: bannerUrl), UIApplication.shared.canOpenURL(url) {
//                        let storyboard = AppStoryboard.ShopReview.instance
//                        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
//                        socialLinkVC.hidesBottomBarWhenPushed = true
//                        socialLinkVC.urlString = url
//                        self.navigationController?.pushViewController(socialLinkVC, animated: true)
//                    }
//                } else if (topBannerData.banner_url_type == "2") {
//                    Utils.topViewController()?.handleShopDetailsPage(shopId: bannerUrl, shopName: "")
//                } else if (topBannerData.banner_url_type == "3") {
//                    Utils.topViewController()?.openProductDetailPage(productId: bannerUrl, productName: "", delegate: nil, homeProductModel: nil)
//                } else if (topBannerData.banner_url_type == "4") {
//                    Utils.topViewController()?.opencategoryListing(collectionId: bannerUrl, collectionType: "")
//                } else if (topBannerData.banner_url_type == "5") {
//                    Utils.topViewController()?.openAllProductListPage(type: .brandList, id: bannerUrl, title: topBannerData.banner_title ?? "")
//                }
//            } else {
//                preconditionFailure()
//            }
//        }
    }
    
//    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
//        if self.productDataModel?.pageCount?.toInt ?? 0 > pageCount  {
//            if let productData = self.productDataModel?.data{
//                if productData.count > 1{
//                    if indexPath.section == (self.productDataCellModel?.count ?? 0)-1{
//                        //isLoadingList = true
//                        //self.view.isUserInteractionEnabled = false
//                        self.pageCount = self.pageCount+1
//                        self.updateLoadingView(showLoading: true)
//                        self.productDetailNewDataDelegate?.didGetNextPageData(pageCount: self.pageCount, productId: productID )
//                    }
//                }
//
//            }
//
//        }
//    }
    
    
    //
    //    func scrollViewDidScroll(_ scrollView: UIScrollView) {
    //        var offset = scrollView.contentOffset.y/450
    //        print(offset)
    //        if offset > 0 {
    //            if offset > 1 {
    //                offset = 1
    //            }
    //             self.navigationController?.navigationBar.alpha = offset
    //         } else {
    //            self.navigationController?.navigationBar.alpha = offset
    //        }
    //     }
    
    
}




//MARK:- Setup ViewModel Data

extension ProductDetailsViewController {
    func fetchDatModel() {
        
        self.productDataCellModel = []
        if let dataProduct = self.productDataModel?.data{
            for data in dataProduct{
                if let typeData = data.customType{
                    if typeData == .productdescription{
                        if data.content?.description?.trimmingCharacters(in: .whitespacesAndNewlines) == ""{
                            continue
                        }
                    }
                    let productDataCellModel = ProductDataCellModel(productDetailsCellType: typeData, data: data)
                    self.productDataCellModel?.append(productDataCellModel)
                }
            }
            if self.previousCellCount == nil{
                self.previousCellCount = self.productDataCellModel?.count ?? 0
            }
            
        }
//        if self.productDataCellModel?.count ?? 0 > 0{
//            for i in 0...(self.productDataCellModel?.count ?? 0)-1{
//                if let productDataCellModelData = self.productDataCellModel?[i].data{
//                    if productDataCellModelData.customType == .banner{
//                        self.productDataCellModel?[i].data?.content?.banners?.append(contentsOf: productDataCellModelData.content?.banners ?? [])
//                    }
//                }
//            }
//        }
        
        self.productDetailsTblView.reloadData{
            if self .isScrollToBottom{
               // DispatchQueue.main.async {
                    let indexPath = IndexPath(row: NSNotFound, section: self.previousCellCount ?? 0)
                    self.productDetailsTblView.scrollToRow(at: indexPath, at: .none, animated: false)
                    //}
                self .isScrollToBottom = false
            }
            if self.isFromUpdatePorduct{
                DispatchQueue.main.async {
                    if let index = self.productDataCellModel?.firstIndex(where: {$0.productDetailsCellType == .Shop}){
                        let indexPath = IndexPath(row: NSNotFound, section: index)
                        self.productDetailsTblView.scrollToRow(at: indexPath, at: .middle, animated: false)
                    }
                }
                self.isFromUpdatePorduct = false
            }
        }
//        self.productDetailsTblView.reloadData()
        self.updateLoadingView(showLoading: false)
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
    }
//
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        UIView.setAnimationsEnabled(false)
        if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
            if let productData = self.productDataModel?.data{
                if productData.count <= 1{
                    return
                }
                if self.productDataModel?.pageCount?.toInt ?? 0 <= pageCount  {
                    return
                } else {
                    isLoadingList = true
                    //self.view.isUserInteractionEnabled = false
                    self.pageCount = self.pageCount+1
                    self.updateLoadingView(showLoading: true)
                    self.productDetailNewDataDelegate?.didGetNextPageData(pageCount: self.pageCount, productId: productID )
                }
            }

        }
        UIView.setAnimationsEnabled(true)
    }
}




