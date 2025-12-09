//
//  ProductServicesTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 07/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ProductServicesTVC: UITableViewCell {

    @IBOutlet weak var imgVwService: UIImageView!
    @IBOutlet weak var lblServiceTitle: UILabel!
    
    
    var productServiceModel:ProductPolicies?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupPolicyDataUI(policy cellVM : ProductPolicies,index : Int) {
//        let serviceArray = cellVM.filter({$0.shippingRatesDetail?.country_name == nil })
//        productServiceModel = serviceArray
        
        
        if let url = URL(string: BASE_URL + (cellVM.icon ?? "")) {
            imgVwService.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
      //  lblServiceTitle.text = cellVM.title
        lblServiceTitle.attributedText = cellVM.title?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textBlackColor)
//        let serviceRate = cellVM.filter({$0.shippingRatesDetail?.country_name != nil})
//        serviceRates = serviceRate
//         setupUI()
    }
    
}
