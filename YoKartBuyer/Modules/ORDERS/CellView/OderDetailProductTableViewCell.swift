//
//  OderDetailProductTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OderDetailProductTableViewCell: UITableViewCell {
    @IBOutlet weak var productImage: MSBImageView!
    @IBOutlet weak var productName: UILabel!
    @IBOutlet weak var storeName: UILabel!
    @IBOutlet weak var productQty: UILabel!
    @IBOutlet weak var optionsLbl: UILabel!
    var productCombinedPrice: NSMutableAttributedString?
    @IBOutlet weak var lblSold: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        _setupFont()
    }
    
    private func _setupFont() {
        productName.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        storeName.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        lblSold.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        productQty.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        optionsLbl.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        
//        storeName.textColor = .lightGrayColor
    }
    
    
    func setupView(orderItemDetails: ChildOrderDetail?) {
        productName.text = orderItemDetails?.op_selprod_title
        lblSold.text = "app_sold_by".localized + " : "
        storeName.text = orderItemDetails?.op_shop_name

        let qtykey =  "\(orderItemDetails?.op_qty ?? "") | \(orderItemDetails?.op_selprod_options ?? "")"
        productQty.text = "app_qty".localized + " : "  + qtykey

      
        let space = " ".toAttributedString()
        let discountedPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(orderItemDetails?.op_unit_price ?? "")")
        productCombinedPrice = discountedPrice?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice?.append(space)

        
        if orderItemDetails?.op_unit_price != "" && orderItemDetails?.op_unit_price != orderItemDetails?.op_selprod_price  {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: orderItemDetails?.op_selprod_price ??  "" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textLightColor)
            productCombinedPrice?.append(originalPrice)
            productCombinedPrice?.append(space)
            
        }
        optionsLbl.attributedText = productCombinedPrice
        
        if let url = URL(string : orderItemDetails?.product_image_url ?? "") {
            productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        
    }
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
