//
//  categorycellXib.swift
//  YoKartBuyer
//
//  Created by Mac on 6/13/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class categorycellXib: UITableViewCell {
    @IBOutlet weak var categoryImg: UIImageView!
    @IBOutlet weak var visualView: UIVisualEffectView!
    @IBOutlet weak var categoryType: UILabel!
    @IBOutlet weak var visualLeadingconstant: NSLayoutConstraint!
    @IBOutlet weak var visualtrailingConstant: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
