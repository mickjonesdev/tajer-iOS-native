//
//  ShopCollectionVC.swift
//  YoKartBuyer
//
//  Created by Mac on 12/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import AVFoundation

class ShopCollectionVC: BaseVC {
   
    //MARK:- INIT
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    private lazy var featureCategoryManger: YKFeatureCategoryManager = {
           return YKFeatureCategoryManager()
       }()
    
   
    
    //MARK:- Variables
    var collectionID = ""
    var isCollectionTypeShop = false
    var shopListing : [Shop] = []
    var page = 1
    var isFromHome = false
    var headerText = ""

    weak var showHideLoaderDelegate:ShowHideLoaderDelegate?
    @IBOutlet weak var layoutHeightHeader: NSLayoutConstraint!
    @IBOutlet weak var shopCollectionsView: UICollectionView!
    @IBOutlet weak var headerView: NavigationHeaderView!
   
    
    override func viewDidLoad() {
        super.viewDidLoad()
        shopCollectionsView.register(UINib.init(nibName: "brandsCellxib", bundle: nil), forCellWithReuseIdentifier: "brand")
        if isCollectionTypeShop {
            collectionShopListAPI()
        } else {
            shopCollectionAPI(page: 1, isShowIndicator: true)
        }
        if isFromHome{
            layoutHeightHeader.constant = 100
            self.headerView.isHidden = false
            self.setupHeaderView()
        }else{
            layoutHeightHeader.constant = 0
            self.headerView.isHidden = true
        }
        
    }
    
//    override func viewWillAppear(_ animated: Bool) {
////        self.navigationController?.navigationBar.isHidden = true
////        self.navigationItem.backBarButtonItem?.title = ""
//        ///self.shopCollectionsView.reloadData()
//        self.navigationController?.setNavigationBarHidden(true, animated: animated)
//        featureCategoryManger.featureCategoryListVM?.collectionItems = []
//         shopListing = []
//        if isCollectionTypeShop == true {
//            collectionShopListAPI()
//        } else {
//            shopCollectionAPI(page: 1, isShowIndicator: true)
//            
//        }
//    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        print("Current shopListing count: \(shopListing.count)")
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
//        featureCategoryManger.featureCategoryListVM?.collectionItems = []
//         shopListing = []
//        if shopListing.isEmpty {
//            print("Fetching new data because shopListing is empty")
//            if isCollectionTypeShop {
//                collectionShopListAPI()
//            } else {
//                shopCollectionAPI(page: 1, isShowIndicator: true)
//            }
//        } else {
//            print("Reloading existing data")
//            shopCollectionsView.reloadData()
//        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
//        self.navigationController?.navigationBar.isHidden = false
//        navigationController?.setNavigationBarHidden(true, animated: animated)
//        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
//        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
//        Utils.hideLoading(forTargetVC: self)
//        Utils.hideLoading()
    }
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeaderWithoutLocalization(title: headerText)
    }
    
    func openShopDetailsPage(shopID : String,shopName : String,shopBanner : String,shopRating : String,shopLogo : String) {
       // let shopData = viewModel.shopViewList?.allShops?[indexPath.item]
        let storyboard = AppStoryboard.ShopReview.instance
        let shoppageVC = storyboard.instantiateViewController(withIdentifier: "ShopDetailVC") as! ShopDetailVC
        shoppageVC.shopId = shopID.toInt ?? 0
        shoppageVC.shopName = shopName
        shoppageVC.shopBannerImg = shopBanner
        shoppageVC.shopRating = shopRating
        shoppageVC.shoplogo = shopLogo
        shoppageVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(shoppageVC, animated: true)
              
    }
}

extension ShopCollectionVC : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if isCollectionTypeShop == true {
            return featureCategoryManger.featureCategoryListVM?.collectionItems?.count ?? 0
        } else {
            return shopListing.count
        }
        
     }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ShopCollectionCell", for: indexPath) as! ShopCollectionCell
        
       // let width = collectionView.frame.size.width / 3  - 15
        let width = cell.frame.size.width //(collectionView.frame.size.width - 60) / 3
       // cell.containerView.layer.cornerRadius = width / 2
        cell.containerView.layer.borderColor = UIColor.gray.cgColor
        cell.containerView.layer.borderWidth = 0.4
        cell.containerView.layer.masksToBounds = true
        cell.containerView.layer.cornerRadius = 10
       
        
        if isCollectionTypeShop == true {
            if let url = URL(string: featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row].shop_logo ?? "") {
                cell.shopLogo.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
            cell.shopNameLbl.text = featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row].shop_name
        } else {
            let shoplogo = shopListing[indexPath.item].shop_logo
            cell.shopNameLbl.text = shopListing[indexPath.item].shop_name
            if let url = URL(string: shoplogo ?? "") {
                cell.shopLogo.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
        }
        return cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if isCollectionTypeShop == true {
            let shopData = featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row]
            openShopDetailsPage(shopID: shopData?.shop_id ?? "", shopName: shopData?.shop_name ?? "", shopBanner: "", shopRating: "", shopLogo: shopData?.shop_logo ?? "")
        } else {
            let shopData = shopListing[indexPath.item]
            openShopDetailsPage(shopID: shopData.shop_id ?? "", shopName: shopData.shop_name ?? "", shopBanner: shopData.shop_banner ?? "", shopRating: shopData.rating ?? "", shopLogo: shopData.shop_logo ?? "")
        }
//        Utils.topViewController()?.handleShopDetailsPage(shopId: shopId, shopName: shopCollection?.shop?[indexPath.item].shopName)
     }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let itemsPerRow: CGFloat = 3
        let spacing: CGFloat = 10
        let totalSpacing = (itemsPerRow - 1) * spacing + 20
        
        let availableWidth = collectionView.frame.width - totalSpacing
        let itemWidth = floor(availableWidth / itemsPerRow)
        
        return CGSize(width: itemWidth, height: itemWidth + 20)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10 
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10) // Consistent padding
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if isCollectionTypeShop == false {
            if indexPath.item == shopListing.count - 1 {  //numberofitem count
                paginationScroll()
            }
        }
    }
    
    func paginationScroll() {
           DispatchQueue.main.asyncAfter(deadline: DispatchTime.now()+0.2) {
               if self.viewModel.shopViewList?.allShops?.count ?? 0 <= 1{
                   return
               }
               if self.page >= self.viewModel.shopViewList?.pageCount?.toInt ?? 0 {
                   return
               } else {
                   self.page = self.page + 1
                   self.shopCollectionAPI(page: self.page, isShowIndicator: false)
               }
           }
       }
    
}


//MARK:- API Methods

extension ShopCollectionVC {
    func shopCollectionAPI(page: Int,isShowIndicator: Bool){
        if isShowIndicator {
            //Utils.showLoading(forTargetVC: self)
            self.showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        }
        viewModel.shopCollectiions(page: page, featured: "0"){ (success, message, error) in
            //Utils.hideLoading(forTargetVC: self)
            self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
            if error == nil{
                if success{
                    //Utils.removeEmptyIndicationView(inView: self.view)
                    self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
                    guard let shopObjs = self.viewModel.shopViewList?.allShops else{ return }
                    self.shopListing.append(contentsOf: shopObjs)
                    self.shopCollectionsView.reloadData()
                } else {
                    //Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized)
                    self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: "app_no_data_found".localized)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func collectionShopListAPI(){
        //Utils.showLoading(forTargetVC: self)
        showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        featureCategoryManger.featureCategory(collection_id: collectionID){ (success, message, error) in
            //Utils.hideLoading(forTargetVC: self)
            self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
            if error == nil{
                if success{
                    self.shopCollectionsView.reloadData()
                    guard let shopObjs = self.viewModel.shopViewList?.allShops else{ return }
                    self.shopListing.append(contentsOf: shopObjs)
                    self.shopCollectionsView.reloadData()
                    self.navigationItem.title = self.featureCategoryManger.featureCategoryListVM?.collection?.collection_identifier
                        self.navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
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
    
}


extension ShopCollectionVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
