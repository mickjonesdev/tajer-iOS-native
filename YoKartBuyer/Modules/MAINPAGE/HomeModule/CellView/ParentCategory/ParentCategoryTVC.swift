//
//  ParentCategoryTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 19/01/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ParentCategoryTVC: UITableViewCell {
    
    
    @IBOutlet weak var collectionView: UICollectionView!
   
    
    //MARK:- Variables
    var categoryCollection: CollectionsCellViewModel?
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        collectionView.backgroundColor = .homePageBackgroundColor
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
        collectionView.register(UINib.init(nibName: "ParentCategoryCVC", bundle: nil), forCellWithReuseIdentifier: "ParentCategoryCVC")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        categoryCollection = model
        collectionView.reloadData()
    }
    
    
}

extension ParentCategoryTVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
//        var width, height : CGFloat
//
//        if Device.IS_IPHONE {
//            width = collectionView.frame.width / 3.5
//            height = 170
//        } else {
//
//            height = 195
//        }
        return CGSize(width: 110 , height: 130)
    }
}

//MARK:- Collection View DataSource Method

extension ParentCategoryTVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categoryCollection?.category?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ParentCategoryCVC", for: indexPath) as! ParentCategoryCVC
        cell.setupView(model: categoryCollection?.category?[indexPath.item])
        cell.layoutSubviews()
        cell.layoutIfNeeded()
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let categoryId = categoryCollection?.category?[indexPath.item].categoryId else { return }
        let categoryName =  categoryCollection?.category?[indexPath.item].categoryName ?? ""
        Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: categoryId, title: categoryName)
    }
    
}
