//
//  YKChangePswrdManager.swift
//  YoKartBuyer
//
//  Created by Mac on 9/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

protocol ChangePasswordManagerDelegate: AnyObject {
    func changePassword(_manager: YKChangePswrdManager, didChangePswrdSudccessfully message: String)
    func changePassword(_manger : YKChangePswrdManager,didGetErrorType error : YKApiError)
}

class YKChangePswrdManager {
    
    //MARK:- Variables
    
    private weak var delegate : ChangePasswordManagerDelegate?
    
    var changePswrdModel: ChangePasswordModel =  ChangePasswordModel()
    
    //MARK:- INIT
    
    init(withDelegate: ChangePasswordManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- Change Password
    
    func changeUserPassword() {
        YKNetworkHelper().makeAPIRequest(forAPI: .changePassword(withParams: changePswrdModel), successCompletion: { [weak self] (message) in
            guard let self = self else { return }
            self.delegate?.changePassword(_manager: self, didChangePswrdSudccessfully: message ?? "")
        }) { [weak self] (error) in
            guard let self = self else { return }
            self.delegate?.changePassword(_manger: self, didGetErrorType: error)
        }
    }
}

