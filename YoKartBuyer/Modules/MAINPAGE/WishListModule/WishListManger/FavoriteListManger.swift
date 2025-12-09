//
//  FavoriteListManger.swift
//  YoKartBuyer
//
//  Created by Mac on 8/18/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
//import RecaptchaEnterprise

class CommonManger {
    
//    var recaptchaClient: RecaptchaClient?

    func fetchcountryListing(completion: @escaping (YKApiError?, Countries?) -> ()) {
        APIHelper.makeAPIRequest(forAPI: .fetchCountryList, responseType: Countries.self) { response in
            switch response {
                
            case .error(error: let error):
                completion(error, nil)
            case .success(responseData: let responseData, responseMessage: _):
                if let response = responseData {
                    completion(nil, response)
                }
            }
        }
    }
    
    func sendOTP(phoneCode: String, phoneNumber: String,completion: @escaping (YKApiError?, OTPSentModel?) -> ()) {
//        getRecaptchaToken { token in
//            guard let recaptchaToken = token else { return }
            APIHelper.makeAPIRequest(forAPI: .verifyAddressPhoneNumber(phone_code: phoneCode, phone_number: phoneNumber/*,captchaToken: recaptchaToken*/), responseType: OTPSentModel.self) { response in
                switch response {
                    
                case .error(error: let error):
                    completion(error, nil)
                case .success(responseData: let responseData, responseMessage: let responseMessage):
                    let otpModel = OTPSentModel(isVerified: false, msg: responseMessage, status: true)
                    if responseData == nil {
                        completion(nil,otpModel)
                    }
                    else {
                        completion(nil,responseData)
                    }
                }
            }
//        }
    }
    
//    func getRecaptchaToken(completion: @escaping (String?) -> ()) {
//        Task {
//            do {
//                self.recaptchaClient = try await Recaptcha.fetchClient(withSiteKey: "6LdTt0srAAAAAItpIKX54itniWEHx8zuabkSJCdk")
//                guard let recaptchaClient = recaptchaClient else {
//                    print("RecaptchaClient creation failed.")
//                    return
//                }
//                Task {
//                    do {
//                        let token = try await recaptchaClient.execute(withAction: RecaptchaAction.login)
//                        print(token)
//                        completion(token)
//                    } catch let error as RecaptchaError {
//                        print(error.errorMessage)
//                        completion(nil)
//                    }
//                }
//            } catch let error as RecaptchaError {
//                print("RecaptchaClient creation error: \(String(describing: error.errorMessage)).")
//            }
//        }
//    }
}
