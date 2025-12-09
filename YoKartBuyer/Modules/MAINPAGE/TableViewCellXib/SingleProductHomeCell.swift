//
//  SingleProductHomeCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class SingleProductHomeCell: UITableViewCell {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    lazy private var userViewModel = { return UserVM() }()
    
    //MARK:- IBOutlets
    @IBOutlet weak var productCollectionView: UICollectionView!
    
    //MARK:- Variables
    var singleProductData : CollectionDataModel?
    var currencyCode = ""
    
    override func awakeFromNib() {
        super.awakeFromNib()
        productCollectionView.dataSource = self
        productCollectionView.delegate = self
        // Initialization code
    }
    
    func setupCollectionProductData(productData : CollectionDataModel?,currencySymbol : String?) {
        singleProductData = productData
        currencyCode = currencySymbol ?? ""
        productCollectionView.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }

}


extension SingleProductHomeCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if (singleProductData?.products?.count ?? 0) > 2 {
            return 2
        } else {
            return singleProductData?.products?.count ?? 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        collectionView.register(UINib.init(nibName: "productCellxib", bundle: nil), forCellWithReuseIdentifier: "productCellxib")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "productCellxib", for: indexPath) as! productCellxib
        cell.contentView.layer.borderColor = UIColor.lightGray.cgColor
        cell.contentView.layer.borderWidth = 0.4
        cell.productName.text = singleProductData?.products?[indexPath.row].selprod_title
//        cell.orginalPriceLbl.attributedText = singleProductData?.products?[indexPath.row].theprice?.toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
//        cell.currentPriceLbl.text =  singleProductData?.products?[indexPath.row].selprod_price
        cell.wishlistBtn.addTarget(self, action: #selector(self.wishlistButtonAction(_:)), for: .touchUpInside)
        cell.wishlistBtn.tag = (indexPath.section * 1000) + indexPath.row
        
        
//        if  singleProductData?.products?[indexPath.row].is_in_any_wishlist == "0"{
//            cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
//        }
//        else{
//            cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
//        }
      
        if UserDeafultData.isWishlistEnable == "1" {
                   if  singleProductData?.products?[indexPath.row].is_in_any_wishlist == "0" ||  singleProductData?.products?[indexPath.row].is_in_any_wishlist == nil {
                       cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
                   }
                   else{
                       cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
                   }
               } else {
                   if singleProductData?.products?[indexPath.row].ufp_id == "0" ||  singleProductData?.products?[indexPath.row].ufp_id == nil    {
                       cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
                   }
                   else{
                       cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
                   }
               }
        
        if let url = URL(string:  singleProductData?.products?[indexPath.row].product_image_url ?? "") {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        cell.ratingLbl.text = singleProductData?.products?[indexPath.row].prod_rating
        
        //MARK:- Calculations Regarding Find Discount
        let productData = singleProductData?.products?[indexPath.row]
        let space = " ".toAttributedString()
        let productCombinedPrice = (productData?.theprice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!)
        productCombinedPrice.append(space)
        if let discount = productData?.discount?.emptyIsNIL {
            let originalPrice  = (productData?.selprod_price ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.redThemeColor)
            productCombinedPrice.append(discount)
        }
        cell.currentPriceLbl.attributedText = productCombinedPrice
        
//        if let discount =  productData?.discount?.emptyIsNIL {
//            cell.orginalPriceLbl.isHidden = false
//            cell.discountLbl.isHidden = false
//            cell.currentPriceLbl.text =  (productData?.theprice)!
//            cell.orginalPriceLbl.attributedText = "\(productData?.selprod_price ?? "")".toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
//            cell.discountLbl.text =  discount
//        }
//        else{
//            cell.currentPriceLbl.text = (productData?.theprice ?? "")
//            cell.orginalPriceLbl.isHidden = true
//            cell.discountLbl.isHidden = true
//        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width/2
        return CGSize(width: width, height: 230)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        Utils.topViewController()?.openProductDetailPage(productId: singleProductData?.products?[indexPath.row].selprod_id ?? "", productName: singleProductData?.products?[indexPath.row].product_name ?? "", delegate: nil, homeProductModel: nil)
    }
    
    
    
    //MARK- collectionView Button Actions
    @objc func wishlistButtonAction(_ sender : UIButton){
        if UserDeafultData.loginToken == nil {
            Utils.topViewController()?.presentLoginPage()
            //currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        let row = sender.tag % 1000
        let section = sender.tag / 1000
        let index = row + section
        let cell = productCollectionView.cellForItem(at: IndexPath.init(item: row, section: section)) as! productCellxib
        if cell.wishlistBtn.currentImage == UIImage(named: "remove_fav") {
            cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            let id = singleProductData?.products?[index].selprod_id
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : id!, action: "1")
            } else {
                addRemoveFavouriteApi(productID: id!, action: "1")
            }
        }
        else{
            cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
            let id = singleProductData?.products?[index].selprod_id
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : id!, action: "0")
            } else {
                addRemoveFavouriteApi(productID: id!, action: "0")
            }
        }
    }
}

//MARK:- API Methods

extension SingleProductHomeCell {
    func addRemoveWishListApi(productID : String,action : String) {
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
    
}
