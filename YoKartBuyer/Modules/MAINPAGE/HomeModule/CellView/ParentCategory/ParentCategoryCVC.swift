//
//  ParentCategoryCVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 19/01/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ParentCategoryCVC: UICollectionViewCell {
    
    @IBOutlet  weak var categoryImage: UIImageView!
    @IBOutlet weak var categoryName: UILabel!
    @IBOutlet weak var imageBackView: MSBView!
    @IBOutlet weak var imageHeight: NSLayoutConstraint!
    @IBOutlet weak var labelHeight: NSLayoutConstraint!
    @IBOutlet weak var imageTrailing: NSLayoutConstraint!
    @IBOutlet weak var imageLeading: NSLayoutConstraint!
    @IBOutlet weak var imageBottom: NSLayoutConstraint!
    @IBOutlet weak var imageTop: NSLayoutConstraint!
    
    
    let path = UIBezierPath()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        categoryName.backgroundColor = .clear
        contentView.backgroundColor = .homePageBackgroundColor
    }
            
    func setupViews(model: HomeBrandCellViewModel?) {
        imageHeight.constant = 110
        labelHeight.constant = 20
        if let url = URL(string: model?.brandImage ?? "") {
            categoryImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        categoryName.attributedText = model?.brandName?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 11.0)!)
        
        self.imageBackView.layer.borderWidth = 0
        self.imageBackView.layer.borderColor = UIColor.clear.cgColor
        DispatchQueue.main.async { [self] in
            imageTop.constant = 8
            imageBottom.constant = 8
            imageLeading.constant = 8
            imageTrailing.constant = 8
            self.categoryImage.setHalfCorner()
            self.imageBackView.setupImageBackCornerRadius(topRadius: 30, bottomRadius: 15)
        }
    }
    
    func setupView(model: HomeCategoryCellViewModel?) {
        imageHeight.constant = 110
        labelHeight.constant = 20
        if let url = URL(string: model?.categoryImage ?? "") {
            categoryImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        categoryName.attributedText = model?.categoryName?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 11.0)!)
        self.imageBackView.layer.borderWidth = 0
        self.imageBackView.layer.borderColor = UIColor.clear.cgColor
        DispatchQueue.main.async { [self] in
            imageTop.constant = 0
            imageBottom.constant = 0
            imageLeading.constant = 0
            imageTrailing.constant = 0
            self.imageBackView.setupImageBackCornerRadius(topRadius: 30, bottomRadius: 15)
        }
    }
    
    private func setupImageView() {
        categoryImage.layer.masksToBounds = true
    }
}
