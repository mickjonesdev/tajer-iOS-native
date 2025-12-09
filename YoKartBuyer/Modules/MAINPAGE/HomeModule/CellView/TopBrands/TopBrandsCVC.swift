//
//  TopBrandsCVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 25/06/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class TopBrandsCVC: UICollectionViewCell {
    
    @IBOutlet  weak var categoryImage: UIImageView!
    @IBOutlet weak var imageBackView: MSBView!
    @IBOutlet weak var imageHeight: NSLayoutConstraint!
    
    @IBOutlet  weak var bottomCategoryImage: UIImageView!
    @IBOutlet weak var bottomImageBackView: MSBView!
    @IBOutlet weak var bottomImageHeight: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .homePageBackgroundColor
        // Initialization code
    }
    
    func setupViews(topModel: HomeBrandCellViewModel?,bottomModel: HomeBrandCellViewModel?) {
        if let url = URL(string: topModel?.brandImage ?? "") {
            categoryImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        if let url = URL(string: bottomModel?.brandImage ?? "") {
            bottomCategoryImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        
        DispatchQueue.main.async { [self] in
            self.categoryImage.setHalfCorner()
            self.bottomCategoryImage.setHalfCorner()
            self.imageBackView.setupImageBackCornerRadius(topRadius: 30, bottomRadius: 15)
            self.bottomImageBackView.setupImageBackCornerRadius(topRadius: 30, bottomRadius: 15)
        }
        
        if let bottomModel = bottomModel {
            bottomImageBackView.alpha = 1.0
            
        }
        else {
            bottomImageBackView.alpha = 0
        }
    }
}
