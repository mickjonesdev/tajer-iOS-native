//
//  OrderListingStatusTblViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/10/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderListingStatusTblViewCell: UITableViewCell {

    @IBOutlet weak var radioImageView: UIImageView!
    @IBOutlet weak var statusLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        statusLbl.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
}
