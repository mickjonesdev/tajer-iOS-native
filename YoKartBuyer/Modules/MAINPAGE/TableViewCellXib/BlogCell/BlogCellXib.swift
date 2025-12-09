//
//  BlogCellXib.swift
//  YoKartBuyer
//
//  Created by Mac on 1/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class BlogCellXib: UICollectionViewCell {
    @IBOutlet weak var blogImage: UIImageView!
    @IBOutlet weak var blogTitle: UILabel!
    @IBOutlet weak var blogDescrption: UILabel!
    @IBOutlet weak var exploreBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        blogTitle.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        blogDescrption.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        exploreBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 12.0)
       exploreBtn.setTitle("+\("app_explore".localized)", for: .normal)
         exploreBtn.setTitleColor(.greemTranstationColor, for: .normal)
        // Initialization code
    }

}


