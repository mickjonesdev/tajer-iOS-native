//
//  OrderReviewTableViewCellSection.swift
//  YoKartBuyer
//
//  Created by Mac on 11/9/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewTableViewCellSection: UITableViewCell {
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var shopNameLbl: UILabel!
    @IBOutlet weak var addItemDetailLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.containerView.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        self.containerView.layer.cornerRadius = 10
        shopNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        addItemDetailLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
