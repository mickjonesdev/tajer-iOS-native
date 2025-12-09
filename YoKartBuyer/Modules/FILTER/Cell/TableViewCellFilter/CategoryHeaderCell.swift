//
//  CategoryHeaderCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/10/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit


class CategoryHeaderCell: UITableViewCell {
   
    @IBOutlet weak var selectCategorystaticLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectCategorystaticLabel.attributedText = "app_select_category".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
