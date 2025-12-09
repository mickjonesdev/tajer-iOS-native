//
//  YKRequestDataManager.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 15/07/22.
//  Copyright © 2022 FatBit.com. All rights reserved.
//

import Foundation


protocol RequestDataManagerDelegate: AnyObject {
    func requestDataManger(_manager: YKRequestDataManager, didSentContactRequestSuccessfully message: String)
    func requestDataManger(_manager: YKRequestDataManager, didGetErrorWithMessage error: YKApiError)
}


class YKRequestDataManager {
    
    //MARK:- Variables
    
   private weak var delegate: RequestDataManagerDelegate?
    
   var requestDataModel : RequestDataModel = RequestDataModel()
    
    init(withDelegate: RequestDataManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- APIs Integrations
    
    func submitRequestDataForm() {
        YKNetworkHelper().makeAPIRequest(forAPI: .submitRequestDataForm(requestDataModel: requestDataModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.requestDataManger(_manager: self, didSentContactRequestSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.requestDataManger(_manager: self, didGetErrorWithMessage: error)
        }
    }
    
}
