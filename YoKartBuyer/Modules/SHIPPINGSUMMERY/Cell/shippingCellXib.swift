//
//  shippingCellXib.swift
//  YoKartBuyer
//
//  Created by Mac on 7/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class shippingCellXib: UITableViewCell {
    @IBOutlet weak var productImage: UIImageView!
    @IBOutlet weak var shippingFreeLbl: UILabel!
    @IBOutlet weak var productNameLbl: UILabel!
    @IBOutlet weak var shopNameLbl: UILabel!
    @IBOutlet weak var quantityLbl: UILabel!
    @IBOutlet weak var priceLbl: UILabel!
    @IBOutlet weak var shippingLbl: UILabel!
    @IBOutlet weak var optionLabel: UILabel!
    @IBOutlet weak var shippingheight: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        productNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        shopNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        optionLabel.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)

        quantityLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        priceLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        shippingLbl.font = UIFont.appFont(.NunitoSansRegular, size: 11.0)
        shippingFreeLbl.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
