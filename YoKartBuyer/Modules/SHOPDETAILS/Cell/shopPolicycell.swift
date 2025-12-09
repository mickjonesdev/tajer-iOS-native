//
//  shopPolicycell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class shopPolicycell: UITableViewCell {
    @IBOutlet weak var policynameTxt: UILabel!
    @IBOutlet weak var policyMsgeTxt: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        policynameTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        policyMsgeTxt.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
