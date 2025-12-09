//
//  CategoriesRowCell.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 16/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class CategoriesRowCell: UITableViewCell {
    
    
    @IBOutlet weak var subCategoryLblleadingAnchor: NSLayoutConstraint!
    @IBOutlet weak var categoryLbl: UILabel!
    @IBOutlet weak var ExpandBtn: UIButton!
    @IBOutlet weak var containerView: UIView!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
