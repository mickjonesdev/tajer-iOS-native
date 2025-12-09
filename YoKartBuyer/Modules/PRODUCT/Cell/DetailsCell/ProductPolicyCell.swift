//
//  ProductPolicyCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/6/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ProductPolicyCell: UITableViewCell {
    @IBOutlet weak var policyImage: UIImageView!
    @IBOutlet weak var policyNameTxt: UILabel!
    @IBOutlet weak var warningImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
