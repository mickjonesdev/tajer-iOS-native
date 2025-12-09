//
//  PaymnetVCRewardPointCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/25/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol rewardsPointDelegate: AnyObject {
    func useRewardsPont(_ RewardCellVC: PaymnetVCRewardPointCell,isUseReward : Int,useRewardAmount : String)
}

class PaymnetVCRewardPointCell: UITableViewCell {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    @IBOutlet weak var applyBtn: UIButton!
    @IBOutlet weak var rewardPointTxt: UITextField!
    @IBOutlet weak var rewardLabel: UILabel!
    
    
    
    //MARK:- Variables
    var rewardsDelegate : rewardsPointDelegate?
    var isUseRewardPoint = 0
    var rewardAmt = ""
    var paymentDataModel : PaymentSummeryModel?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setUpRewardsPointView(paymentData : PaymentSummeryModel?) {
        rewardPointTxt.placeholder = "app_reward_point".localized
        paymentDataModel = paymentData
        if isUseRewardPoint == 0 {
          rewardPointTxt.isUserInteractionEnabled = true
          applyBtn.setTitle("app_apply".localized, for: .normal)
          applyBtn.setTitleColor(UIColor.lightGray, for: .normal)
        } else  {
            rewardPointTxt.isUserInteractionEnabled = false
            applyBtn.setTitle("app_remove".localized, for: .normal)
            applyBtn.setTitleColor(UIColor.appThemeNavigationColor, for: .normal)
        }
        rewardLabel.attributedText = "\(paymentData?.canBeUseRP ?? "") of \(paymentData?.rewardPoints ?? "") \("app_rewards_ptn_available_for_this_order".localized) (\(paymentData?.canBeUseRPAmt ?? "")) ".toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!)
     }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func ApplyBtnPress(_ sender: Any) {
        if rewardPointTxt.isEmpty {
            currentViewController?.showToast(withMessage: "app_please_enter_valid_reward_point".localized)
            return
        }
        if rewardPointTxt.text?.toInt == nil {
            currentViewController?.showToast(withMessage: "app_please_enter_valid_reward_point".localized)
            return
        }
        
        guard let rewardPointApply  = rewardPointTxt.text?.toDouble else {
            return
        }
        
        guard let rewardPoint = paymentDataModel?.canBeUseRP?.toDouble else {
            return
        }
        
       // guard let useRewardPoint = Int(rewardPoint) else { return }
        
        if rewardPointApply > rewardPoint {
            currentViewController?.showToast(withMessage: "app_please_enter_valid_reward_point".localized)
            return
        }

        
        rewardsDelegate?.useRewardsPont(self, isUseReward: isUseRewardPoint, useRewardAmount: rewardPointTxt.text ?? "")
    }
}


