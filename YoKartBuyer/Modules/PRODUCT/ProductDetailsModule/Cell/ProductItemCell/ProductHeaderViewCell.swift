//
//  ProductHeaderViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/22/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductHeaderViewCell: UITableViewCell {
    @IBOutlet weak var hederLabel: UILabel!
    @IBOutlet weak var viewAllBtn: UIButton!
    @IBOutlet weak var btnShowLessMore: UIButton!
    @IBOutlet weak var imgShowLessMore: UIImageView!
    @IBOutlet weak var lblShowLessMore: UILabel!
    @IBOutlet weak var viewShowLessMore: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        //viewAllBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        hederLabel.font = UIFont.appFont(.NunitoSansBold, size: 17.0)

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
