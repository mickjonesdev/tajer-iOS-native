//
//  FeatureCategoryTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class FeatureCategoryTableViewCell: UITableViewCell {
   
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var collectionViewHeightAnchor: NSLayoutConstraint!

    //MARK:- Variables
    var categoryCollection: CollectionsCellViewModel?
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        collectionView.backgroundColor = .appBaggroundColor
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
        collectionView.register(UINib.init(nibName: "FeatureCategoryCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "FeatureCategoryCollectionViewCell")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        categoryCollection = model
        collectionView.reloadData()
    }
    
    
}

extension FeatureCategoryTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        var width, height : CGFloat
        
        if Device.IS_IPHONE {
            width = collectionView.frame.width / 3.5
            height = 170
        } else {
            width = (collectionView.frame.width / 6)
            height = 195
        }
        return CGSize(width: width, height: height)
    }
}

//MARK:- Collection View DataSource Method

extension FeatureCategoryTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categoryCollection?.category?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FeatureCategoryCollectionViewCell", for: indexPath) as! FeatureCategoryCollectionViewCell
        cell.setupView(model: categoryCollection?.category?[indexPath.item])
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let categoryId = categoryCollection?.category?[indexPath.item].categoryId else { return }
        let categoryName =  categoryCollection?.category?[indexPath.item].categoryName ?? ""
        Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: categoryId, title: categoryName)
    }
    
    
}

