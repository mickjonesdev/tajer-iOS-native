//
//  ViewSellerDetailsCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/20/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ViewSellerDetailsCell: UITableViewCell {
    @IBOutlet weak var shopNameTxt: UILabel!
    @IBOutlet weak var currentPriceTxt: UILabel!
    @IBOutlet weak var orginalPriceTxt: UILabel!
    @IBOutlet weak var discountTxt: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
