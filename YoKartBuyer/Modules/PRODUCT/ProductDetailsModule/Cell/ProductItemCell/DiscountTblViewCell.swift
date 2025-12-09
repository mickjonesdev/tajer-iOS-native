//
//  DiscountTblViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class DiscountTblViewCell: UITableViewCell {
    
    @IBOutlet weak var discountCollectioNView: UICollectionView!
    
    //MARK:- variables
    var volumDiscount : [VolumeDiscountRows] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        discountCollectioNView.dataSource = self
        discountCollectioNView.delegate = self
        // Initialization code
    }
    
    func setupVolumDiscountView(discountModel cellVM : [VolumeDiscountRows]) {
        volumDiscount = cellVM
        discountCollectioNView.reloadData()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- Collection View Delegate Methods

extension DiscountTblViewCell : UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
           let width = collectionView.frame.size.width
           return CGSize(width: width, height: 120)
    }
    
}

//MARK:- Collection View DataSource Method

extension DiscountTblViewCell : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return volumDiscount.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DiscountCollectionViewCell", for: indexPath) as! DiscountCollectionViewCell
        cell.discountLbl.text = "app_volume_discount".localized
        guard let minumQuantity = volumDiscount[indexPath.item].voldiscount_min_qty else { return cell }
        if let discountPrec = volumDiscount[indexPath.item].voldiscount_percentage?.toDouble {
           let discountPrceStr =  (String(format: "%.0f", discountPrec))
            cell.discountDescLbl.text = "\("app_buy".localized) \(minumQuantity) \("app_or_more".localized) \("app_get".localized) \(discountPrceStr)% \("app_discount".localized)"
        }
        return cell
    }
    
   
}


