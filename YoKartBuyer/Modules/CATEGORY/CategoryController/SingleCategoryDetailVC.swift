//
//  SingleCategoryDetailVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/13/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import KRPullLoader
import NVActivityIndicatorView

class SingleCategoryDetailVC: BaseVC,NVActivityIndicatorViewable {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    @IBOutlet weak var sortByBtn: UIButton!
    @IBOutlet weak var filterBtn: UIButton!
    @IBOutlet weak var productsCollectionView: UICollectionView!
    @IBOutlet weak var indicatiorView: UIView!
    
    //MARK:- Variables
    var categoryId = ""
    var categoryName = ""
    var categorykey = ""
    var brandId = ""
    var isComingForSearch = false
    var isBrandItemsSerach = false
    var productList : [Products] = []
    var ProductListing : [Products] = []
    var page = 1
    var seletedSorting = 0
    let refreshView = KRPullLoadView()
    
    lazy var footerLoader : UIActivityIndicatorView = {
        return UIActivityIndicatorView()
    }()
    
    var indicatorSpinner = NVActivityIndicatorView(frame: .init(x: 0, y: 0, width: 35, height: 35), type: .circleStrokeSpin, color: .appThemeNavigationColor, padding: 35)
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupHeaderUI()
        apiImplement()
        productsCollectionView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 35, right: 0)
        
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        //page = 1
    }
    
    override func viewWillAppear(_ animated: Bool) {
       // refreshView.delegate = self
      //  refreshView.activityIndicator.color = UIColor.appThemeNavigationColor
      //  productsCollectionView.addPullLoadableView(refreshView, type: .loadMore)
    }
    
    
    
    private func _setupHeaderUI(){
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.navigationItem.title = categoryName
        productsCollectionView.register(UINib.init(nibName: "productCellxib", bundle: nil), forCellWithReuseIdentifier: "productCellxib")
        filterBtn.setTitle("  " + "app_filter".localized, for: .normal)
        filterBtn.setImage(UIImage(named: "filter_icon"), for: .normal)
        sortByBtn.setTitle("  " + "app_sort_by".localized, for: .normal)
        sortByBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        filterBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        sortByBtn.tintColor = UIColor.userAunteticationPageColor
        filterBtn.tintColor = UIColor.userAunteticationPageColor
       _setNavigationbarButton()
    }
    
    private  func _setNavigationbarButton() {
        let button = UIButton(type: .custom)
        button.setImage(UIImage (named: "white_search"), for: .normal)
        button.frame = CGRect(x: 0.0, y: 0.0, width: 35.0, height: 35.0)
        button.tintColor = UIColor.headerTextColor
        let barButtonItem = UIBarButtonItem(customView: button)
        button.addTarget(self, action: #selector(self.searchBtnpres(_:)), for: .touchUpInside)
        let button2 = UIButton(type: .custom)
        button2.setImage(UIImage (named: "cart_grey"), for: .normal)
        button2.frame = CGRect(x: 0.0, y: 0.0, width: 35.0, height: 35.0)
        button2.tintColor = UIColor.headerTextColor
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
        self.navigationController?.popToRootViewController(animated: true)
        
    }
    
    
    private lazy var initialFilter: YKGetProductListFilter = {
        var filters = YKGetProductListFilter(page: 1, categoryID: self.categoryId.toInt, shopID: nil)
        filters.brandID = self.brandId.toInt
        return filters
    }()
    
    private lazy var appliedFilter: YKGetProductListFilter = {
        return self.initialFilter
    }()
    
    
    //MarK:- Api Hit
    func apiImplement(){
        if isBrandItemsSerach == true {
           // getFilterProductsApi(page: 1, isShowIndicator: true)
            //getBrandProdyctsAPI(brandID : brandId)
        } else {
            if isComingForSearch == true{
                appliedFilter.keyword = categorykey
               // getFilterProductsApi(page: 1, isShowIndicator: true)
                
            } else {
               // getFilterProductsApi(page : 1, isShowIndicator: true)
            }
        }
    }
    
    
    @IBAction func sortBtnActn(_ sender: Any) {
        let alert:UIAlertController=UIAlertController(title: "app_sort_by".localized, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
        
        let poplular = UIAlertAction(title: "app_popular".localized, style: .default){ UIAlertAction in
            // self.productsortListApi(sortingType: "popularity_desc")
            self.ProductListing.removeAll()
            self.seletedSorting = 1
            self.appliedFilter.sortByKey = "popularity_desc"
            self.appliedFilter.page = 1
            self.page = 1
           // self.getFilterProductsApi(page: 1, isShowIndicator: true)
            
            
        }
        let rating = UIAlertAction(title: "app_rating".localized, style: .default){ UIAlertAction in
            self.ProductListing.removeAll()
            self.appliedFilter.sortByKey = "rating_desc"
            self.appliedFilter.page = 1
            self.seletedSorting = 2
            self.page = 1
           // self.getFilterProductsApi(page: 1, isShowIndicator: true)
            
            
        }
        let lowTohigh = UIAlertAction(title: "app_price_low_to_high".localized, style: .default) { UIAlertAction in
            self.ProductListing.removeAll()
            // self.productsortListApi(sortingType: "price_asc")
            self.appliedFilter.sortByKey = "price_asc"
            self.appliedFilter.page = 1
            self.page = 1
            self.seletedSorting = 3
           // self.getFilterProductsApi(page: 1, isShowIndicator: true)
            
        }
        
        let hightolow = UIAlertAction(title: "app_price_high_to_low".localized, style: .default){ UIAlertAction in
            self.appliedFilter.sortByKey = "price_desc"
            self.ProductListing.removeAll()
            self.appliedFilter.page = 1
            self.page = 1
            self.seletedSorting = 4
            //self.getFilterProductsApi(page: 1, isShowIndicator: true)
            
            // self.productsortListApi(sortingType: "price_desc")
        }
        
        let cancel = UIAlertAction(title: "app_cancel".localized, style: .cancel){ UIAlertAction in
        }
        let image = UIImage(named: "check")
        if seletedSorting == 1 {
           poplular.setValue(image?.withRenderingMode(.alwaysOriginal), forKey: "image")
        } else if (seletedSorting == 2) {
                rating.setValue(image?.withRenderingMode(.alwaysOriginal), forKey: "image")
        } else if (seletedSorting == 3) {
                lowTohigh.setValue(image?.withRenderingMode(.alwaysOriginal), forKey: "image")
        } else if (seletedSorting == 4){
                hightolow.setValue(image?.withRenderingMode(.alwaysOriginal), forKey: "image")
        }
        
        // Add the actions
        alert.addAction(poplular)
        alert.addAction(rating)
        alert.addAction(lowTohigh)
        alert.addAction(hightolow)
        alert.addAction(cancel)
        alert.popoverPresentationController?.sourceRect = CGRect(x: 0.0, y: 0.0, width: 1.0, height: 1.0)
        alert.popoverPresentationController?.sourceView = self.view
        self.present(alert, animated: true, completion: nil)
        alert.view.tintColor = UIColor.black
    }
    
    @IBAction func filterBtnActn(_ sender: Any) {

        let storyboard = AppStoryboard.Filter.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: "FilterVC") as!  FilterVC
       // filterVC.resetFilters = self.initialFilter
      //  filterVC.appliedFilters = self.appliedFilter
        filterVC.delegate = self
        filterVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(filterVC, animated: true)
    }
    
}

//MARK:- Collection View Methods

extension SingleCategoryDetailVC : UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       // return viewModel.categoriesViewList?.products?.count ?? 0
        return ProductListing.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "productCellxib", for: indexPath) as! productCellxib
        cell.contentView.layer.borderColor = UIColor.lightGray.cgColor
        cell.contentView.layer.borderWidth = 0.4
        cell.productDescLbl.isHidden = true
       // let caregoriesViewDetail = viewModel.categoriesViewList?.products?[indexPath.row]
        let caregoriesViewDetail = ProductListing[indexPath.row]
        cell.productName.text = caregoriesViewDetail.selprod_title
        cell.orginalPriceLbl.attributedText = caregoriesViewDetail.theprice?.toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
        cell.currentPriceLbl.text = caregoriesViewDetail.selprod_price
        cell.wishlistBtn.addTarget(self, action: #selector(self.wishlistButtonAction(_:)), for: .touchUpInside)
        cell.wishlistBtn.tag = (indexPath.section * 1000) + indexPath.row
       
        if UserDeafultData.isWishlistEnable == "1" {
            if caregoriesViewDetail.is_in_any_wishlist == "0" ||  caregoriesViewDetail.is_in_any_wishlist == nil {
                cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
            }
            else{
                cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        } else {
            if caregoriesViewDetail.ufp_id == "0" || caregoriesViewDetail.ufp_id == nil{
                cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
            }
            else{
                cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        }
        
        if let url = URL(string: caregoriesViewDetail.product_image_url ?? "") {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        cell.ratingLbl.text = caregoriesViewDetail.prod_rating
        
        
        //MARK:- Calculations Regarding Find Discount // Need to remove this view controller
        let productData = ProductListing[indexPath.row]
        let discount = ((((productData.theprice?.toDouble)! - (productData.selprod_price?.toDouble)!) * 100) / ((productData.selprod_price?.toDouble)!))
        let currencyCode = viewModel.categoriesViewList?.currencySymbol
        if discount == 0 {
            cell.currentPriceLbl.text =  (productData.theprice)!
            cell.orginalPriceLbl.isHidden = true
            cell.discountLbl.isHidden = true
        }
        else{
            cell.orginalPriceLbl.isHidden = false
            cell.discountLbl.isHidden = false
            cell.currentPriceLbl.text =  (productData.theprice)!
            cell.orginalPriceLbl.attributedText = "\(productData.selprod_price ?? "")".toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
            let discountPrice =  (String(format: "%.0f", discount))
            cell.discountLbl.text =   discountPrice + "%"
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if indexPath.item == ProductListing.count - 1 {  //numberofitem count
            paginationScroll()
        }
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width/2
        return CGSize(width: width, height: 230)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        detailVC.productID = ProductListing[indexPath.row].selprod_id ?? "0"
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.productName = ProductListing[indexPath.row].selprod_title ?? "0"
        self.navigationController?.pushViewController(detailVC, animated: true)
    }
    
    
    
    
    
    func paginationScroll() {
     
            if self.viewModel.categoriesViewList?.products?.count ?? 0 <= 1{
                return
            }
            if self.page >= self.viewModel.categoriesViewList?.pageCount?.toInt ?? 0 {
                return
            } else {
                self.page = self.page + 1
                self.indicatiorView.isHidden = false
                self.indicatorSpinner.startAnimating()
                self.indicatiorView.addSubview(self.indicatorSpinner)
                self.indicatorSpinner.autoCenterInSuperview()

                //self.indicatorSpinner.
                //self.indicatiorView = self.indicatorSpinner
               // self.getFilterProductsApi(page: self.page, isShowIndicator: false)
            }
    }
    
    //MARK- collectionView Button Actions
    @objc func wishlistButtonAction(_ sender : UIButton){
        
        if UserDeafultData.loginToken == nil {
            presentLoginPage()
            //currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        let row = sender.tag % 1000
        let section = sender.tag / 1000
        let index = row + section
        let cell = productsCollectionView.cellForItem(at: IndexPath.init(item: row, section: section)) as! productCellxib
        
        if cell.wishlistBtn.currentImage == UIImage(named: "remove_fav") {
            cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            let id = viewModel.categoriesViewList?.products?[index].selprod_id
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : id!, action: "1")
            } else {
                addRemoveFavouriteApi(productID: id!, action: "1")
            }
         }
        else{
            cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
            let id = viewModel.categoriesViewList?.products?[index].selprod_id
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : id!, action: "0")
            } else {
                addRemoveFavouriteApi(productID: id!, action: "0")
            }
        }
    }
}


//MARK:- Protocol Delegate Method

extension SingleCategoryDetailVC : seltedFilterDelegate {
    func seltedFiltersOptions(_ filterVC: FilterVC, didUpdateOptionRow seletedFilter: ProductListingFilterModel, isFilterUpdated: Bool, isApplied: Bool) {
        print("")
    }
    
    func seltedFiltersOptions(_ filterVC: FilterVC, didUpdateOptionRow seletedFilter: YKGetProductListFilter) {
        self.appliedFilter = seletedFilter
        self.appliedFilter.page = 0
        ProductListing.removeAll()
       // getFilterProductsApi(page: 1, isShowIndicator: true)
    }
    
}

//MARK:- API Method
extension SingleCategoryDetailVC {
func addRemoveWishListApi(productID : String,action : String){
        viewModel.addRemoveWishList(productId: productID, rowAction: action){ (success, message, error) in
            if error == nil{
                if success{
                    // self.productsCollectionView.reloadData()
                }else{
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func addRemoveFavouriteApi(productID : String,action : String){
        viewModel.addRemoveFavourite(ProductId: productID, rowAction: action){ (success, message, error) in
            if error == nil{
                if success{
                    // self.productsCollectionView.reloadData()
                }else{
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
  
    /*
    func getFilterProductsApi(page : Int,isShowIndicator : Bool){
        if isShowIndicator {
            Utils.showLoading(forTargetVC: self)
        }
        appliedFilter.page = page
        
        viewModel.getseletedFilterData(withFilter: nil){ (success, message, error) in
            self.indicatiorView.isHidden = true
            self.indicatorSpinner.stopAnimating()
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    if self.viewModel.categoriesViewList?.products?.count != 0 {
                        guard let productObjs = self.viewModel.categoriesViewList?.products else{return}
                        self.ProductListing.append(contentsOf: productObjs)
                         Utils.removeEmptyIndicationView(inView: self.view)
                        self.productsCollectionView.reloadData()
                        
                    } else {
                         Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_products_not_aviable".localized)
                    }
                } else {
                    Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_products_not_aviable".localized)
                }
            }else{
                if error?.code == -1009{
                }
            }
        }
    }
    */
    
}



//MARK:- Pagination Method



