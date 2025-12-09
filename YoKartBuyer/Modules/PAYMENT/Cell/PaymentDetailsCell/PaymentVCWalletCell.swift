//
//  PaymentVCWalletCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/25/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol useWalletMoneyDelegate: AnyObject {
    func useWalletmount(_ RewardCellVC: PaymentVCWalletCell,useWallet : Int,paymentMethodId : String,selectedIndx : Int)
}

class PaymentVCWalletCell: UITableViewCell {
    @IBOutlet weak var checkBoxBtn: UIButton!
    @IBOutlet weak var rewardBalanceLabel: UILabel!
    
    //MARK:- Variables
    var walletDelegate : useWalletMoneyDelegate?
    var isWallet = 0
    
    override func awakeFromNib() {
        super.awakeFromNib()
        rewardBalanceLabel.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        checkBoxBtn.tintColor = .lightGray
        // Initialization code
    }
    
    func setUpWalletView(paymentData : PaymentSummeryModel?) {
        self.rewardBalanceLabel.text = "app_apply_wallet_credit".localized + ": " + (paymentData?.displayUserWalletBalance)!
    }

    @IBAction func checkboxbtnPress(_ sender: Any) {
        if isWallet == 0 {
            checkBoxBtn.setImage(UIImage(named: "checkbox"), for: .normal)
            checkBoxBtn.tintColor = UIColor.greemTranstationColor
            isWallet = 1
            walletDelegate?.useWalletmount(self, useWallet: isWallet, paymentMethodId: "",selectedIndx: 0)
        } else {
            checkBoxBtn.setImage(UIImage(named: "uncheck_box"), for: .normal)
            checkBoxBtn.tintColor = UIColor.lightGray
            isWallet = 0
            walletDelegate?.useWalletmount(self, useWallet: isWallet, paymentMethodId: "",selectedIndx: 1000)
        }
       
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
