//
//  rewardsCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/22/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class rewardsCell: UITableViewCell {
    @IBOutlet weak var rewardsTypeLbl: UILabel!
    @IBOutlet weak var rewardPoint: UILabel!
    @IBOutlet weak var expireDate: UILabel!
    @IBOutlet weak var addedDate: UILabel!
    @IBOutlet weak var addedDateValueLbl: UILabel!
    @IBOutlet weak var expireDateLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        rewardsTypeLbl.font = UIFont.appFont(.NunitoSansBold, size: 20.0)
        rewardPoint.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        expireDate.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        
        addedDate.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        addedDateValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        expireDateLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)

    }
    
    func setupView(rewardsListData: RewardPointsStatement?) {
        rewardPoint.text = rewardsListData?.urp_comments
        addedDate.text = "app_added_date".localized
        addedDateValueLbl.text = rewardsListData?.urp_date_added
        let expireDATE = rewardsListData?.urp_date_expiry
        expireDate.text = "app_expiry_date".localized
        
        if expireDATE == "" || expireDATE == "0000-00-00"{
            expireDateLbl.text =  "app_n_a".localized
        }
        else{
            expireDateLbl.text = expireDATE
        }
        let points = rewardsListData?.urp_points
        
        if (points?.contains("-"))!{
            rewardsTypeLbl.text = points
            rewardsTypeLbl.textColor = .redThemeColor
        }
        else{
            rewardsTypeLbl.text = "+" + points!
            rewardsTypeLbl.textColor = .greemTranstationColor
        }
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
