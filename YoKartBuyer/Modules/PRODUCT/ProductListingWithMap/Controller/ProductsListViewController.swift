import Foundation
import UIKit

class SlotListingModel {
    var slotFirstIndex: Int = 0
    var slotLastIndex: Int = 0
    var selectedPageNo:Int = 1
}

class ProductsListViewController: UIViewController {
  
    // Mark:- IBOutlet's
    @IBOutlet weak var collVwProductList: UICollectionView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var bottomViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet private weak var lblProductNearByYou: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var activityindicator: UIActivityIndicatorView?
    @IBOutlet weak var noDataView: UIView!
    weak var viewModel : ProductMapViewModel?
    private var currentPage:Int = 1
    private var isLoadingList : Bool = false
    var updateHorizontalListing: ((SlotListingModel) -> Void)?
    let slotModel = SlotListingModel()
    let PRODUCT_ITEM_CEll = "ProductCollectionViewCell"
    var previousContantOffset = CGPoint()
    weak var scrolDelegate: ContainerScrollingDelegate?
    // Mark:- ViewLifeCycle's
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    // Mark:- General Method's    
    private func setupUI() {
        tableView.isHidden = true
        noDataView.isHidden = true
        activityindicator?.color = .appThemeNavigationColor
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(ProductListTableCell.nib, forCellReuseIdentifier: ProductListTableCell.identifier)
        tableView.tableFooterView = UIView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        
        
        collVwProductList.delegate = self
        collVwProductList.dataSource = self
        collVwProductList.register(UINib.init(nibName: PRODUCT_ITEM_CEll, bundle: nil), forCellWithReuseIdentifier: PRODUCT_ITEM_CEll)
        collVwProductList.translatesAutoresizingMaskIntoConstraints = false
        
        updateItemsCountLabel()
        
    }
    
    func refreshView() {
        self.productListingDidRefreshed()
        updateItemsCountLabel()
        self.tableView.reloadData()
        self.collVwProductList.reloadData()
    }
    
    private func updateItemsCountLabel() {
        if currentPage == 1  {
            if let recordCount = viewModel?.productDataModel?.recordCount?.toInt, let pageSize = viewModel?.productDataModel?.pageSize?.toInt {
              //  \(currentPage) -
                if pageSize < recordCount {
                    lblProductNearByYou.attributedText = "\(pageSize) \("app_products_near_by_you".localized)".toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15.0)!)
                }else {
                    //\(currentPage) -
                    lblProductNearByYou.isHidden = (viewModel?.productListingVM.count ?? 0) > 0 ? false : true
                    lblProductNearByYou.attributedText = "\(recordCount) \("app_products_near_by_you".localized)".toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15.0)!)
                }
            }
        }
    }
    
    private func updateMapHorizontalScrollerItems() {
        currentPage  = 1
        let indexOfVisibleCells = collVwProductList.indexPathsForVisibleItems
        // GET THE INDEX OF ALL THE VISIBLE CELLS ON THE SCREEN
        
        if let topRow = (indexOfVisibleCells.first?.row ?? 0) + 1 as? Int,let recordCount = viewModel?.productDataModel?.recordCount?.toInt, let pageSize = viewModel?.productDataModel?.pageSize?.toInt {
            // GET INDEX OF FIRST ITEM, TOTAL RECORD COUNT AND THE PAGE SIZE e.g ITEMS WE GET FROM API RESPONSE ON EACH HIT
            
            if topRow >= pageSize { // IF TOP ROW ALREADY HAVE MAX VALUE THAN PAGE SIZE, HERE IS THE LOGIC TO CALCULATE THE CURRENT PAGE
                
                if ( topRow % pageSize == 0) { // Calculate if reminder is equal to zero
                    currentPage  = topRow / pageSize
                }else {
                    currentPage = (topRow / pageSize) + 1
                }
            }
            var firstIndexOfSlot = 0
            var lastIndexOfSlots = 0
            if currentPage > 1 {
                let firstItemIndex = ((pageSize * currentPage) - pageSize) // LOGIC TO CALCULATE THE STARTING INDEX OF THE LIST
                firstIndexOfSlot = firstItemIndex
                lastIndexOfSlots = firstItemIndex + pageSize // LOGIC TO CALCULATE THE LAST INDEX OF THE LIST
                //\(firstItemIndex) -
                let lastCountproducts = currentPage == viewModel?.productDataModel?.pageCount?.toInt ? recordCount : lastIndexOfSlots
                lblProductNearByYou.attributedText = "\(lastCountproducts ) \("app_products_near_by_you".localized)".toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15.0)!)
            } else if currentPage == 1  {
                firstIndexOfSlot = currentPage
               // \(currentPage) -
                if pageSize < recordCount {  // LOGIC TO CHECK IF MORE ITEMS ARE AVAILABLE IN THE LIST THAN PAGE SIZE
                    lastIndexOfSlots = pageSize
                    lblProductNearByYou.attributedText = "\(pageSize) \("app_products_near_by_you".localized)".toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15.0)!)
                }else {
                   // \(currentPage) -
                    firstIndexOfSlot = currentPage  // LOGIC TO CALCULATE THE LAST INDEX OF THE LIST
                    lastIndexOfSlots = recordCount
                    lblProductNearByYou.attributedText = "\(recordCount) \("app_products_near_by_you".localized)".toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15.0)!)
                }
            }
            
            if let callback = self.updateHorizontalListing {
                slotModel.slotFirstIndex = firstIndexOfSlot
                slotModel.slotLastIndex = lastIndexOfSlots
                slotModel.selectedPageNo = currentPage
                callback(slotModel)
            }
        }
    }
}

// Mark:- UITableView_Delegate
extension ProductsListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedItemModel = viewModel?.productListingVM[indexPath.row]
        Utils.topViewController()?.openProductDetailPage(productId: selectedItemModel?.model?.selprod_id ?? "", productName: selectedItemModel?.model?.product_name ?? "", delegate: nil, homeProductModel: nil)
    }
}

// Mark:- UITableView_Data_Source
extension ProductsListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel?.productListingVM.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: ProductListTableCell.identifier, for: indexPath) as? ProductListTableCell else { return UITableViewCell()}
        let selectedItemModel = viewModel?.productListingVM[indexPath.item]
        cell.setupUI(withCellViewModels: selectedItemModel)
        cell.productListingView.addRemoveItemTOFavourite  = {
            (cellVM) -> Void in
            self.viewModel?.selectedProductItem = cellVM
            guard let productId = selectedItemModel?.model?.selprod_id else { return }
            if UserDeafultData.isWishlistEnable == "1" {
                if selectedItemModel?.isWishList != "0" {
                    let wishListModel = WishItemModel(wishListId: "", productId: productId, rowAction: 0)
                    self.viewModel?.addRemoveWishListItem(item: wishListModel)
                } else {
                    Utils.topViewController()?.addProductToWishList(selproductId: productId, delegate: self)
                }
            } else {
                let rowAction = selectedItemModel?.favouriteId != "0" ? 0 : 1
                self.viewModel?.addRemovefavouriteItem(selproductId: productId, rowAction: rowAction)
            }
        }
        return cell
    }
}


//MARK:- Collection View Delgate Methods

extension ProductsListViewController: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let screenWidth = collectionView.frame.size.width
        let miniumWidth = CGFloat(180)
        let createMiniumCell = screenWidth / miniumWidth
        let createMiniumCellCount = Int(createMiniumCell)
        let widthAfterpadding = (screenWidth - CGFloat(12 * createMiniumCellCount))
        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
        return CGSize(width: cellWidth, height: 285)
//        if Device.IS_IPHONE {
//            let width = (collectionView.frame.size.width - 30) / 2
//            return CGSize(width: width, height: 285)
//        } else {
//            let width = (collectionView.frame.size.width - 60) / 4
//            return CGSize(width: width, height: 285)
//        }
    }
    
}

//MARK:- Collection View DataSource Method

extension ProductsListViewController : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.viewModel?.productListingVM.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PRODUCT_ITEM_CEll, for: indexPath) as! ProductCollectionViewCell
        let selectedItemModel = viewModel?.productListingVM[indexPath.item]
        cell.setupUI(withCellViewModels: selectedItemModel,_cartItemCount: viewModel?.productDataModel?.cartItemsCount ?? "")
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedItemModel = viewModel?.productListingVM[indexPath.row]
        Utils.topViewController()?.openProductDetailPage(productId: selectedItemModel?.model?.selprod_id ?? "", productName: selectedItemModel?.model?.product_name ?? "", delegate: nil, homeProductModel: nil)
    }
}


extension ProductsListViewController: AddItemtoWishListDelegate, AddNewWishListViewControllerDelegate {
    
    func addItemtoWishList(addProductInNewWishList selproductId: String) {
        Utils.topViewController()?.openAddNewWishListPage(delegate: self)
    }
    
    func addItemtoWishList(additemSucessfully item: MainWishListCellViewModel, selproductId: String?) {
        let wishListId = item.wishListId
        let rowAction = self.viewModel?.selectedProductItem?.isWishList != "0" ? 0 : 1
        let wishListModel = WishItemModel(wishListId: wishListId, productId: selproductId ?? "", rowAction: rowAction)
        self.viewModel?.addRemoveWishListItem(item: wishListModel)
    }
    
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        guard let selproductId = self.viewModel?.selectedProductItem?.model?.selprod_id else { return }
        Utils.showLoading()
        self.viewModel?.createNewWishList(selproductId: selproductId, wishlistName: wishListName)
    }
}

extension ProductsListViewController {
    
    func productListingDidRefreshed() {
        self.view.isUserInteractionEnabled = true
        self.bottomView.isHidden = true
        Utils.hideLoading(forTargetVC: self)
        self.bottomViewHeightAnchor.constant = 0
        self.activityindicator?.stopAnimating()
        Utils.hideLoading()
        if (viewModel?.productListingVM.count ?? 0) > 0 {
            self.noDataView.isHidden = true
             Utils.removeEmptyIndicationView(inView: self.noDataView)
            //self.tableView.reloadData()
            self.collVwProductList.reloadData()
        } else {
            lblProductNearByYou.text = ""
            self.noDataView.isHidden = false
            Utils.addEmptyIndicationView(inView: self.noDataView, emptyMsgText: "app_no_data_found".localized)
        }
    }
    
//    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
//        isLoadingList = false
//    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        let diff = scrollView.contentOffset.y - previousContantOffset.y
        previousContantOffset.y = scrollView.contentOffset.y
        self.scrolDelegate?.containerScrollViewDidScroll(withHorizontalDifference: diff, scrollView: scrollView)
        if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
            if let page = viewModel?.productDataModel?.page?.toInt, let pageCount = viewModel?.productDataModel?.pageCount?.toInt {
                if pageCount > page {
                    isLoadingList = true
                    self.bottomView.isHidden = false
                    self.bottomViewHeightAnchor.constant = 80
                    self.activityindicator?.startAnimating()
                    viewModel?.filtersModel.page += 1
                    self.view.isUserInteractionEnabled = false
                    viewModel?.getFilteredProduct()
                }
            }
        }
        updateMapHorizontalScrollerItems()
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
        let isScrollingDown = scrollView.panGestureRecognizer.translation(in: scrollView.superview).y > 0
        if previousContantOffset.y <= 0 && isScrollingDown {
            scrolDelegate?.containerStartBouncingOnTop(scrollView: scrollView)
        }
    }
    
    
//    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        let diff = scrollView.contentOffset.y - previousContantOffset.y
//        previousContantOffset.y = scrollView.contentOffset.y
//        self.scrolDelegate?.containerScrollViewDidScroll(withHorizontalDifference: diff, scrollView: scrollView)
//
//        if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
//            if self.shopViewModel.categoriesViewList?.products?.count ?? 0 <= 1{
//                return
//            }
//            if self.page >= self.shopViewModel.categoriesViewList?.pageCount?.toInt ?? 0 {
//                return
//            } else {
//                isLoadingList = true
//                self.page = self.page + 1
//                self.updateLoadingView(showLoading: true)
//                self.getFilterProductsApi(page: self.page, isShowIndicator: false)
//            }
//        }
//    }
}




