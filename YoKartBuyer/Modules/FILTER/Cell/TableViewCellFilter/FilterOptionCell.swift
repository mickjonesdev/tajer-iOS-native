//
//  FilterOptionCell.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 16/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class FilterOptionCell: UITableViewCell {
    
    
   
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
