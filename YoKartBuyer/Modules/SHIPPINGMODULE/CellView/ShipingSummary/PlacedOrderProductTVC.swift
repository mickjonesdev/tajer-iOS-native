//
//  PlacedOrderProductTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 31/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PlacedOrderProductTVC: UITableViewCell {
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var productImage: MSBImageView!
    @IBOutlet weak var productNamelbl: UILabel!
    @IBOutlet weak var optionsLbl: UILabel!
    @IBOutlet weak var viewLayer: UIView!
    @IBOutlet weak var sellProductPriceLbl: UILabel!
    @IBOutlet weak var viewLayerBottom: UIView!
    @IBOutlet weak var shopNameLbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        self.productImage.layer.cornerRadius = 10
        self.productImage.layer.borderWidth = 1
        self.productImage.layer.borderColor = UIColor.lightGrayColor.cgColor
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setupDataPickupCartOrederComplete(model: OrderProductListingCellViewModel?) {
//           self.contentView.backgroundColor = .white
//           self.contentView.layer.cornerRadius = 10
            if let url = URL(string: model?.productImage ?? ""){
                self.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
            self.productNamelbl.attributedText = model?.productTitle?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
            self.optionsLbl.attributedText = model?.options?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        let colorGray = hexStringToUIColor(hex: "#808080")
        let qtyKey = "app_qty".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(colorGray)
        let qtyValue = ":\(model?.productVm?.op_qty ?? "0")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(colorGray)
        qtyKey.append(qtyValue)
        self.sellProductPriceLbl.attributedText = qtyKey
        
        let soldByKey = "app_sold_by".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 11.0)!).addForgroundColor(colorGray)
        let shopNameValue = ":\(model?.shopName ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(colorGray)
        soldByKey.append(shopNameValue)
        self.shopNameLbl.attributedText = soldByKey

        
        }
}
