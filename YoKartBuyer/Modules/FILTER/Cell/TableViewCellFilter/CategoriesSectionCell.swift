//
//  CategoriesSectionCell.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 16/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class CategoriesSectionCell: UITableViewCell {
    
    @IBOutlet weak var imgCheckBox: UIImageView!
    
    @IBOutlet weak var sectionNameLbl: UILabel!
   
    @IBOutlet weak var subCategoryLblleadingAnchor: NSLayoutConstraint!
    @IBOutlet weak var ExpandBtn: UIButton!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
