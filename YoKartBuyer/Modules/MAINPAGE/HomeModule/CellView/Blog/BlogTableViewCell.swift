//
//  BlogTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class BlogTableViewCell: UITableViewCell {
   
    @IBOutlet weak var collectionView: UICollectionView!
    
    //MARK:- Variables
    var blogCollection: CollectionsCellViewModel?
    
    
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
        collectionView.register(UINib.init(nibName: "BlogDetailsCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "BlogDetailsCollectionViewCell")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        blogCollection = model
        collectionView.reloadData()
    }
    
    
}

extension BlogTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 300, height: 300)
    }
    
}

//MARK:- Collection View DataSource Method

extension BlogTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return blogCollection?.blogList?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BlogDetailsCollectionViewCell", for: indexPath) as! BlogDetailsCollectionViewCell
        cell.setupUIData(model: blogCollection?.blogList?[indexPath.item])
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        Utils.topViewController()?.openBlogDetailsPage(blogID: blogCollection?.blogList?[indexPath.item].blogId ?? "", blogName:blogCollection?.blogList?[indexPath.item].blogTitleStr ?? "")
    }
    
    
}

