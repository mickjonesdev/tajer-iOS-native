//
//  shopCellXib.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class shopCellXib: UICollectionViewCell {
    @IBOutlet weak var shopImg: MSBImageView!
    @IBOutlet weak var shopNameLbl: UILabel!
    @IBOutlet weak var addressLbl: UILabel!
    @IBOutlet weak var ratingLbl: UILabel!
    @IBOutlet weak var ratingImg: UIImageView!
    @IBOutlet weak var shopBtn: MSBButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        shopNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        addressLbl.font = UIFont.appFont(.NunitoSansRegular, size: 10.0)
        ratingLbl.font = UIFont.appFont(.NunitoSansRegular, size: 10.0)
        shopBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 11.0)
        
    }

}
