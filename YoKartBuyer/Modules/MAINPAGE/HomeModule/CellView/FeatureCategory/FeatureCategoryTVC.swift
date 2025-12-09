//
//  FeatureCategoryTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 19/01/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class FeatureCategoryTVC: UITableViewCell {
   
    private var MAX_ITEM_COUNT = 4
    @IBOutlet weak var featureCollectionView: UICollectionView!
    var categoryCollection: CollectionsCellViewModel?
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        delegateMethod()
        _registerCollectionViewCell()
        contentView.backgroundColor = .appBaggroundColor
    }

    func delegateMethod(){
        featureCollectionView.showsHorizontalScrollIndicator = false
        featureCollectionView.showsVerticalScrollIndicator = false
        featureCollectionView.delegate = self
        featureCollectionView.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        featureCollectionView.showsHorizontalScrollIndicator = false
        featureCollectionView.showsVerticalScrollIndicator = false
        featureCollectionView.register(UINib.init(nibName: "FeatureCategoryCVC", bundle: nil), forCellWithReuseIdentifier: "FeatureCategoryCVC")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupView(model: CollectionsCellViewModel) {
        categoryCollection = model
        featureCollectionView.reloadData()
    }
}

extension FeatureCategoryTVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if (categoryCollection?.category?.count ?? 0) > MAX_ITEM_COUNT {
            return MAX_ITEM_COUNT
        }
      return categoryCollection?.category?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FeatureCategoryCVC", for: indexPath) as! FeatureCategoryCVC
        cell.setupView(model: categoryCollection?.category?[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let categoryId = categoryCollection?.category?[indexPath.item].categoryId else { return }
        let categoryName =  categoryCollection?.category?[indexPath.item].categoryName ?? ""
        Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: categoryId, title: categoryName)
    }
    
}

extension FeatureCategoryTVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
          let width = (collectionView.frame.size.width - 10) / 2
        if categoryCollection?.category?.count ?? 0 > 2{
            return CGSize(width: width, height: (collectionView.frame.size.height-10)/2)
        }else{
            return CGSize(width: width, height: collectionView.frame.size.height)
        }
          
    }
}
