//
//  FeatureShopTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class FeatureShopTableViewCell: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    
    //MARK:- Variables
    var shopCollection: CollectionsCellViewModel?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collectionView.delegate = self
        collectionView.dataSource = self
        
        collectionView.reloadData()
      
    }
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "FeatureShopCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "FeatureShopCollectionViewCell")
    }
    
    func setupView(model: CollectionsCellViewModel) {
        shopCollection = model
        collectionView.reloadData()
    }
}

extension FeatureShopTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        var width: CGFloat = 0.0
        if Device.IS_IPHONE {
            width = collectionView.frame.size.width / 1.3
        } else {
            width = (collectionView.frame.size.width / 2) - 20
        }

        return CGSize(width: width, height: 130)
    }
    
    
}

//MARK:- Collection View DataSource Method

extension FeatureShopTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return shopCollection?.shop?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FeatureShopCollectionViewCell", for: indexPath) as! FeatureShopCollectionViewCell
        cell.setupView(model: shopCollection?.shop?[indexPath.row])
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let shopId = shopCollection?.shop?[indexPath.item].shopId else { return }
        Utils.topViewController()?.handleShopDetailsPage(shopId: shopId, shopName: shopCollection?.shop?[indexPath.item].shopName)
    }
}

