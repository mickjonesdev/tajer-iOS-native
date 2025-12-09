//
//  OrderReviewItemTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewItemTableViewCell: UITableViewCell {
    
    //MARK:- IBOutlets
    @IBOutlet private weak var productImageView: MSBImageView!
    @IBOutlet private weak var sellproductTitle: UILabel!
    @IBOutlet private weak var productOptionLbl: UILabel!
    @IBOutlet private weak var sellProductPriceLbl: UILabel!
    
    //MARK:- Variables
    
    var currency: String?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        sellproductTitle.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        productOptionLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
      //  sellProductPriceLbl.font = UIFont.appFont(.NunitoSansExtraBold, size: 16.0)
    }
    
    
    func setupView(productVm: PickupCartOrederProductCellViewModel?) {
        productImageView.sd_setImage(with: productVm?.productImage, placeholderImage: nil, options: [], progress: nil, completed: nil)
        sellproductTitle.text = productVm?.title
        productOptionLbl.text = productVm?.options
      //  sellProductPriceLbl.text = "\(productVm?.sellProductPrice ?? "0.00")"
        
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
