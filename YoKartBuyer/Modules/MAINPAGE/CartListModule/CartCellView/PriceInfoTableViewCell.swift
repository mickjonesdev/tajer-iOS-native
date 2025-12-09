//
//  PriceInfoTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PriceInfoTableViewCell: UITableViewCell {
    @IBOutlet weak var proceedBtn: MSBButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setupView(amount: String) {
        proceedBtn.setTitleColor(.buttonTextColor, for: .normal)
        proceedBtn.backgroundColor = .buttonbagroundColor
        proceedBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 18.0)
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
