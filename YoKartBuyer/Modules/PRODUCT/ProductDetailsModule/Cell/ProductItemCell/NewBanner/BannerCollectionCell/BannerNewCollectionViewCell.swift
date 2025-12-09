//
//  BannerNewCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 3/17/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit
import SDWebImage
class BannerNewCollectionViewCell: UICollectionViewCell {
    @IBOutlet private weak var bannerImageView: MSBImageView!
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    func setupBannerView(model: Banners?) {
        bannerImageView.sd_imageIndicator = SDWebImageActivityIndicator.grayLarge
        if let url = URL(string: model?.banner_image_url ?? "") {
            bannerImageView.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            bannerImageView.layer.cornerRadius = 12.0
        }
    }
}
