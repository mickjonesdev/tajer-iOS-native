//
//  VariantOptionsHeaderView.swift
//  YoKartBuyer
//
//  Created by Mac on 8/10/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class VariantOptionsHeaderView: UITableViewCell {
    @IBOutlet weak var varientHeaderLbl: UILabel!
    @IBOutlet weak var containerView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        varientHeaderLbl.font = UIFont.appFont(.NunitoSansBold, size: 19.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
