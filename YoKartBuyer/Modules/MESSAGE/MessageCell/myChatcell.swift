//
//  myChatcell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/12/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class myChatcell: UITableViewCell {
    @IBOutlet weak var mymsgeTxt: UILabel!
    @IBOutlet weak var dateTxt: UILabel!
    @IBOutlet weak var messageView: MSBView!
    @IBOutlet weak var dateView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        mymsgeTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        dateTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 12.0)
      
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
