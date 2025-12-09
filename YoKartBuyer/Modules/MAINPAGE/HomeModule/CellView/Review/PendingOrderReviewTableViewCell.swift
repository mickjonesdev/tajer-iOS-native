//
//  PendingOrderReviewTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PendingOrderReviewTableViewCell: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    //MARK:- Variables
    var pendingReviewCollection: CollectionsCellViewModel?
    
    
    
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
        collectionView.register(UINib.init(nibName: "PendingOrderReviewCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "PendingOrderReviewCollectionViewCell")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        pendingReviewCollection = model
        collectionView.reloadData()
    }
    
    
}

extension PendingOrderReviewTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: 150)
    }
    
}

//MARK:- Collection View DataSource Method

extension PendingOrderReviewTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return pendingReviewCollection?.pendingReview?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PendingOrderReviewCollectionViewCell", for: indexPath) as! PendingOrderReviewCollectionViewCell
        cell.contentView.layer.cornerRadius = 8
        cell.contentView.layer.masksToBounds = true
        cell.setupView(reviewModel: pendingReviewCollection?.pendingReview?[indexPath.item])
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
       let reviewProduct = pendingReviewCollection?.pendingReview?[indexPath.item]
        Utils.topViewController()?.openReviewPage(reviewModel: reviewProduct)
    }
    
    
}
