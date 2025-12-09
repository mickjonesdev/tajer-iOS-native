//
//  ColorVariantCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/10/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ColorVariantCollectionViewCell: UICollectionViewCell {
   
    @IBOutlet weak var containerView: MSBView!
    @IBOutlet weak var colorView: MSBView!
    @IBOutlet weak var optionLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setupColorOptionsUI(optionsVM: Values) {
        let isAvailable = optionsVM.isAvailable == "1"
        let isSelected = optionsVM.isSelected == "1"
        colorView.backgroundColor = hexStringToUIColor(hex: optionsVM.optionvalue_color_code ?? "FFFFF")
        optionLbl.attributedText = optionsVM.optionvalue_name?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!)
        isUserInteractionEnabled = isAvailable
        
        if isAvailable {
            containerView.layer.borderColor = UIColor.white.cgColor
        } else {
            containerView.backgroundColor = UIColor.gray.withAlphaComponent(0.4)
        }
        containerView.layer.borderColor = isSelected ? UIColor.systemGreen.cgColor : UIColor.white.cgColor
    }

}
