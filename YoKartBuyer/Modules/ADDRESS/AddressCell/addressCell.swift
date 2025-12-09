//
//  addressCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/10/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class addressCell: UITableViewCell {
   
    @IBOutlet weak var deltedBtn: UIButton!
    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var radioBtn: UIButton!
    @IBOutlet weak var addressTypeLbl: UILabel!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var addressFirstLbl: UILabel!
    @IBOutlet weak var addressSecondLbl: UILabel!
    @IBOutlet weak var cityLbl: UILabel!
    @IBOutlet weak var mobileLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        addressTypeLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        nameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        addressFirstLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        addressSecondLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        cityLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        mobileLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
