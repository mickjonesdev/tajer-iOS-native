//
//  categoryTypecell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class categoryTypecell: UICollectionViewCell {
    @IBOutlet weak var categoryTypeLbl: UILabel!
    @IBOutlet weak var selectedView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        categoryTypeLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }
}
