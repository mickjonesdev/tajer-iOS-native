//
//  PriceDetailsTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PriceDetailsTableViewCell: UITableViewCell {
    @IBOutlet weak var priceDetailKeyLbl: UILabel!
    @IBOutlet weak var priceDetailValueLbl: UILabel!
    @IBOutlet weak var leading: NSLayoutConstraint!
    @IBOutlet weak var trailing: NSLayoutConstraint!
    @IBOutlet weak var mainView: UIView!
    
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
        priceDetailKeyLbl.attributedText = (priceCellVM?.key ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textBlackColor)
        priceDetailValueLbl.attributedText = (priceCellVM?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.textBlackColor)
        
    }
    
    func setupPriceDetailsView(priceCellVm: PriceDetailsCellViewModel?) {
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
            priceDetailValueLbl.textAlignment = .left
        }else {
            priceDetailValueLbl.textAlignment = .right
        }
        
        priceDetailKeyLbl.attributedText = (priceCellVm?.key ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textBlackColor)
        priceDetailValueLbl.attributedText = (priceCellVm?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.textBlackColor)
    }
    
   
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
