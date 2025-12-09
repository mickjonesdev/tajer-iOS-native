//
//  YKApiError.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


enum CodeRelatedAPIError: Error, Equatable {
    case apiFailed
}


enum YKApiError: Error, Equatable {
    case inValidResponse
    case serverError
    case tiomeout
    case noNetwork
    case canceled
    case unauthorized
    case unknown
    case internalError
    case apiFailed(withMessage: String)
    case apiFailedWithResponseCode(code: String)
}

extension YKApiError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .noNetwork:
            return "app_no_network_msg".localized
        case .serverError:
            return "app_something_went_wrong".localized
        case .inValidResponse, .unknown :
            return "app_unknown_error_msg".localized
        case .tiomeout:
            return "app_network_timeout_msg".localized
        case .unauthorized:
            return "app_unauthorised".localized
        case .internalError:
            return "app_internal_error_msg".localized
        case .canceled:
            return "app_cancel".localized
        case .apiFailed(let errMsg):
            return errMsg
        case .apiFailedWithResponseCode(code: let code):
            return code
        }
    }
}

