import UIKit

class ShopProductVC: BaseVC {
    @IBOutlet weak var bottomAnchor: NSLayoutConstraint!
    @IBOutlet weak var productCountView: MSBView!
    @IBOutlet weak var sortbyBtn: UIButton!
    @IBOutlet weak var shopfilterBtn: MSBButton!
    @IBOutlet weak var productCollectionView: UICollectionView!
    @IBOutlet weak var lblProductCount: UILabel!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    
    weak var scrolDelegate: ContainerScrollingDelegate?
    var shopId = Int()
    var previousContantOffset = CGPoint()
    var page = 1
    private var isLoadingList : Bool = false
    var shopProduct : [WishListProductsModel] = []
    
    private lazy var initialFilter: ShopDetailListingFilterModel = {
        var filters = ShopDetailListingFilterModel()
         return filters
     }()
        
    private lazy var appliedFilter: ShopDetailListingFilterModel = {
        return self.initialFilter
    }()
    
    private lazy var shopViewModel: PostVM = {
        return PostVM()
    }()
    let PRODUCT_ITEM_CEll = "ProductCollectionViewCell"
    
    override func viewDidLoad() {
        sortbyBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        self.updateLoadingView(showLoading: false)
        initialFilter.shopID = self.shopId
        initialFilter.page = 1
        super.viewDidLoad()
        view.backgroundColor = .lightGrayColor//.appBaggroundColor
        productCollectionView.backgroundColor = .lightGrayColor//.appBaggroundColor
        shopfilterBtn.backgroundColor = UIColor.buttonbagroundColor
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        getFilterProductsApi(page : 1,isShowIndicator : true)
       productCollectionView.register(UINib.init(nibName: "ProductCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductCollectionViewCell")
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
    
    @IBAction func shopfilterPress(_ sender: Any) {
        let storyboard = AppStoryboard.Filter.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: "NewFilterVC") as!  NewFilterVC
     
        filterVC.shopFiltersModel = self.initialFilter
        filterVC.appliedShopFilter = self.appliedFilter
        filterVC.hidesBottomBarWhenPushed = true
        filterVC.isComingFromShopFilter = true
        filterVC.shopId = shopId
        filterVC.delegate = self
        self.navigationController?.pushViewController(filterVC, animated: true)
    }
    
    @IBAction func sortBtnActn(_ sender: Any) {
    }
    
    @IBAction func filterBtnActn(_ sender: Any) {
    }
    
    @IBAction func changeviewStyleBtn(_ sender: Any) {
    }
}


//MARK:- Collection View Delegate

extension ShopProductVC : UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
  
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return shopProduct.count
    }

//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "productCellxib", for: indexPath) as! productCellxib
//        cell.contentView.backgroundColor = .lightGrayColor//.appBaggroundColor
//        cell.contentView.layer.cornerRadius = 8
//        cell.contentView.layer.masksToBounds = true
//       // cell.productDescLbl.isHidden = true
//        //cell.wishlistBtn.tag =  indexPath.item
//        let currency = shopViewModel.categoriesViewList?.currencySymbol ?? "$"
//        cell.setupShopProductCell(caregoriesViewDetail: shopProduct[indexPath.row], currencySymbol: currency)
//        return cell
//    }
   
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PRODUCT_ITEM_CEll, for: indexPath) as! ProductCollectionViewCell
        if shopProduct.count > 0 {
            let currency = shopViewModel.categoriesViewList?.currencySymbol ?? "$"
            let cellVM = shopProduct[indexPath.row]
            let productListingCellVMs = shopProduct.map({ProductCellViewModel(product: $0, currency: shopViewModel.categoriesViewList?.currencySymbol ?? "$")})[indexPath.row]
            cell.setupView(cellVM: productListingCellVMs, currency: currency, _cartItemCount: shopViewModel.categoriesViewList?.cartItemsCount ?? "0")
        }
        return cell
        
    }

    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        detailVC.delegate = self
        detailVC.productID = shopProduct[indexPath.row].selprod_id
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.productName = shopProduct[indexPath.row].selprod_title ?? "0"
        self.navigationController?.pushViewController(detailVC, animated: true)
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        let countProduct =  indexPath.row + 1
         if countProduct > 8 {
             productCountView.isHidden = false
             lblProductCount.text = "\(countProduct)/\(shopViewModel.categoriesViewList?.recordCount?.toInt ?? 0)"
         } else {
             productCountView.isHidden = true
         }
    }

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        let width = (collectionView.frame.size.width - 30) / 2
//        return CGSize(width: width, height: 240)
        let screenWidth = collectionView.frame.size.width
        let miniumWidth = CGFloat(180)
        let createMiniumCell = screenWidth / miniumWidth
        let createMiniumCellCount = Int(createMiniumCell)
        let widthAfterpadding = (screenWidth - CGFloat(12 * createMiniumCellCount))
        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount) - 5
        return CGSize(width: cellWidth, height: 270)

    }
   
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let diff = scrollView.contentOffset.y - previousContantOffset.y
        previousContantOffset.y = scrollView.contentOffset.y
        self.scrolDelegate?.containerScrollViewDidScroll(withHorizontalDifference: diff, scrollView: scrollView)
        
        if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
            if self.shopViewModel.categoriesViewList?.products?.count ?? 0 <= 1{
                return
            }
            if self.page >= self.shopViewModel.categoriesViewList?.pageCount?.toInt ?? 0 {
                return
            } else {
                isLoadingList = true
                self.page = self.page + 1
                self.updateLoadingView(showLoading: true)
                self.getFilterProductsApi(page: self.page, isShowIndicator: false)
            }
        }
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
        let isScrollingDown = scrollView.panGestureRecognizer.translation(in: scrollView.superview).y > 0
        if previousContantOffset.y <= 0 && isScrollingDown {
            scrolDelegate?.containerStartBouncingOnTop(scrollView: scrollView)
        }
    }
}


//MARK:- Protocol Delegate Method

extension ShopProductVC : seltedFilterDelegate {
    func seltedFiltersOptions(_ filterVC: NewFilterVC, didUpdateOptionRow seletedFilter: ProductListingFilterModel, isFilterUpdated: Bool, isApplied: Bool) {
        
    }
    
    func shopSeltedFiltersOptions(_ filterVC: NewFilterVC, didUpdateOptionRow seletedFilter: ShopDetailListingFilterModel, isFilterUpdated: Bool, isApplied: Bool) {
        appliedFilter = seletedFilter
        shopProduct.removeAll()
        page = 1
        getFilterProductsApi(page: 1, isShowIndicator: true)
    }
}

//MARK:- API Methods 

extension ShopProductVC {
    func shopViewapi(){
        Utils.showLoading(forTargetVC: self)
        shopViewModel.shopView(shopId: shopId.toString){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.productCollectionView.reloadData()
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func getFilterProductsApi(page : Int,isShowIndicator : Bool){
        if isShowIndicator == true {
            Utils.showLoading(forTargetVC: self)
        }
        appliedFilter.page = page
        if page == 1 {
            self.shopViewModel.categoriesViewList?.products = []
        }
        shopViewModel.getShopseletedFilterData(withFilter: appliedFilter){ [self] (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            self.updateLoadingView(showLoading: false)
            if error == nil{
                if success{
                    
                    
                    
                    print(shopViewModel.categoriesViewList?.recordCount ?? "0")
                    if self.shopViewModel.categoriesViewList?.products?.count != 0 {
                        self.updateLoadingView(showLoading: false)
                        guard let productObjs = self.shopViewModel.categoriesViewList?.products else{return}
                        
                        self.shopProduct.append(contentsOf: productObjs)
                        Utils.removeEmptyIndicationView(inView: self.view)
                        self.productCollectionView.reloadData()
                        
                    } else {
                        self.updateLoadingView(showLoading: false)
                        Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_products_not_available".localized, middleConstant: -150)
                    }
                } else {
                    self.updateLoadingView(showLoading: false)
                    Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_products_not_available".localized, middleConstant: -150)
                }
            }else{
                self.updateLoadingView(showLoading: false)
                if error?.code == -1009{
                    self.showAlert(message: error?.localizedDescription)
                }
            }
        }
    }
    
    func addRemoveWishListApi(productID : String,action : String){
        shopViewModel.addRemoveWishList(productId: productID, rowAction: action){ (success, message, error) in
            if error == nil {
                if success{
                   
                } else {
                    
                }
            } else {
                if error?.code == -1009 {
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func addRemoveFavouriteApi(productID : String,action : String){
        shopViewModel.addRemoveFavourite(ProductId: productID, rowAction: action){ (success, message, error) in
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
}


extension ShopProductVC : NewProductDetailPageVCDelegate {
    func refreshWishlistView() {
        shopProduct.removeAll()
        page = 1
        getFilterProductsApi(page: 1, isShowIndicator: true)
    }
}
