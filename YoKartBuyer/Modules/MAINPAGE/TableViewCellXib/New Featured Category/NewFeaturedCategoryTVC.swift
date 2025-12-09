//
//  NewFeaturedCategoryTVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 06/06/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class NewFeaturedCategoryTVC: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!

    var categoryCollection: CollectionsCellViewModel?


    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
//        collectionView.backgroundColor = .homePageBackgroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()

    }
    
    private func _collectionviewMethods() {
        // Configure the required item size (REQURED)
        let flowLayout = YZCenterFlowLayout()
        flowLayout.itemSize = CGSize(
            width: UIScreen.main.bounds.width * 0.42,
            height:  630 * 0.3
        )
        flowLayout.animationMode = YZCenterFlowLayoutAnimation.scale(sideItemScale: 0.85, sideItemAlpha: 0.9, sideItemShift: 0.0)
        flowLayout.scrollDirection = .horizontal
        self.collectionView.collectionViewLayout = flowLayout
        
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.register(UINib.init(nibName: "NewFeaturedCategoryCVC", bundle: nil), forCellWithReuseIdentifier: "NewFeaturedCategoryCVC")
    }


    func setupView(model: CollectionsCellViewModel) {
        categoryCollection = model
        collectionView.reloadData()
        if categoryCollection?.category?.count ?? 0 > 1 {
            DispatchQueue.main.async {
                self.collectionView.scrollToItem(at: IndexPath(item: 1, section: 0), at: .centeredHorizontally, animated: true)
            }
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

//MARK: Collection View DataSource Method
extension NewFeaturedCategoryTVC:UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categoryCollection?.category?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NewFeaturedCategoryCVC", for: indexPath) as! NewFeaturedCategoryCVC
        let catgory = categoryCollection?.category?[indexPath.row]
        if let url = URL.init(string: catgory?.categoryImage ?? "") {
            cell.imgView.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder"))
        }
        DispatchQueue.main.async {
            cell.lblBackView.setupImageBackCornerRadius(topRadius: 0, bottomRadius: 8)
            cell.imgView.setupImageBackCornerRadius(topRadius: 40, bottomRadius: 0)
            cell.imgView.layoutSubviews()
            cell.imgView.layoutIfNeeded()
            cell.lblBackView.layoutSubviews()
            cell.lblBackView.layoutIfNeeded()
        }
        cell.categoryNameLbl.attributedText = catgory?.categoryName?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12)!)
        return cell
        
    }
    

    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let categoryId = categoryCollection?.category?[indexPath.item].categoryId else { return }
        let categoryName =  categoryCollection?.category?[indexPath.item].categoryName ?? ""
        Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: categoryId, title: categoryName)
    }
}
