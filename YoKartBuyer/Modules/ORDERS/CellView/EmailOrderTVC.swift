//
//  EmailOrderTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 05/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class EmailOrderTVC: UITableViewCell {

    @IBOutlet weak var lblEmail: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        lblEmail.font = UIFont.appFont(.NunitoSansMedium, size: 12.0)
        lblEmail.textColor = UIColor.appThemeNavigationColor
        lblEmail.text = "app_email_order_receipt".localized
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
