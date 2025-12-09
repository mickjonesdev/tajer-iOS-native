//
//  amountDetailscell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class amountDetailscell: UITableViewCell {
    @IBOutlet weak var priceKeyLbl: UILabel!
    @IBOutlet weak var priceValueLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        priceKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        priceValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
