//
//  moneyCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/23/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class moneyCell: UICollectionViewCell {
    @IBOutlet weak var priceTxt: MSBLabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        priceTxt.font = UIFont.appFont(DefaultFont.NunitoSansRegular
                                       , size: 17.0)!
    }
}
