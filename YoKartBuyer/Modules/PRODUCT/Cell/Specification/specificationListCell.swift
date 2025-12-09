//
//  specificationListCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/8/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class specificationListCell: UITableViewCell {
    @IBOutlet weak var specificationTypeTx: UILabel!
    @IBOutlet weak var specificationValueTxt: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
