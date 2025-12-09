//
//  OrderReviewGroupProductTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/12/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewGroupProductTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var shippingChargeLbl: UILabel!
    @IBOutlet weak var truckImage: UIImageView!
    @IBOutlet weak var shippingLabelHeight: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
         _registerCollectionViewCell()
       _setupCollectionViewMethods()
    }
    
    //MARK:- Variables
    
    var productCellVm: ShippingReviewProductItemViewModel?
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    private func _setupCollectionViewMethods() {
        self.collectionView.dataSource = self
        self.collectionView.delegate = self
    }
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "ProductGroupingCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductGroupingCollectionViewCell")
    }
    
    
    func setupView(productCellVm: ShippingReviewProductItemViewModel?) {
        self.productCellVm = productCellVm
        
        let isphysicalProducts = productCellVm?.products?.first(where: {$0.isPhysicalProduct == "1"})
        
        if isphysicalProducts != nil {
            truckImage.isHidden = false
            shippingLabelHeight.constant = 35
            truckImage.tintColor = .greemTranstationColor
            shippingChargeLbl.attributedText = "\(productCellVm?.shippingRates?.first?.mshipapi_label ?? "") (\(productCellVm?.chargesCost ?? "0.0"))".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
        } else {
            truckImage.isHidden = true
            shippingLabelHeight.constant = 0
        }
         collectionView.reloadData()
    }
    
}


//MARK:- CollectionView Delegate Methods

extension OrderReviewGroupProductTableViewCell: UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 40, height: 40)
    }
    
}

//MARK:- CollectionView dataSource Method

extension OrderReviewGroupProductTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return productCellVm?.products?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductGroupingCollectionViewCell", for: indexPath) as! ProductGroupingCollectionViewCell
        let productModel = productCellVm?.products?[indexPath.item]
        
        cell.productImage.sd_setImage(with: productModel?.productImage, placeholderImage: nil, options: [], progress: nil, completed: nil)
        
        return cell
    }
}
