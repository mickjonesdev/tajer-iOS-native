//
//  linkcell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class linkcell: UITableViewCell {

    @IBOutlet weak var invoiceTxt: UILabel!
    @IBOutlet weak var downloadtimeKey: UILabel!
    @IBOutlet weak var downloadValueTxt: UILabel!
    @IBOutlet weak var downloadCountKey: UILabel!
    @IBOutlet weak var downloadCountTxt: UILabel!
    @IBOutlet weak var expireonTxt: UILabel!
    @IBOutlet weak var expireDateValuetxt: UILabel!
    @IBOutlet weak var linkLblTxt: MSBLabel!
    @IBOutlet weak var linkBtn: UIButton!
    @IBOutlet weak var productImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupStaticKey()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupStaticKey() {
        invoiceTxt.font = UIFont.appFont(.NunitoSansRegular, size: 16)
        downloadValueTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15)
        downloadCountTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15)
        expireDateValuetxt.font = UIFont.appFont(.NunitoSansRegular, size: 15)
        
        downloadtimeKey.attributedText = "app_download_times".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15)!, range: nil)
        downloadCountKey.attributedText = "app_download_count".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15)!, range: nil)
        expireonTxt.attributedText = "app_expiry_date".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15)!, range: nil)
        linkBtn.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 15.0)
    }
}
