//
//  PaymentSummaryHeaderViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PaymentSummaryHeaderViewCell: UITableViewCell {
    @IBOutlet weak var hedareLabel: UILabel!
    @IBOutlet weak var addNewCardBtn: UIButton!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var viewBackground: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.viewBackground.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        self.viewBackground.layer.cornerRadius = 10
        hedareLabel.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        hedareLabel.textColor = .buttonTextColor
        addNewCardBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
    }
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
