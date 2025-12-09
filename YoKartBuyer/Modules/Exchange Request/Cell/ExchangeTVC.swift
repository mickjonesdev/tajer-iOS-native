//
//  ExchangeTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 23/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class ExchangeTVC: UITableViewCell {

    @IBOutlet weak var productNameTxt: UILabel!
    @IBOutlet weak var orderDateTxt: UILabel!
    @IBOutlet weak var resonTxt: UILabel!
    @IBOutlet weak var invoiceIDTxt: UILabel!
    @IBOutlet weak var statusLbl: MSBLabel!
    @IBOutlet weak var productImg: UIImageView!
    @IBOutlet weak var userreturnComment: UILabel!
    @IBOutlet weak var btnDropDown: UIButton!
    @IBOutlet weak var containerStackView: UIStackView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        productNameTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        orderDateTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 12.0)
        invoiceIDTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)

        resonTxt.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        statusLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        userreturnComment.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}
