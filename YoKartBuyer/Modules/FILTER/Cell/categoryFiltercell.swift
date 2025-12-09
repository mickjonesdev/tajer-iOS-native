//
//  categoryFiltercell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/25/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class categoryFiltercell: UITableViewCell {
    @IBOutlet weak var categoryName: UILabel!
    @IBOutlet weak var checkBoxBtn: UIButton!
    @IBOutlet weak var checkBoxImg: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        categoryName.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
