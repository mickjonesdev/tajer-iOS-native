//
//  ProductGroupingCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductGroupingCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var conatinerView: MSBView!
    @IBOutlet weak var moreItemsLbl: UILabel!
    @IBOutlet weak var productImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        moreItemsLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }

}
