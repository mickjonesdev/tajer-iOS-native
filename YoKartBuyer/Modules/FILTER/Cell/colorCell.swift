//
//  colorCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/25/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class colorCell: UICollectionViewCell {
    @IBOutlet weak var checkboxImage: UIImageView!
    @IBOutlet weak var optionTxt: UILabel!
    @IBOutlet weak var mainView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        optionTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        // Initialization code
    }
}
