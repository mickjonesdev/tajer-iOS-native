//
//  DiscountCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class DiscountCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var discountImgView: UIImageView!
    @IBOutlet weak var discountLbl: UILabel!
    @IBOutlet weak var discountDescLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        discountLbl.font = UIFont.appFont(.NunitoSansBold, size: 20.0)
        discountDescLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }
}
