//
//  shopreviewCell.swift
//  YoKartBuyer
//
//  Created by Anjali on 09/09/21.
//  Copyright © 2021 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos

class shopreviewCell: UITableViewCell {
    @IBOutlet weak var usernameTxt: UILabel!
    @IBOutlet weak var subjectTxt: UILabel!
    @IBOutlet weak var messageTxt: UILabel!
    @IBOutlet weak var helpfulbtn: UIButton!
    @IBOutlet weak var nothelpfulBtn: UIButton!
    @IBOutlet weak var ratingView: CosmosView!
    @IBOutlet weak var likeImg: UIImageView!
    @IBOutlet weak var helpfulLbl: UILabel!
    @IBOutlet weak var unlikeImg: UIImageView!
    @IBOutlet weak var nothelpfulLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        usernameTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        subjectTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        messageTxt.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        helpfulLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        nothelpfulLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
