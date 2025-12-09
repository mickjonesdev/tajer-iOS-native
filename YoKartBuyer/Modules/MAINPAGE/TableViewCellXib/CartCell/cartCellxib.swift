//
//  cartCellxib.swift
//  YoKartBuyer
//
//  Created by Mac on 6/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos

class cartCellxib: UITableViewCell {
    @IBOutlet weak var productnameTxt: UILabel!
    @IBOutlet weak var categoryTxt: UILabel!
    @IBOutlet weak var productPriceLbl: UILabel!
    @IBOutlet weak var sellPriceLbl: UILabel!
    @IBOutlet weak var discounTLbl: UILabel!
    @IBOutlet weak var productImg: UIImageView!
    @IBOutlet weak var ratingView: CosmosView!
    @IBOutlet weak var incrementBtn: UIButton!
    @IBOutlet weak var decrementBtn: UIButton!
    @IBOutlet weak var quantityLbl: MSBLabel!
    @IBOutlet weak var subTotalTxt: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        productnameTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        categoryTxt.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        productPriceLbl.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
        sellPriceLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        discounTLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        quantityLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        subTotalTxt.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
