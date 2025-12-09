//
//  RequestDataValidation.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 15/07/22.
//  Copyright © 2022 FatBit.com. All rights reserved.
//

import Foundation
enum  RequestDataValidationError: Error, LocalizedError {
    case fullNameRequired
    case emailRequired
    case validEmail
    case messageRequired
  
    case multiple([RequestDataValidationError])
    
    var errorDescription: String? {
        switch self {
        case .fullNameRequired:
            return "app_please_enter_your_name".localized
        case .emailRequired:
            return "app_please_enter_your_email_address".localized
        case .messageRequired:
            return "app_please_enter_message".localized
        case .multiple(_):
            return nil
        case .validEmail:
            return "app_please_enter_valid_email".localized
        }
    }
}
