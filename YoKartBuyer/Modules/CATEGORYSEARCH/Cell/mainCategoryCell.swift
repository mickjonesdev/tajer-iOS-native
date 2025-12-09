//
//  mainCategoryCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/2/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class mainCategoryCell: UITableViewCell {
    @IBOutlet weak var categoryImg: UIImageView!
    @IBOutlet weak var categoryNameTxt: UILabel!
    @IBOutlet weak var expandArrow: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        expandArrow.tintColor = .black
        categoryNameTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
