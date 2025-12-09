//
//  PopularProdCategoryCVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 08/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PopularProdCategoryCVC: UICollectionViewCell {

    @IBOutlet weak var vwSelectedCat: MSBView!
    @IBOutlet weak var lblProdCat: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
       // lblProdCat.backgroundColor = .white
        contentView.backgroundColor = .homePageBackgroundColor
        // Initialization code
    }
    
    func setupView(model: HomeCategoryCellViewModel?) {
        lblProdCat.attributedText = model?.categoryName?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.appThemeNavigationColor)
    }
}
