//
//  OptionsCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OptionsCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var optionView: MSBView!
    @IBOutlet weak var optionLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        optionLabel.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }
}
