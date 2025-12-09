//
//  RecentProductCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class RecentProductCell: UITableViewCell {

    @IBOutlet weak var recommendedProductCollView: UICollectionView!
    
    //MARK:- Variables
     var recommendedProductModel : [WishListProductsModel]?
     var currenyType = ""
    var cartItemCount = "0"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        recommendedProductCollView.dataSource = self
        recommendedProductCollView.delegate = self
        recommendedProductCollView.register(UINib.init(nibName: "ProductItemCell", bundle: nil), forCellWithReuseIdentifier: "recommendedCell")
        // Initialization code
    }
    
    func setupRecommendedProductaUI(similarDataVM cellVM :[WishListProductsModel] , currency : String,cartItemCount : String = "0") {
        self.cartItemCount = cartItemCount
        recommendedProductModel = cellVM
        currenyType = currency
        recommendedProductCollView.reloadData()
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}


//MARK:- Collection View Delegate Methods

extension RecentProductCell : UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
           let width = collectionView.frame.size.width/2
        return CGSize(width: (collectionView.frame.size.width-10)/2, height: (UIScreen.main.bounds.width/2)+80)
    }
    
}

//MARK:- Collection View DataSource Method

extension RecentProductCell : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return recommendedProductModel?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "recommendedCell", for: indexPath) as! ProductItemCell
        cell.setProductItemView(productData: recommendedProductModel![indexPath.item], currency: currenyType,cartItemCount: cartItemCount)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productID = recommendedProductModel?[indexPath.item].selprod_id else { return }
        Utils.topViewController()?.openProductDetailPage(productId: productID, productName: "", delegate: nil, homeProductModel: nil)
    }
    
   
}


