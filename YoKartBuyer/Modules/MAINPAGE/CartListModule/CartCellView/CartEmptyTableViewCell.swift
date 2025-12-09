//
//  CartEmptyTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 12/21/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class CartEmptyTableViewCell: UITableViewCell {
    
    //MARK:- Outlets
    
    @IBOutlet weak var headerLbl: UILabel!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var shopNowBtn: MSBButton!
    
    //MARK:- Public Properties
    
    var didClickOnShowNow: (()-> Void)? = nil
    
    //MARK:- View Lifecycle
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _setUpcartEmptyView()
    }
    
    
    private func _setUpcartEmptyView() {
        headerLbl.attributedText = "app_your_cart_is_empty".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 16.0)!)
        containerView.backgroundColor = .appBaggroundColor
        shopNowBtn.setTitle("app_shop_now".localized, for: .normal)
        shopNowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        shopNowBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        shopNowBtn.backgroundColor = UIColor.buttonbagroundColor
    }

    @IBAction func shopNowBtnPress(_ sender: Any) {
        didClickOnShowNow?()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
