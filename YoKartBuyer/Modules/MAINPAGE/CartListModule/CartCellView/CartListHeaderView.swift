//
//  CartListHeaderView.swift
//  YoKartBuyer
//
//  Created by Mac on 7/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class CartListHeaderView: UITableViewCell {
    @IBOutlet weak var storeView: UIView!
    @IBOutlet weak var storeNameLbl: UILabel!
    @IBOutlet weak var missingCartView: UIView!
    @IBOutlet weak var carterrorIssueLbl: UILabel!
    @IBOutlet weak var stackViewLeadingContant: NSLayoutConstraint!
    @IBOutlet weak var stackViewtrailingConstant: NSLayoutConstraint!
    @IBOutlet weak var storeViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var btnCross: UIButton!
    @IBOutlet weak var lblShipAndPickEntireOrder: UILabel!
    
    @IBOutlet weak var btnShipPick: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
}
