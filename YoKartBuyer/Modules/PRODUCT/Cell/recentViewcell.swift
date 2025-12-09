//
//  recentViewcell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class recentViewcell: UITableViewCell {
   
    @IBOutlet weak var headerTxt: UILabel!
    @IBOutlet weak var recentProductsCollectionview: UICollectionView!
    
    //MARK:- Variables
    var recentProductsList = [WishListProductsModel]()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        recentProductsCollectionview.dataSource = self
        recentProductsCollectionview.delegate = self
     }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    //MARK:- Setup Recent Product View
    func setupRecentProductview(recentData : RecommendedProducts?){
        headerTxt.text = recentData?.title
        recentProductsList = recentData?.data ?? []
        recentProductsCollectionview.reloadData()
    }

}


//MARK:- Collection View Methods

extension recentViewcell : UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return recentProductsList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        recentProductsCollectionview.register(UINib.init(nibName: "productCellxib", bundle: nil), forCellWithReuseIdentifier: "cell1")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell1", for: indexPath) as! productCellxib
        cell.contentView.layer.borderColor = UIColor.lightGray.cgColor
        cell.contentView.layer.borderWidth = 0.4
        cell.productDescLbl.isHidden = true
        
        let caregoriesViewDetail = recentProductsList[indexPath.row]
        cell.productName.text = caregoriesViewDetail.selprod_title
//        cell.orginalPriceLbl.text = caregoriesViewDetail.theprice
//        cell.currentPriceLbl.text = caregoriesViewDetail.selprod_price
        // cell.wishlistBtn.addTarget(self, action: #selector(self.wishlistButtonAction(_:)), for: .touchUpInside)
        cell.wishlistBtn.tag = (indexPath.section * 1000) + indexPath.row
       
        if UserDeafultData.isWishlistEnable == "1" {
            if caregoriesViewDetail.is_in_any_wishlist == "0" || caregoriesViewDetail.is_in_any_wishlist == nil {
                cell.wishlistBtn.setImage(UIImage(named: "remove_fav"), for: .normal)
            }
            else{
                cell.wishlistBtn.setImage(UIImage(named: "add_fav"), for: .normal)
            }
        } else {
            if caregoriesViewDetail.ufp_id == "0" || caregoriesViewDetail.ufp_id == nil { 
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
        
        //MARK:- Calculations Regarding Find Discount
        let productData = recentProductsList[indexPath.row]
//        if let discount = productData.discount?.emptyIsNIL {
//            cell.orginalPriceLbl.isHidden = false
//            cell.discountLbl.isHidden = false
//            cell.currentPriceLbl.text = productData.theprice
//            cell.orginalPriceLbl.text = productData.selprod_price
//            cell.discountLbl.text =   discount
//        }
//        else{
//            cell.currentPriceLbl.text = productData.theprice
//            cell.orginalPriceLbl.isHidden = true
//            cell.discountLbl.isHidden = true
//        }
        
        let space = " ".toAttributedString()
        let productCombinedPrice = (productData.theprice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!)
        productCombinedPrice.append(space)
        if let discount = productData.discount?.emptyIsNIL {
            let originalPrice  = (productData.selprod_price ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.redThemeColor)
            productCombinedPrice.append(discount)
        }
        cell.currentPriceLbl.attributedText = productCombinedPrice
        
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width/2
        return CGSize(width: width, height: 230)
    }
}
