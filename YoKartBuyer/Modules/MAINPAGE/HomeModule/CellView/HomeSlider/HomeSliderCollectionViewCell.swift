//
//  HomeSliderCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import SDWebImage
class HomeSliderCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var layoutTrilingImg: NSLayoutConstraint!
    @IBOutlet weak var layoutLeadingImg: NSLayoutConstraint!
    @IBOutlet weak var bannerImageView: MSBImageView!
    @IBOutlet weak var imgViewBottom: NSLayoutConstraint!
    @IBOutlet weak var imgViewTop: NSLayoutConstraint!
    
    var passColor: ((UIColor) -> ())?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        bannerImageView.contentMode = .scaleToFill
        // Initialization code
    }
    
    func setupView(model: SliderCellViewModel?,index: Int? = nil) {
        if let url = URL(string: model?.slideImage ?? "") {
            bannerImageView.sd_imageIndicator = SDWebImageActivityIndicator.grayLarge
            bannerImageView.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: { [self] image,_,_,_ in
                if let dominant = image?.extractDominantColor() {
                        self.passColor?(dominant)
                }
            })
        }
    }
    func setupBannerView(model: Banners?) {
        if let url = URL(string: model?.banner_image_url ?? "") {
            bannerImageView.sd_imageIndicator = SDWebImageActivityIndicator.grayLarge
            bannerImageView.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
    }
}
