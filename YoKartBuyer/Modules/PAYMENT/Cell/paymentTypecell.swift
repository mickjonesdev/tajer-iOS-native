//
//  paymentTypecell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/19/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class paymentTypecell: UICollectionViewCell {
    @IBOutlet weak var paymentimageView: UIImageView!
    @IBOutlet weak var paymentTypenametxt: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        paymentTypenametxt.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
    }
}
