//
//  BrandsCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class BrandsCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var brandImageView: MSBImageView!
    @IBOutlet weak var mainView: MSBView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        mainView.backgroundColor = UIColor.imageViewBackColor
    }
    
    func setupView(model: HomeBrandCellViewModel?) {
        if let url = URL(string: model?.brandImage ?? "") {
            brandImageView.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
    }
}
