//
//  rateListCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/10/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class rateListCell: UITableViewCell {
    @IBOutlet weak var tiitleLbl: UILabel!
    @IBOutlet weak var rateValue: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        tiitleLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        rateValue.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
