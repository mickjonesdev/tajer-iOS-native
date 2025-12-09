//
//  couponsCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/22/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class couponsCell: UITableViewCell {
    @IBOutlet weak var couponImg: UIImageView!
    @IBOutlet weak var discount: UILabel!
   // @IBOutlet weak var couponCode: UILabel!
    @IBOutlet weak var couponCode: PaddingLabel!
    @IBOutlet weak var expireDateLbl: UILabel!
    @IBOutlet weak var infoBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        discount.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        couponCode.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        expireDateLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}


