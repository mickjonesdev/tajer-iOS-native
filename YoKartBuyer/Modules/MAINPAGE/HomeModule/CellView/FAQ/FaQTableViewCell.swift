//
//  FaQTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 12/18/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class FaQTableViewCell: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet var collectionViewHeightAnchor : NSLayoutConstraint!
    
    var faQViewModel: CollectionsCellViewModel?
    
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
        collectionView.register(UINib.init(nibName: "FaQCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "FaQCollectionViewCell")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        faQViewModel = model
        collectionView.reloadData()
    }
    
    
}

extension FaQTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.frame.size.width / 2.0)
        print(width)
        return CGSize(width: width - 6, height: 85.0)
    }
}

//MARK:- Collection View DataSource Method

extension FaQTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return faQViewModel?.faqList?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FaQCollectionViewCell", for: indexPath) as! FaQCollectionViewCell
        let faQCellVm = faQViewModel?.faqList?[indexPath.item]
        cell.categoryTitle.attributedText = faQCellVm?.faqCategory
        cell.faQContentLbl.attributedText = faQCellVm?.faqDesc // Need to update this parameter with count
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
         let faQCellVm = faQViewModel?.faqList?[indexPath.item]
        Utils.topViewController()?.openFaqPage(selectedId: faQCellVm?.faqModel?.faqcat_id ?? "")
        //openFaqDetailsPage(faQCellVm: faQCellVm)
    }
}

