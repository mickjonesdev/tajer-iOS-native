//
//  FeatureProductsTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class FeatureProductsTableViewCell: UITableViewCell {
    @IBOutlet weak var collectionView: UICollectionView!
    
    //MARK:- Variables
    var productCollection: CollectionsCellViewModel?
    var productDetailDelegate: NewProductDetailPageVCDelegate?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "FeatureProductItemCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "FeatureProductItemCollectionViewCell")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        productCollection = model
        collectionView.reloadData()
    }
    
    
}

extension FeatureProductsTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        var width: CGFloat = 0
        
        if Device.IS_IPHONE {
            //width = collectionView.frame.size.width - 30
            width = (collectionView.frame.size.width / 1.3) - 20
        } else {
             width = (collectionView.frame.size.width / 2) - 20
        }
        return CGSize(width: width, height: collectionView.frame.height)
    }
    
}

//MARK:- Collection View DataSource Method

extension FeatureProductsTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return productCollection?.products?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FeatureProductItemCollectionViewCell", for: indexPath) as! FeatureProductItemCollectionViewCell
        cell.setupView(model: productCollection?.products?[indexPath.item])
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

