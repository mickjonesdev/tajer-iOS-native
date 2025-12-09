//
//  MiddleBannerCVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 07/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class MiddleBannerCVC: UICollectionViewCell {

    @IBOutlet weak var bannerImage: MSBImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
   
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
