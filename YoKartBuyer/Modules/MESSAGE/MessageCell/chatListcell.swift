//
//  chatListcell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/12/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class chatListcell: UITableViewCell {
    @IBOutlet weak var userImage: MSBImageView!
    @IBOutlet weak var usernameTxt: UILabel!
    @IBOutlet weak var lastMsgTxt: UILabel!
    @IBOutlet weak var dateTxt: UILabel!
    
    @IBOutlet weak var lblSubject: UILabel!
    @IBOutlet weak var lblSub: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        usernameTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        dateTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 12.0)
        lastMsgTxt.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        lblSubject.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        lblSub.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
        lblSub.textColor = .black
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
