//
//  otherUserchatcell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/12/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class otherUserchatcell: UITableViewCell {
    @IBOutlet weak var otherUserChatTxt: UILabel!
    @IBOutlet weak var timeTXt: UILabel!
    
    @IBOutlet weak var vwMsgBackGround: MSBView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        otherUserChatTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        timeTXt.font = UIFont.appFont(.NunitoSansSemiBold, size: 12.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
