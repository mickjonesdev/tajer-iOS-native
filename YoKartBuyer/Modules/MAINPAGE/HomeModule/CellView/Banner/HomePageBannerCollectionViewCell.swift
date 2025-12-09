//
//  HomePageBannerCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/18/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class HomePageBannerCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var bannerImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    func setupView(model: BannerCellViewModel?) {
        if let url = URL(string: model?.bannerImage ?? "") {
            bannerImage.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder") , options: [], progress: nil, completed: nil)
        }
    }
}
