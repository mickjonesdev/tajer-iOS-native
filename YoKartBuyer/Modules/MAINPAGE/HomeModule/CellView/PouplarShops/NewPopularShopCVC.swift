//
//  NewPopularShopCVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 26/05/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class NewPopularShopCVC: UICollectionViewCell {
    //Top
    @IBOutlet weak var topView: MSBView!
    @IBOutlet weak var topShopImage: UIImageView!
    @IBOutlet weak var topShopNowLbl: UILabel!
    @IBOutlet weak var topForwardImage: UIImageView!
    //Bottom
    @IBOutlet weak var bottomView: MSBView!
    @IBOutlet weak var bottomShopImage: UIImageView!
    @IBOutlet weak var bottomShopNowLbl: UILabel!
    @IBOutlet weak var bottomForwardImage: UIImageView!
    
    //StackView Constraint
    @IBOutlet weak var stackTop: NSLayoutConstraint!
    @IBOutlet weak var stackBottom: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func setupView(topModel: HomeShopCellViewModel?,bottomModel:HomeShopCellViewModel?) {
        topView.backgroundColor = .clear
        bottomView.backgroundColor = .clear
//        lblShopName.attributedText = model?.shopNamee
//        lblAddress.attributedText = model?.shopAddress
        topShopNowLbl.attributedText = "app_shop_now".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 13)!)
        bottomShopNowLbl.attributedText = "app_shop_now".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 13)!)
       
        if let url =  topModel?.shopLogo {
            topShopImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        if let url =  bottomModel?.shopLogo {
            bottomShopImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
    }

}
