//
//  BrowseCategoryCell.swift
//  YoKartBuyer
//
//  Created by Mac on 12/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class BrowseCategoryCell: UITableViewCell {
    @IBOutlet weak var categoryImage: UIImageView!
    @IBOutlet weak var categoryName: UILabel!
    @IBOutlet weak var expandImg: UIImageView!
    @IBOutlet weak var btnNextSubCategory: UIButton!
    @IBOutlet weak var mainView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        //mainView.semanticContentAttribute = .forceRightToLeft
        //btnNextSubCategory.semanticContentAttribute = .forceRightToLeft
       // categoryName.semanticContentAttribute = .forceRightToLeft
       // expandImg.semanticContentAttribute = .forceRightToLeft
        expandImg.tintColor = .black
        
       // btnNextSubCategory.transform = CGAffineTransform.identity
       // categoryName.transform = CGAffineTransform.identity
      //  expandImg.transform = CGAffineTransform.identity
        
      //  mainView.transform = CGAffineTransform.identity
        
        categoryName.font = UIFont.appFont(.NunitoSansMedium, size: 14.0)
    }

}
