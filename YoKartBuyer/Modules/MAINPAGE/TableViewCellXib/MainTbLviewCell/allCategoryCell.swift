//
//  allCategoryCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol collectionProductsDelegate {
    func viewProductDetails(productId : String,productname : String)
}

class allCategoryCell: UITableViewCell {
    //MARK:- IBOutlets
    @IBOutlet weak var categoryTypecollectionView: UICollectionView!
    @IBOutlet weak var productCollectionView: UICollectionView!
    
    //MARK:- variables
    var tabSelectedIndex = Int()
    var delegate : collectionProductsDelegate?
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    lazy private var userViewModel = { return UserVM() }()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        categoryTypecollectionView.dataSource = self
        productCollectionView.dataSource = self
        categoryTypecollectionView.delegate = self
        productCollectionView.delegate = self
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    
    func setProdectsCollection(){
        //let productArr = viewModel.homepageData?.collections?.filter({$0.totProducts != nil})
        categoryTypecollectionView.reloadData()
        productCollectionView.reloadData()
    }
    
}

//MARK:- CollectionView Method

extension allCategoryCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let productArr = userViewModel.homepageData?.collections?.filter({$0.totProducts != nil})
       
        if collectionView == categoryTypecollectionView {
            return productArr?.count ?? 0
            //0 return tabArr.count
        }
        else {
            return productArr?[tabSelectedIndex].products?.count ?? 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let productArr = userViewModel.homepageData?.collections?.filter({$0.totProducts != nil})
        if collectionView == categoryTypecollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "catTypecell", for: indexPath) as! categoryTypecell
            // cell.categoryTypeLbl.text! = tabArr[indexPath.row]
            cell.categoryTypeLbl.text = productArr?[indexPath.row].collection_name
            if indexPath.row == tabSelectedIndex {
                cell.selectedView.backgroundColor = UIColor.init(red: 51.0/255.0, green: 51.0/255.0, blue: 51.0/255.0, alpha: 1)
            }
            else {
                cell.selectedView.backgroundColor = .white
            }
            return cell
            
        }
        else {
            collectionView.register(UINib.init(nibName: "productCellxib", bundle: nil), forCellWithReuseIdentifier: "productCell")
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "productCell", for: indexPath) as! productCellxib
            cell.contentView.layer.borderColor = UIColor.lightGray.cgColor
            cell.contentView.layer.borderWidth = 0.4
            cell.productName.text = productArr?[tabSelectedIndex].products?[indexPath.row].selprod_title
//            cell.orginalPriceLbl.text = productArr?[tabSelectedIndex].products?[indexPath.row].theprice
//            cell.currentPriceLbl.text =  productArr?[tabSelectedIndex].products?[indexPath.row].selprod_price
            cell.wishlistBtn.addTarget(self, action: #selector(self.wishlistButtonAction(_:)), for: .touchUpInside)
            cell.wishlistBtn.tag = (indexPath.section * 1000) + indexPath.row
           
            cell.contentView.layer.borderColor = UIColor.gray.cgColor
            cell.contentView.layer.borderWidth = 0.4
            
//            if  productArr?[tabSelectedIndex].products?[indexPath.row].is_in_any_wishlist == "0"{
//                cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
//            }
//            else{
//                cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
//            }
           
            if UserDeafultData.isWishlistEnable == "1" {
                if productArr?[tabSelectedIndex].products?[indexPath.row].is_in_any_wishlist == "0" || productArr?[tabSelectedIndex].products?[indexPath.row].is_in_any_wishlist == nil {
                    cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
                }
                else{
                    cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
                }
            } else {
                if productArr?[tabSelectedIndex].products?[indexPath.row].ufp_id == "0" || productArr?[tabSelectedIndex].products?[indexPath.row].ufp_id == nil    {
                    cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
                }
                else{
                    cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
                }
            }
            
            
            
            
            if let url = URL(string:  productArr?[tabSelectedIndex].products?[indexPath.row].product_image_url ?? "") {
                cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
            cell.ratingLbl.text =  productArr?[tabSelectedIndex].products?[indexPath.row].prod_rating
        
            //MARK:- Calculations Regarding Find Discount
            let productData = productArr?[tabSelectedIndex].products?[indexPath.row]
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
            
//            if let discount = productData?.discount?.emptyIsNIL {
//                cell.orginalPriceLbl.isHidden = false
//                cell.discountLbl.isHidden = false
//                cell.currentPriceLbl.text = productData?.theprice ?? ""
//                cell.orginalPriceLbl.attributedText = "\(productData?.selprod_price ?? "")".toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
//                cell.discountLbl.text =  discount
//            }
//             else{
//                cell.currentPriceLbl.text = productData?.theprice ?? ""
//                cell.orginalPriceLbl.isHidden = true
//                cell.discountLbl.isHidden = true
//            }
            return cell
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == categoryTypecollectionView {
            let width = collectionView.frame.size.width/3
            return CGSize(width: width, height: 50)
        }
        else {
            let width = collectionView.frame.size.width/2
            return CGSize(width: width, height: 230)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == categoryTypecollectionView {
            tabSelectedIndex = indexPath.row
            categoryTypecollectionView.reloadData()
            productCollectionView.reloadData()
        }
        else {
            let productArr = userViewModel.homepageData?.collections?.filter({$0.totProducts != nil})
            delegate?.viewProductDetails(productId: productArr?[tabSelectedIndex].products?[indexPath.row].selprod_id ?? "", productname: productArr?[tabSelectedIndex].products?[indexPath.row].selprod_title ?? "")
         
        }
    }
    
    //MARK- collectionView Button Actions
    @objc func wishlistButtonAction(_ sender : UIButton){
        if UserDeafultData.loginToken == nil {
            Utils.topViewController()?.presentLoginPage()
            //currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        let productArr = userViewModel.homepageData?.collections?.filter({$0.totProducts != nil})
        let row = sender.tag % 1000
        let section = sender.tag / 1000
        let index = row + section
        let cell = productCollectionView.cellForItem(at: IndexPath.init(item: row, section: section)) as! productCellxib
        if cell.wishlistBtn.currentImage == UIImage(named: "remove_fav") {
            cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            let id = productArr?[tabSelectedIndex].products?[index].selprod_id
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : id!, action: "1")
            } else {
                addRemoveFavouriteApi(productID: id!, action: "1")
            }
        }
        else{
            cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
            let id = productArr?[tabSelectedIndex].products?[index].selprod_id
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : id!, action: "0")
            } else {
                addRemoveFavouriteApi(productID: id!, action: "0")
            }
        }
        
        
    }
}

//MARK:- API Methods

extension allCategoryCell {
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
    
}


