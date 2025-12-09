//
//  ProductDescriptionCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductDescriptionCell: UITableViewCell {
    
    //MARK:- IBOulets
    @IBOutlet weak var productDesLbl: UILabel!
    @IBOutlet weak var viewMoreInfoBtn: UIButton!
    
    //MARK:- Variables
    var productDetailsInfo: SingleProductModel?
        
    override func awakeFromNib() {
        super.awakeFromNib()
        productDesLbl.numberOfLines = 3
        productDesLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)

        viewMoreInfoBtn.setAttributedTitle("app_view_more_info".localized.htmlStringToAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!), for: .normal)
        viewMoreInfoBtn.underline()
        viewMoreInfoBtn.tintColor = .userAunteticationPageColor
        viewMoreInfoBtn.setTitleColor(.userAunteticationPageColor, for: .normal)
        // Initialization code
    }
    
    

    @IBAction func viewMoreInfoBtnPress(_ sender: Any) {
        Utils.topViewController()?.openProductOtherInfoPage(productInfo: productDetailsInfo)
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
