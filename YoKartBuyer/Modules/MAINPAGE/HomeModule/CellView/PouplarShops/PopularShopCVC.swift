//
//  PopularShopCVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 07/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PopularShopCVC: UICollectionViewCell {
    
    @IBOutlet weak var viewBack: MSBView!
    @IBOutlet weak var imgVwShop: MSBImageView!
    @IBOutlet weak var lblShopName: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var btnShop: UIButton!
 
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        btnShop.isUserInteractionEnabled = false
    }
    
    func setupView(model: HomeShopCellViewModel?) {
        lblShopName.attributedText = model?.shopNamee
        lblAddress.attributedText = model?.shopAddress
        btnShop.setTitle("app_shop_now".localized, for: .normal)
       
        if let url =  model?.shopLogo {
            imgVwShop.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
    }

    @IBAction func actionShopBtn(_ sender: Any) {
        
        
    }
}
