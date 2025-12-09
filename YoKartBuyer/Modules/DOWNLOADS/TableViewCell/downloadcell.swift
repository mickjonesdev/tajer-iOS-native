//
//  downloadcell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class downloadcell: UITableViewCell {
    @IBOutlet weak var filenameTxt: UILabel!
    @IBOutlet weak var invoiceTxt: UILabel!
    @IBOutlet weak var downloadtimeKey: UILabel!
    @IBOutlet weak var downloadValueTxt: UILabel!
    @IBOutlet weak var downloadCountKey: UILabel!
    @IBOutlet weak var downloadCountTxt: UILabel!
    @IBOutlet weak var expireonTxt: UILabel!
    @IBOutlet weak var expireDateValuetxt: UILabel!
    @IBOutlet weak var downloadBtn: MSBButton!
    @IBOutlet weak var productTypeImg: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupStaticKey()
        // Initialization code
    }
    
    func setupStaticKey() {
        filenameTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 18)
        invoiceTxt.font = UIFont.appFont(.NunitoSansRegular, size: 16)
        downloadValueTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15)
        downloadCountTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15)
        expireDateValuetxt.font = UIFont.appFont(.NunitoSansRegular, size: 15)
        
        downloadtimeKey.attributedText = "app_download_times".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15)!, range: nil)
        downloadCountKey.attributedText = "app_download_count".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15)!, range: nil)
        expireonTxt.attributedText = "app_expiry_date".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15)!, range: nil)
        downloadBtn.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 15.0)
        downloadBtn.setTitle("", for: .normal)
     }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
