//
//  notificationCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/23/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class notificationCell: UITableViewCell {
    @IBOutlet weak var notificationMsgTxt: UILabel!
    @IBOutlet weak var dateTxt: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        notificationMsgTxt.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        dateTxt.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
