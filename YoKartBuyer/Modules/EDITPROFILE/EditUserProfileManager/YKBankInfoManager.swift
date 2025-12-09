//
//  YKBankInfoManager.swift
//  YoKartBuyer
//
//  Created by Mac on 9/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


protocol YKBankInfoManagerDelegate: AnyObject {
    func bankInfo(_manager: YKBankInfoManager, didAddBankInfoSuccessfully message: String)
    func bankInfo(_manger : YKBankInfoManager,didGetErrorType error : YKApiError)
}


class YKBankInfoManager {
    
    var bankInfoModel: UserBankInfoModel = UserBankInfoModel()
    
    var delegate: YKBankInfoManagerDelegate?
    
    init(withDelegate: YKBankInfoManagerDelegate) {
        self.delegate = withDelegate
    }
    
    
    //MARK:- Update BankInfo
    
    func updateBankInfo() {
        YKNetworkHelper().makeAPIRequest(forAPI: .updateBankDetails(bankInfoDetailsModel: bankInfoModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.bankInfo(_manager: self, didAddBankInfoSuccessfully: message?.localizedDescription ?? "")
        }) { [weak self] (error) in
            guard let self = self else { return }
            self.delegate?.bankInfo(_manger: self, didGetErrorType: error)
        }
    }
    
}
