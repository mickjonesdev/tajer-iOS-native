//
//  resonCellxib.swift
//  YoKartBuyer
//
//  Created by Mac on 7/16/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class resonCellxib: UITableViewCell {
    @IBOutlet weak var radioImg: UIImageView!
    @IBOutlet weak var resonTxt: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        resonTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
