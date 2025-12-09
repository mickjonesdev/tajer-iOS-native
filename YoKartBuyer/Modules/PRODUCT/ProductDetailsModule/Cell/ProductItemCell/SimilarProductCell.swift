//
//  SimilarProductCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class SimilarProductCell: UITableViewCell {
    
    @IBOutlet weak var similarProductCollView: UICollectionView!
    
    //MARK:- Variables
    var similarProductModel : [WishListProductsModel]?
    var currenyType = ""
    
    override func awakeFromNib() {
        super.awakeFromNib()
         similarProductCollView.register(UINib.init(nibName: "ProductItemCell", bundle: nil), forCellWithReuseIdentifier: "SimilarCell")
        similarProductCollView.dataSource = self
        similarProductCollView.delegate = self
        // Initialization code
    }
    
    func setupSimilarProductaUI(similarDataVM cellVM : [WishListProductsModel], currency : String) {
        similarProductModel = cellVM
        currenyType = currency
        similarProductCollView.reloadData()
        
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- Collection View Delegate Methods

extension SimilarProductCell : UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
           let width = collectionView.frame.size.width/2
        return CGSize(width: (collectionView.frame.size.width-10)/2, height: collectionView.frame.height)
    }
    
}

//MARK:- Collection View DataSource Method

extension SimilarProductCell : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return similarProductModel?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SimilarCell", for: indexPath) as! ProductItemCell
        cell.setProductItemView(productData: similarProductModel?[indexPath.item], currency: currenyType)
        cell.productFavBtn.tag = indexPath.item
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productID = similarProductModel?[indexPath.item].selprod_id else { return }
        Utils.topViewController()?.openProductDetailPage(productId: productID, productName: "", delegate: nil, homeProductModel: nil)
    }
    
   
}


