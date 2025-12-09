//
//  SizeVariantCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/10/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class SizeVariantCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var containerView: MSBView!
    @IBOutlet weak var optionLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setupSizeOptionsUI(optionsVM: Values) {
        let isAvailable = optionsVM.isAvailable == "1"
        let isSelected = optionsVM.isSelected == "1"
        optionLbl.attributedText = optionsVM.optionvalue_name?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
        isUserInteractionEnabled = isAvailable
        containerView.layer.borderColor = isAvailable ? UIColor.white.cgColor : UIColor.systemRed.cgColor
        containerView.alpha = isAvailable ? 1 : 0.4
        containerView.backgroundColor = isSelected ? UIColor.systemGreen : UIColor.white
        optionLbl.textColor = isSelected ? UIColor.white : UIColor.userAunteticationPageColor
     }
    


}
