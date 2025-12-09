//
//  currencyCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class currencyCell: UITableViewCell {
    @IBOutlet weak var radioImage: UIImageView!
    @IBOutlet weak var currencyCodeLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        currencyCodeLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
