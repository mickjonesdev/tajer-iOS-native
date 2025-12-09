//
//  OrderReviewItemFooterView.swift
//  YoKartBuyer
//
//  Created by Mac on 8/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewItemFooterView: UITableViewCell {
    @IBOutlet weak var shippingImg: UIImageView!
    @IBOutlet weak var ShippingLabel: UILabel!
    @IBOutlet weak var expandBtn: UIButton!
    @IBOutlet weak var detailsLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        ShippingLabel.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        detailsLabel.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupView() {
        var detailsTxt: String = ""
        detailsTxt += "Shipping Method - ShipStatio API\n"
        detailsTxt += "Shipping Provided - Fedex" + "\n"
        detailsTxt += "UPS WorldWide Expedited($100.00)"
        detailsLabel.text = detailsTxt
    }
    
}
