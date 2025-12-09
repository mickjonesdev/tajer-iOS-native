//
//  FaQCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 12/18/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class FaQCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var categoryTitle: UILabel!
    @IBOutlet weak var faQContentLbl: UILabel!
    @IBOutlet weak var forwardIcon: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        categoryTitle.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        faQContentLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        forwardIcon.tintColor = .appThemeNavigationColor
        if let image = UIImage.init(named: "forward") {
            forwardIcon.image = image.setColor(with: .appThemeNavigationColor)
        }
    }

}
