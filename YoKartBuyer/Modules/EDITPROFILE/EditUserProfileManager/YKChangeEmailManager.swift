//
//  YKChangeEmailManager.swift
//  YoKartBuyer
//
//  Created by Mac on 9/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol ChangeEmailManagerDelegate: AnyObject {
    func changeEmail(_manager: YKChangeEmailManager, didChangeEmailSuccessfully message: String)
    func changeEmail(_manger : YKChangeEmailManager,didGetErrorType error : YKApiError)
}

class YKChangeEmailManager {
    
    //MARK:- Variables
    
    private weak var delegate : ChangeEmailManagerDelegate?
    
    var emailFormModel: ChangeEmailModel =  ChangeEmailModel()
    
    //MARK:- INIT
    
    init(withDelegate: ChangeEmailManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- Change Email
    
    func changeUserEmail(email:String) {
        YKNetworkHelper().makeAPIRequest(forAPI: .userChangeEmail(emailFormModel: emailFormModel, email: email), successCompletion: { [weak self] (message) in
            guard let self = self else { return }
            self.delegate?.changeEmail(_manager: self, didChangeEmailSuccessfully: message ?? "")
        }) { [weak self] (error) in
            guard let self = self else { return }
            self.delegate?.changeEmail(_manger: self, didGetErrorType: error)
        }
    }
    
    
}
