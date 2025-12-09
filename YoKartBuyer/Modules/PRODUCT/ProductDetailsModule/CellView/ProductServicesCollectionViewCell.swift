//
//  ProductServicesCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/14/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductServicesCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var serviceIcon: UIImageView!
    @IBOutlet weak var serviceLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        serviceLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 12.0)
    }

}
