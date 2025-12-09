//
//  PendingReviewCellxib.swift
//  YoKartBuyer
//
//  Created by Mac on 10/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos

class PendingReviewCellxib: UICollectionViewCell {
    @IBOutlet weak var productNameTxt: UILabel!
    @IBOutlet weak var productOptionTxt: UILabel!
    @IBOutlet weak var ratingView: CosmosView!
    
    @IBOutlet weak var productRating: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        productNameTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        productOptionTxt.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        ratingView.isUserInteractionEnabled = false
    }

}
