//
//  CollectionProductsVC.swift
//  YoKartBuyer
//
//  Created by Mac on 12/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class CollectionProductsVC: UIViewController {
    
    private lazy var viewModel: PostVM = {
           return PostVM()
       }()
    
    //MARK:- Variables
    var shopID = ""
    var collectionId = ""
    var collectionName = ""
    
    @IBOutlet weak var productCollectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        productCollectionView.register(UINib.init(nibName: "productCellxib", bundle: nil), forCellWithReuseIdentifier: "productCellxib")
         self.navigationItem.title = collectionName
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        productCollectionView.backgroundColor = .appBaggroundColor
        view.backgroundColor = .appBaggroundColor
         productCollectionListApi()
      }
}



//MARK:- Collection View Method

extension CollectionProductsVC : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.collectionProductList?.products?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "productCellxib", for: indexPath) as! productCellxib
        let currencyCode = viewModel.collectionProductList?.currencySymbol ?? "$"
        guard let collectionProductData = viewModel.collectionProductList?.products?[indexPath.row] else { return UICollectionViewCell() }
        cell.contentView.backgroundColor = .appBaggroundColor
        cell.contentView.layer.cornerRadius = 8
        cell.contentView.layer.masksToBounds = true
        cell.setupShopProductCell(caregoriesViewDetail: collectionProductData, currencySymbol: currencyCode)
        return cell
    }
    
      func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
          let width = (collectionView.frame.size.width - 30) / 2
          return CGSize(width: width, height: 240)
      }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let productData = viewModel.collectionProductList?.products?[indexPath.row]
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.productID = productData?.selprod_id ?? ""
        detailVC.productName = productData?.selprod_title ?? ""
         self.navigationController?.pushViewController(detailVC, animated: true)
    }

  }


//MARK:- API Methods

extension CollectionProductsVC {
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
    
    
    func productCollectionListApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.collectionProductListing(shopId: shopID, collectionId: collectionId){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    if self.viewModel.collectionProductList?.products?.count != 0 {
                         Utils.removeEmptyIndicationView(inView: self.view)
                         self.productCollectionView.reloadData()
                    } else {
                         Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_products_not_aviable".localized)
                    }
                 }else{
                    Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_products_not_aviable".localized)
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    
}
