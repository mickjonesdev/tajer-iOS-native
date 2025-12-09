//
//  paymentGatwayCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/2/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class paymentGatwayCell: UITableViewCell {
    @IBOutlet weak var radioBtnActn: UIButton!
    @IBOutlet weak var payMethodNameTxt: UILabel!
    @IBOutlet weak var paymentMethodImg: UIImageView!
    @IBOutlet weak var selectWallet: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        payMethodNameTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
