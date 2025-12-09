//
//  homeCategoryCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class homeCategoryCell: UICollectionViewCell {
  
    @IBOutlet weak var categoryImage: MSBImageView!
    @IBOutlet weak var categoryName: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        categoryName.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
    }

}
