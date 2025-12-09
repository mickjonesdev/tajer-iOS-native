//
//  NewFeaturedCategoryCVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 06/06/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class NewFeaturedCategoryCVC: UICollectionViewCell {
    
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var lblBackView: UIView!
    @IBOutlet weak var categoryNameLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.layoutIfNeeded() // Force layout
        lblBackView.setupImageBackCornerRadius(topRadius: 0, bottomRadius: 10)
        imgView.setupImageBackCornerRadius(topRadius: 40, bottomRadius: 0)

    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        lblBackView.setupImageBackCornerRadius(topRadius: 0, bottomRadius: 10)
        imgView.setupImageBackCornerRadius(topRadius: 40, bottomRadius: 0)

    }
}
