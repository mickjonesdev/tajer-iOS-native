//
//  CollectionProductListingVC.swift
//  YoKartBuyer
//
//  Created by Mac on 10/8/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class CollectionProductListingVC: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    private lazy var featureCategoryManger: YKFeatureCategoryManager = {
           return YKFeatureCategoryManager()
       }()
    
     
    
    lazy private var userViewModel = { return UserVM() }()
    @IBOutlet weak var productListingCollectionView: UICollectionView!
    
    var collectionId = ""
    var collectionType = ""
    var isSponsred = false

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.navigationItem.title = collectionType
     productListingCollectionView.register(UINib.init(nibName: "productCellxib", bundle: nil), forCellWithReuseIdentifier: "productCellxib")
        if isSponsred == false {
            collectionProductList()
        } else {
            sponsProductList()
        }
    }

}


//MARK:- Collection View Method

extension CollectionProductListingVC : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if isSponsred == true {
            return viewModel.featureCategoryList?.sponsoredProds?.count ?? 0
        } else {
            return featureCategoryManger.featureCategoryListVM?.collectionItems?.count ?? 0
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "productCellxib", for: indexPath) as! productCellxib
        cell.contentView.layer.borderColor = UIColor.lightGray.cgColor
        cell.contentView.layer.borderWidth = 0.4
       
        if isSponsred == false {
            let collectionProductData = viewModel.featureCategoryList?.collectionItems?[indexPath.row]
            cell.productName.text = collectionProductData?.selprod_title
            let finalPrice = getFormattedPrice(cost: "\(collectionProductData?.selprod_price ?? "")" )
            cell.currentPriceLbl.text = "\(finalPrice)"
          //  cell.wishlistBtn.addTarget(self, action: #selector(self.wishlistButtonAction(_:)), for: .touchUpInside)
           // cell.wishlistBtn.tag = (indexPath.section * 1000) + indexPath.row
//            if UserDeafultData.isWishlistEnable == "1" {
//                if  collectionProductData?.is_in_any_wishlist == "0"{
//                    cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
//                }
//                else{
//                    cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
//                }
//            } else {
//                if  collectionProductData?.ufp_id == "0"{
//                    cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
//                }
//                else{
//                    cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
//                }
//            }
            if let url = URL(string:  collectionProductData?.product_image_url ?? "") {
                cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
           // cell.ratingLbl.text = collectionProductData?.prod_rating
        } else {
            let collectionProductData = featureCategoryManger.featureCategoryListVM?.sponsoredProds?[indexPath.row]
            cell.productName.text = collectionProductData?.selprod_title
           // cell.wishlistBtn.addTarget(self, action: #selector(self.wishlistButtonAction(_:)), for: .touchUpInside)
           // cell.wishlistBtn.tag = (indexPath.section * 1000) + indexPath.row
           
            
//           if UserDeafultData.isWishlistEnable == "1" {
//                if  collectionProductData?.is_in_any_wishlist == "0"{
//                    cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
//                }
//                else{
//                    cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
//                }
//            } else {
//                if  collectionProductData?.ufp_id == "0"{
//                    cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
//                }
//                else{
//                    cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
//                }
//            }
            if let url = URL(string:  collectionProductData?.product_image_url ?? "") {
                cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
           // cell.ratingLbl.text = collectionProductData?.prod_rating
        }
    
        //MARK:- Calculations Regarding Find Discount
        
        if isSponsred == false {
            let productData = viewModel.featureCategoryList?.collectionItems?[indexPath.row]
            let space = " ".toAttributedString()
            let discountPrice = getFormattedPrice(cost: productData?.theprice ?? "")
            let productCombinedPrice = (discountPrice).toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.textBlackColor)
            productCombinedPrice.append(space)
            if let discount = productData?.discount?.emptyIsNIL {
                let finalPrice = getFormattedPrice(cost: "\(productData?.selprod_price ?? "")" )
                let originalPrice  = (finalPrice).toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
                productCombinedPrice.append(originalPrice)
                productCombinedPrice.append(space)
                let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
                productCombinedPrice.append(discount)
            }
            cell.currentPriceLbl.attributedText = productCombinedPrice
        } else {
            let productData = featureCategoryManger.featureCategoryListVM?.sponsoredProds?[indexPath.row]
            let space = " ".toAttributedString()
            let discountPrice = getFormattedPrice(cost: productData?.theprice ?? "")
            let productCombinedPrice = (discountPrice).toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.black)
            productCombinedPrice.append(space)
            if let discount = productData?.discount?.emptyIsNIL {
                let finalPrice = getFormattedPrice(cost: "\(productData?.selprod_price ?? "")" )
                let originalPrice  = (finalPrice).toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
                productCombinedPrice.append(originalPrice)
                productCombinedPrice.append(space)
                let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
                productCombinedPrice.append(discount)
            }
            cell.currentPriceLbl.attributedText = productCombinedPrice
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width/2
        return CGSize(width: width, height: 240)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
         detailVC.hidesBottomBarWhenPushed = true
        if isSponsred == false {
            detailVC.productID = viewModel.featureCategoryList?.collectionItems?[indexPath.row].selprod_id ?? "0"
            detailVC.productName = viewModel.featureCategoryList?.collectionItems?[indexPath.row].selprod_title ?? "0"
        } else {
            detailVC.productID = featureCategoryManger.featureCategoryListVM?.sponsoredProds?[indexPath.row].selprod_id ?? "0"
            detailVC.productName = featureCategoryManger.featureCategoryListVM?.sponsoredProds?[indexPath.row].selprod_title ?? "0"
        }
        self.navigationController?.pushViewController(detailVC, animated: true)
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
        let cell = productListingCollectionView.cellForItem(at: IndexPath.init(item: row, section: section)) as! productCellxib
//        if cell.wishlistBtn.currentImage == UIImage(named: "remove_fav") {
//            cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
//            if isSponsred == false {
//            let id = viewModel.featureCategoryList?.collectionItems?[index].selprod_id
//            if UserDeafultData.isWishlistEnable == "1" {
//               addRemoveWishListApi(productID : id!, action: "1")
//            } else {
//                addRemoveFavouriteApi(productID: id!, action: "1")
//            }
//            } else {
//                let id = featureCategoryManger.featureCategoryListVM?.sponsoredProds?[index].selprod_id
//                if UserDeafultData.isWishlistEnable == "1" {
//                   addRemoveWishListApi(productID : id!, action: "1")
//                } else {
//                    addRemoveFavouriteApi(productID: id!, action: "1")
//                }
//            }
//        }
//        else{
//            cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
//            if isSponsred == false {
//                let id = featureCategoryManger.featureCategoryListVM?.collectionItems?[index].selprod_id
//                if UserDeafultData.isWishlistEnable == "1" {
//                   addRemoveWishListApi(productID : id!, action: "0")
//                } else {
//                    addRemoveFavouriteApi(productID: id!, action: "0")
//                }
//            } else {
//                let id = featureCategoryManger.featureCategoryListVM?.sponsoredProds?[index].selprod_id
//                if UserDeafultData.isWishlistEnable == "1" {
//                   addRemoveWishListApi(productID : id!, action: "0")
//                } else {
//                    addRemoveFavouriteApi(productID: id!, action: "0")
//                }
//            }
//        }
    }
 }





//MARK:- API Methods

extension CollectionProductListingVC {
    func addRemoveWishListApi(productID : String,action : String){
        viewModel.addRemoveWishList(productId: productID, rowAction: action){ (success, message, error) in
            if error == nil{
                if success{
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
    
    func collectionProductList(){
        Utils.showLoading(forTargetVC: self)
        featureCategoryManger.featureCategory(collection_id: collectionId){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.productListingCollectionView.reloadData()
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
    
    func sponsProductList(){
        Utils.showLoading(forTargetVC: self)
        viewModel.sponsoredProductList{ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.productListingCollectionView.reloadData()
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
//
