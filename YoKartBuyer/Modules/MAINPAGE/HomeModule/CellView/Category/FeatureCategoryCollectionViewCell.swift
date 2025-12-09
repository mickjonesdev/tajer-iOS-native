//
//  FeatureCategoryCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class FeatureCategoryCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet private weak var categoryImage: MSBImageView!
   
    @IBOutlet private weak var containerView: UIView!

    @IBOutlet weak var categoryName: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        categoryName.backgroundColor = .white
        contentView.backgroundColor = .appBaggroundColor
        containerView.layer.cornerRadius = 10.0
        containerView.layer.borderWidth = 1.0
        containerView.layer.borderColor = UIColor.lightGray.withAlphaComponent(0.5).cgColor
        // Initialization code
    }
    
    func setupView(model: HomeCategoryCellViewModel?) {
        if let url = URL(string: model?.categoryImage ?? "") {
            categoryImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        categoryName.attributedText = model?.categoryName?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!)
    }
}
