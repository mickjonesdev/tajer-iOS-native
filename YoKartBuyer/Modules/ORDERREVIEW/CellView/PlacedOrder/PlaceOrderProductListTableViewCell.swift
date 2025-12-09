//
//  PlaceOrderProductListTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/20/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PlaceOrderProductListTableViewCell: UITableViewCell {
   
    @IBOutlet private weak var productImage: MSBImageView!
    @IBOutlet private weak var sellProductTitle: UILabel!
    @IBOutlet private weak var optionsLbl: UILabel!
    @IBOutlet private weak var storeNameLbl: UILabel!
    @IBOutlet weak var containerView: MSBView!
    @IBOutlet weak var quanityLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setUpProductListCellUI(productVm: OrderProductListingCellViewModel?) {
        sellProductTitle.attributedText = productVm?.productTitle?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        optionsLbl.attributedText = productVm?.options?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
        storeNameLbl.attributedText = productVm?.shopName?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
        quanityLbl.attributedText = productVm?.orderQuanity?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!)
        
        if let url = URL(string: productVm?.productImage ?? "") {
             productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
