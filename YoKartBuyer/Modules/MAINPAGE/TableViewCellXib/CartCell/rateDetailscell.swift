//
//  rateDetailscell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class rateDetailscell: UITableViewCell {
    
    @IBOutlet weak var keyLbl: UILabel!
    @IBOutlet weak var valueLbl: UILabel!
    
    
   override func awakeFromNib() {
        super.awakeFromNib()
    keyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    valueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
