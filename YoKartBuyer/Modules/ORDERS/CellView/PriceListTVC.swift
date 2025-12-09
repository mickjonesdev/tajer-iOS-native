//
//  PriceListTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 05/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PriceListTVC: UITableViewCell {

    @IBOutlet weak var priceDetailKeyLbl: UILabel!
    @IBOutlet weak var priceDetailValueLbl: UILabel!
    
    @IBOutlet weak var vwLine: UIView!
    
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
//        priceDetailKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
//        priceDetailValueLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
        //contentView.backgroundColor = defaultBackgroundColor
        // Initialization code
    }
    
    func setupView(priceCellVM: PriceDetail?) {
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
            priceDetailValueLbl.textAlignment = .left
        }else {
            priceDetailValueLbl.textAlignment = .right
        }
        priceDetailKeyLbl.attributedText = (priceCellVM?.key ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textGray)
        priceDetailValueLbl.attributedText = (priceCellVM?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.textBlackColor)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
