//
//  smililarProductCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol SmilliarProductDetailsTVCellDelegate: AnyObject {
    func smillarProductDetails(_ cell: smililarProductCell, didSelectOptionWithID similarProduct : WishListProductsModel)
}

class smililarProductCell: UITableViewCell {
    @IBOutlet weak var headerTxt: UILabel!
    @IBOutlet weak var simillerProductCollectionVIew: UICollectionView!
    
    //MARK:- Variables
    var similarProductsList = [WishListProductsModel]()
    var detailDelegate : SmilliarProductDetailsTVCellDelegate?
    var currencycode = ""
    
    override func awakeFromNib() {
        super.awakeFromNib()
        simillerProductCollectionVIew.dataSource = self
        simillerProductCollectionVIew.delegate = self
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    //MARK:- Setup Similar Product View
    func setupSimilarview(similarData : RelatedProducts?){
        headerTxt.text = similarData?.title
        similarProductsList = similarData?.data ?? []
        simillerProductCollectionVIew.reloadData()
    }

}

//MARK:- Collection View Methods

extension smililarProductCell : UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return similarProductsList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        simillerProductCollectionVIew.register(UINib.init(nibName: "productCellxib", bundle: nil), forCellWithReuseIdentifier: "cell1")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell1", for: indexPath) as! productCellxib
        cell.contentView.layer.borderColor = UIColor.lightGray.cgColor
        cell.contentView.layer.borderWidth = 0.4
        cell.productDescLbl.isHidden = true
        let caregoriesViewDetail = similarProductsList[indexPath.row]
        cell.productName.text =  caregoriesViewDetail.selprod_title ?? ""
        cell.orginalPriceLbl.text = "\(caregoriesViewDetail.theprice ?? "")"
        // cell.currentPriceLbl.text = "\(caregoriesViewDetail.selprod_price ?? "")"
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
            if caregoriesViewDetail.ufp_id == "0" || caregoriesViewDetail.ufp_id == nil    {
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
        cell.wishlistBtn.isHidden = true

        //MARK:- Calculations Regarding Find Discount
        let productData = similarProductsList[indexPath.row]
//        if let discount = productData.discount?.emptyIsNIL {
//            cell.orginalPriceLbl.isHidden = false
//            cell.discountLbl.isHidden = false
//            cell.currentPriceLbl.text = "\(productData.selprod_price ?? "")"
//            cell.orginalPriceLbl.attributedText = "\(productData.selprod_price ?? "")".toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
//            cell.discountLbl.text =  discount
//        }
//        else{
//            cell.currentPriceLbl.text = "\(productData.theprice ?? "")"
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
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let simillarProductData = similarProductsList[indexPath.row]
        detailDelegate?.smillarProductDetails(self, didSelectOptionWithID: simillarProductData)
    }
}
