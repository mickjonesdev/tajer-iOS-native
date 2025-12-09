//
//  TestimonialTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class TestimonialTableViewCell: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    //MARK:- Variables
    var testmonialCollection: CollectionsCellViewModel?
    
    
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
        collectionView.register(UINib.init(nibName: "TestimonialCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "TestimonialCollectionViewCell")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        testmonialCollection = model
        collectionView.reloadData()
    }
    
    
}

extension TestimonialTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.contentSize.width / 1.5)
        print(width)
        return CGSize(width: 350, height: 400)
    }
    
}

//MARK:- Collection View DataSource Method

extension TestimonialTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return testmonialCollection?.testmonials?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TestimonialCollectionViewCell", for: indexPath) as! TestimonialCollectionViewCell
        cell.setupView(model: testmonialCollection?.testmonials?[indexPath.item])
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let testmonials = testmonialCollection?.testmonials?[indexPath.item]
        Utils.topViewController()?.openClientReviewDetailsPage(clientReviewCellVm: testmonials)
    }
}

