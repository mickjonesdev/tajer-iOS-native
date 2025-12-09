//
//  NewCategoryTableCell.swift
//  YoKartBuyer
//
//  Created by SUMIT on 28/04/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class NewCategoryTableCell: UITableViewCell {

    @IBOutlet weak var categoryImage: UIImageView!
    @IBOutlet weak var categoryNameLbl: UILabel!
    @IBOutlet weak var selectedView: MSBView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var imageBackView: MSBView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
