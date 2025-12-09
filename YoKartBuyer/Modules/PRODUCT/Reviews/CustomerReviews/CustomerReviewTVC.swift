//
//  CustomerReviewTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 22/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class CustomerReviewTVC: UITableViewCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}
