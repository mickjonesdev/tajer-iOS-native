//
//  WriteOrderReviewTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 12/7/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos

class WriteOrderReviewTableViewCell: UITableViewCell {
    @IBOutlet weak var writeReviewLbl: UILabel!
    @IBOutlet weak var lblReviewTitle: UILabel!
    @IBOutlet weak var ratingView: CosmosView!
    var prod_rating : String? 
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        lblReviewTitle.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        writeReviewLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
        writeReviewLbl.underLine()
        writeReviewLbl.text = "app_write_a_review".localized
        lblReviewTitle.text = "app_rating".localized
        ratingView?.rating = Double(prod_rating ?? "0.0")!
        ratingView.isUserInteractionEnabled = true
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
