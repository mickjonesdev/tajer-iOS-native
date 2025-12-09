//
//  LoaderTableCell.swift
//  YoKartBuyer
//
//  Created by SUMIT on 26/07/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class LoaderTableCell: UITableViewCell {
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
