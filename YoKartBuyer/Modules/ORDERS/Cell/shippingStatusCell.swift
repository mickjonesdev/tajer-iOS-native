//
//  shippingStatusCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/29/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class shippingStatusCell: UITableViewCell {

    @IBOutlet weak var noteTxt: UILabel!
    @IBOutlet weak var dateStausTxt: UILabel!
    @IBOutlet weak var statusTxt: UILabel!
    @IBOutlet weak var statusMainImg: UIImageView!
    @IBOutlet weak var statusLineImg: UIImageView!
    @IBOutlet weak var trackingNumberLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        statusTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
        noteTxt.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        dateStausTxt.font = UIFont.appFont(.NunitoSansRegular, size: 10.0)
        trackingNumberLabel.font = UIFont.appFont(.NunitoSansRegular, size: 11.0)
        _setUpImage()
    }

    private func _setUpImage(){
        statusLineImg.tintColor = UIColor.appThemeNavigationColor
        statusMainImg.tintColor = UIColor.appThemeNavigationColor
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
