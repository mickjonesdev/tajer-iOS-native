//
//  CustomNotificationCell.swift
//  YoKartBuyer
//
//  Created by Mac on 5/20/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class CustomNotificationCell: UITableViewCell {

    @IBOutlet weak var headerTxt: UILabel!
    @IBOutlet weak var descTxt: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        headerTxt.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)
        descTxt.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
