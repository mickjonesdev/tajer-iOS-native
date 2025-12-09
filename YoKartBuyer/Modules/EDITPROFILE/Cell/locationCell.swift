//
//  locationCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/26/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class locationCell: UITableViewCell {
    @IBOutlet weak var locationLblTxt: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        locationLblTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
