//
//  HomeSponsoredTblViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class HomeSponsoredTblViewCell: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    //MARK:- Variables
    var productCollection: CollectionsCellViewModel?
    var productDetailDelegate: NewProductDetailPageVCDelegate?
    var cartItemCount = ""

    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.register(UINib.init(nibName: "TrendingProductItemCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "TrendingProductItemCollectionViewCell")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        productCollection = model
        collectionView.reloadData()
    }
    
    
}

extension HomeSponsoredTblViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if Device.IS_IPHONE {
            let width = (collectionView.frame.size.width - 30) / 2
            return CGSize(width: width, height: 285)
        } else {
            let width = (collectionView.frame.size.width - 60) / 4
            return CGSize(width: width, height: 285)
        }
    }
    
}

//MARK:- Collection View DataSource Method

extension HomeSponsoredTblViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return productCollection?.products?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TrendingProductItemCollectionViewCell", for: indexPath) as! TrendingProductItemCollectionViewCell
        cell.contentView.layer.cornerRadius = 8
        cell.contentView.layer.masksToBounds = true
        cell.setupView(model: productCollection?.products?[indexPath.item], _cartItemCount: cartItemCount)
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productId = productCollection?.products?[indexPath.item].productModel?.selprod_id else { return }
        let productName = productCollection?.products?[indexPath.item].sellproductTitle?.string ?? ""
        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productName, delegate: productDetailDelegate, homeProductModel: productCollection?.products?[indexPath.item])
    }
    
    
}
