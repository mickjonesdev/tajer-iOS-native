//
//  FeatureCategoryCVC.swift
//  YoKartBuyer
//
//  Created by Modassir on 31/01/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class FeatureCategoryCVC: UICollectionViewCell {

    @IBOutlet weak var featureProductImg: UIImageView!
    @IBOutlet weak var featureProductNameLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    
    func setupView(model: HomeCategoryCellViewModel?) {
        if let url = URL(string: model?.categoryImage ?? "") {
            featureProductImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        featureProductNameLbl.attributedText = model?.categoryName?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!)
    }

}
