//
//  YKNetworkHelper.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import Moya
import SwiftyJSON

var APIHelper: YKNetworkHelper {
    return YKNetworkHelper()
}

enum YKAPIResult<T> where T : Decodable {
    case error(error: YKApiError)
    case success(responseData: T?, responseMessage: ApiResponseMessage?)
}
typealias APIProgressValue = Double
typealias YKAPIRequest = Moya.Cancellable
typealias ApiResponseMessage = String
typealias JSONModel = JSON

class YKNetworkHelper {
    
    fileprivate let provider = MoyaProvider<YKApiProvider>()
    
    @discardableResult
    func makeAPIRequest<T>(forAPI apiProvider: YKApiProvider, responseType type: T.Type, progressValue: ((APIProgressValue)-> ())? = nil, APICompletion cb: @escaping (_ result: YKAPIResult<T>)->())-> YKAPIRequest where T : Decodable {
        let request = provider.requestNormal(apiProvider, callbackQueue: nil, progress: { (progressResponse) in
            progressValue?(progressResponse.progress)
        }) { (result) in
            switch result {
            case .success(let response):
                #if( DEBUG )
                print(String(data: response.data, encoding: .utf8) ?? "Nillllll")
                if let json = try? JSON(data: response.data) {
                    print(json.dictionaryObject?.prettyPrintedJSON ?? "")
                }
                #endif
                do {
                    let responseBody = try YKAPIResponseBaseModel(data: response.data)
                    if let bodyData = responseBody.bodyData {
                        let decodeData = try JSONDecoder().decode(type, from: bodyData)
                        cb(.success(responseData: decodeData, responseMessage: responseBody.responseMessage))
                    } else {
                        cb(.success(responseData: nil, responseMessage: responseBody.responseMessage))
                    }
                } catch let error {
                    print(error)
                    cb(.error(error: (error as? YKApiError) ?? YKApiError.serverError))
                }
            case .failure(let error):
                print("Api Error:", error)
                let errorType = self.getErrorType(withError: error)
                if errorType != .canceled {
                    cb(.error(error: errorType))
                }
            }
        }
        return request
    }
    
    @discardableResult
    func makeAPIRequest(forAPI apiProvider: YKApiProvider, progressValue: ((APIProgressValue)-> ())? = nil, successCompletion : @escaping (_ responseMsg: ApiResponseMessage?)->(), errorCompletion : @escaping (_ error: YKApiError)->() )-> Cancellable {
        let request = provider.requestNormal(apiProvider, callbackQueue: nil, progress: { (progressResponse) in
            progressValue?(progressResponse.progress)
        }) { (result) in
            switch result {
            case .success(let response):
                #if( DEBUG )
                if let json = try? JSON(data: response.data) {
                    print(json.dictionaryObject?.prettyPrintedJSON ?? "")
                }
                #endif
                do {
                    let responseBody = try YKAPIResponseBaseModel(data: response.data)
                    successCompletion(responseBody.responseMessage)
                } catch let error {
                    print(error)
                    errorCompletion((error as? YKApiError) ?? YKApiError.serverError)
                }
            case .failure(let error):
                print("Api Error:", error)
                let errorType = self.getErrorType(withError: error)
                if errorType != .canceled {
                    errorCompletion(errorType)
                }
            }
        }
        return request
    }
        
    private func getErrorType(withError error: MoyaError) -> YKApiError {
        switch error {
        case .underlying(let swiftError, _):
            switch swiftError._code {
            case NSURLErrorTimedOut:
                return YKApiError.tiomeout
            case NSURLErrorNetworkConnectionLost, -1009, -1004, -1005, -1001 :
                return YKApiError.noNetwork
            case NSURLErrorCancelled, 15:
                return YKApiError.canceled
            default:
                return YKApiError.serverError
            }
        default:
            return YKApiError.serverError
        }
    }

}

