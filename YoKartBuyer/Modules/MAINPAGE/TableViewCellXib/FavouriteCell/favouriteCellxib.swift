//
//  favouriteCellxib.swift
//  YoKartBuyer
//
//  Created by Mac on 6/6/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos

class favouriteCellxib: UITableViewCell {
    
    //MARK:- ValurType IBOutlets
    @IBOutlet weak var addtoCartBtn: MSBButton!
    @IBOutlet weak var originalPriceLbl: UILabel!
    @IBOutlet weak var priceLbl: UILabel!
    @IBOutlet weak var discountLbl: UILabel!
    @IBOutlet weak var productImage: UIImageView!
    @IBOutlet weak var productname: UILabel!
    @IBOutlet weak var ratingView: CosmosView!
    @IBOutlet weak var detailsLblTxt: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
         _setupUI()
    }
    
    private func _setupUI(){
        addtoCartBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        productname.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        originalPriceLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        priceLbl.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
        discountLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        detailsLblTxt.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
