//
//  brandsFiltercell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/25/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class brandsFiltercell: UITableViewCell {
    @IBOutlet weak var brandName: UILabel!
    @IBOutlet weak var checkBoxImg: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        brandName.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
