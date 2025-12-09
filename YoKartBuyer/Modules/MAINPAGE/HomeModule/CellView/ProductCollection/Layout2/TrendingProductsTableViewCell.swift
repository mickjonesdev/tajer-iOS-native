//
//  TrendingProductsTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class TrendingProductsTableViewCell: UITableViewCell {
   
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
    
    func setupView(model: CollectionsCellViewModel,_cartItemCount: String) {
        productCollection = model
        cartItemCount = _cartItemCount
        collectionView.reloadData()
    }
    
    
}

extension TrendingProductsTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let screenWidth = collectionView.frame.size.width
        let miniumWidth = CGFloat(180)
        let createMiniumCell = screenWidth / miniumWidth
        let createMiniumCellCount = Int(createMiniumCell)
        let widthAfterpadding = (screenWidth - CGFloat(15 * createMiniumCellCount))
        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
        return CGSize(width: ((collectionView.frame.size.width-10)/2) - 10, height: collectionView.frame.size.height)
      //  let width = (collectionView.frame.size.width - 30) / 2
        //return CGSize(width: width, height: 260)
    }
    
}

//MARK:- Collection View DataSource Method

extension TrendingProductsTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return productCollection?.products?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TrendingProductItemCollectionViewCell", for: indexPath) as! TrendingProductItemCollectionViewCell
        //cell.wishListBtn.tag = indexPath.item
        cell.contentView.layer.cornerRadius = 8
        cell.contentView.layer.masksToBounds = true
        
        cell.setupView(model: productCollection?.products?[indexPath.item], _cartItemCount: cartItemCount)
        
        cell.notAvliableView.isHidden = true
        cell.soldOutContainerView.isHidden = true
        cell.btnSoldOut.isHidden = true
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productId = productCollection?.products?[indexPath.item].productModel?.selprod_id else { return }
        let productName = productCollection?.products?[indexPath.item].sellproductTitle?.string ?? ""
        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productName, delegate: productDetailDelegate, homeProductModel: productCollection?.products?[indexPath.item])
    }
}
