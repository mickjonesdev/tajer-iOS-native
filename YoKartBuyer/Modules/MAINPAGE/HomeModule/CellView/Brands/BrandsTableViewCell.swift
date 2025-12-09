//
//  BrandsTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class BrandsTableViewCell: UITableViewCell {
    @IBOutlet weak var collectionView: UICollectionView!
    private var MAX_ITEM_COUNT = 6
    //MARK:- Variables
    var brandCollection: CollectionsCellViewModel?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
    }
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "BrandsCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "BrandsCollectionViewCell")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        brandCollection = model
        collectionView.reloadData()
    }
}

extension BrandsTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.width / 3
        return CGSize(width: (collectionView.frame.width-20)/3, height: (collectionView.frame.width-20)/3)
    }
}

//MARK:- Collection View DataSource Method

extension BrandsTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if (brandCollection?.brand?.count ?? 0) > MAX_ITEM_COUNT {
            return MAX_ITEM_COUNT
        }
        return brandCollection?.brand?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BrandsCollectionViewCell", for: indexPath) as! BrandsCollectionViewCell
        cell.setupView(model: brandCollection?.brand?[indexPath.item])
        DispatchQueue.main.async {
            cell.mainView.setupImageBackCornerRadius(topRadius: 30, bottomRadius: 10)
            cell.mainView.layoutSubviews()
            cell.mainView.layoutIfNeeded()
            cell.brandImageView.layer.cornerRadius = cell.brandImageView.frame.width/2
            cell.brandImageView.clipsToBounds = true
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let brandId = brandCollection?.brand?[indexPath.item].brandId else { return }
        let titleStr = brandCollection?.brand?[indexPath.item].brandName ?? ""
        Utils.topViewController()?.openAllProductListPage(type: .brandList, id: brandId, title: titleStr)
    }
    
}

