//
//  SponsoredProductsCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/21/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol sponsoredProductDelegate {
    func viewProduct(productId : String,productname : String)
}

class SponsoredProductsCell: UITableViewCell {
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    lazy private var userViewModel = { return UserVM() }()
    
    //MARK:- IBOutlets
    @IBOutlet weak var seeMoreView: UIView!
    @IBOutlet weak var seeMoreProductStaticLabel: UILabel!
    @IBOutlet weak var sponosredProductCollectionView: UICollectionView!
    @IBOutlet weak var expandArrow: UIImageView!
    
    //MARK:- Variables
    var sponsData : [WishListProductsModel]?
    var delegate : sponsoredProductDelegate?
    var title = ""
    var currencyCode = ""
   
    override func awakeFromNib() {
        super.awakeFromNib()
        seeMoreProductStaticLabel.attributedText = "app_see_more_products".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
        sponosredProductCollectionView.delegate = self
        sponosredProductCollectionView.dataSource = self
        expandArrow.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
      
    }
    
    @IBAction func seeMoreBtn(_ sender: Any) {
        Utils.topViewController()?.openProductListing(collectionId: "", collectionType: title, isSeeSponsredProduct: true)
    }
    
    func setupSponsorProducts(sponsorProducts : [WishListProductsModel]?,currencySymbol : String){
        sponsData = sponsorProducts
        currencyCode = currencySymbol
        sponosredProductCollectionView.reloadData()
     }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    

}

//MARK:- Collectionview Method

extension SponsoredProductsCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return sponsData?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        collectionView.register(UINib.init(nibName: "productCellxib", bundle: nil), forCellWithReuseIdentifier: "productCellxib")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "productCellxib", for: indexPath) as! productCellxib
        cell.contentView.layer.cornerRadius = 6
        cell.contentView.layer.masksToBounds = true
        cell.productName.text = sponsData?[indexPath.row].selprod_title
//        cell.orginalPriceLbl.attributedText = sponsData?[indexPath.row].theprice?.toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
//        cell.currentPriceLbl.text =  sponsData?[indexPath.row].selprod_price
        cell.wishlistBtn.addTarget(self, action: #selector(self.wishlistButtonAction(_:)), for: .touchUpInside)
        cell.wishlistBtn.tag = (indexPath.section * 1000) + indexPath.row
        
        
//        if  sponsData?[indexPath.row].is_in_any_wishlist == "0"{
//            cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
//        }
//        else{
//            cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
//        }
       
        if UserDeafultData.isWishlistEnable == "1" {
            if sponsData?[indexPath.row].is_in_any_wishlist == "0" || sponsData?[indexPath.row].is_in_any_wishlist == nil {
                cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
            }
            else{
                cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        } else {
            if sponsData?[indexPath.row].ufp_id == "0" || sponsData?[indexPath.row].ufp_id == nil    {
                cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
            }
            else{
                cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        }
        
        
        if let url = URL(string:  sponsData?[indexPath.row].product_image_url ?? "") {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        cell.ratingLbl.text = sponsData?[indexPath.row].prod_rating
        
        //MARK:- Calculations Regarding Find Discount
        let productData = sponsData?[indexPath.row]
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
        
//        if let discount = productData?.discount?.emptyIsNIL {
//            cell.orginalPriceLbl.isHidden = false
//            cell.discountLbl.isHidden = false
//            cell.currentPriceLbl.text = productData?.theprice ?? ""
//            cell.orginalPriceLbl.attributedText = "\(productData?.selprod_price ?? "")".toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
//            cell.discountLbl.text =   discount
//        }
//        else{
//            cell.currentPriceLbl.text = (productData?.theprice)!
//            cell.orginalPriceLbl.isHidden = true
//            cell.discountLbl.isHidden = true
//        }
        
        
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width/2 - 10
        return CGSize(width: width, height: 230)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.viewProduct(productId: sponsData?[indexPath.row].selprod_id ?? "", productname: sponsData?[indexPath.row].selprod_title ?? "")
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
        let cell = sponosredProductCollectionView.cellForItem(at: IndexPath.init(item: row, section: section)) as! productCellxib
        if cell.wishlistBtn.currentImage == UIImage(named: "remove_fav") {
            cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            let id = sponsData?[index].selprod_id
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : id!, action: "1")
            } else {
                addRemoveFavouriteApi(productID: id!, action: "1")
            }
        }
        else{
            cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
            let id = sponsData?[index].selprod_id
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : id!, action: "0")
            } else {
                addRemoveFavouriteApi(productID: id!, action: "0")
            }
        }
    }
}

//MARK:- API Methods

extension SponsoredProductsCell {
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
