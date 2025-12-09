//
//  featureShopcell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit


//MARK:- Protocol Delgate
protocol viewshopDelegate {
    func viewShop(shopId : Int,shopname : String,shopBanner : String,shopLogo : String,rating : String)
}

class featureShopcell: UITableViewCell {
    
    
    @IBOutlet weak var shopCollectionView: UICollectionView!
    weak var timer : Timer?
    var shopList = [ShopDatModel]()
    var shopDelegate : viewshopDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        shopCollectionView.delegate = self
        shopCollectionView.dataSource = self
    }
    
    func setupUI(ShopsModels : [ShopDatModel]) {
        shopList = ShopsModels
        shopCollectionView.reloadData()
    }
}

//MARK:- CollectionView Method

extension featureShopcell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return shopList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        collectionView.register(UINib.init(nibName: "shopCellXib", bundle: nil), forCellWithReuseIdentifier: "shopCell")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "shopCell", for: indexPath) as! shopCellXib
          if let url = URL(string: shopList[indexPath.row].shop_logo ?? "") {
            cell.shopImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
       return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 100, height: 100)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print(indexPath.row)
        shopDelegate?.viewShop(shopId: shopList[indexPath.row].shop_id!.toInt!, shopname: shopList[indexPath.row].shop_name ?? "", shopBanner: shopList[indexPath.row].shop_banner ?? "", shopLogo: shopList[indexPath.row].shop_logo ?? "", rating: shopList[indexPath.row].rating ?? "")
        
    }
    
 
}

