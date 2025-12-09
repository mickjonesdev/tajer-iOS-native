//
//  transactionCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/23/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class transactionCell: UITableViewCell {
    @IBOutlet weak var transIdKeyLbl: UILabel!
    @IBOutlet weak var transidValue: UILabel!
    @IBOutlet weak var transcationType: UILabel!
    @IBOutlet weak var transcationValue: UILabel!
    @IBOutlet weak var transcationComment: UILabel!
    @IBOutlet weak var transcationDate: UILabel!
    @IBOutlet weak var transcationStatus: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        transIdKeyLbl.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold , size: 15.0)!
        transidValue.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 15.0)!
        transcationType.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold , size: 15.0)!
        transcationValue.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 15.0)!
        transcationComment.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)!
        transcationDate.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)!
        transcationStatus.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)!
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
