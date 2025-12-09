//
//  TimescheduleCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/7/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class TimescheduleCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var scedularView: UIView!
    @IBOutlet weak var timeSlotLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        timeSlotLbl.font = UIFont.appFont(.NunitoSansRegular, size: 11.0)
    }
}
