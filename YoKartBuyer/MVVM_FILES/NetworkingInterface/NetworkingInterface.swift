//  NetworkInterface.swift
//  Created by Nitesh Kumar on 08/09/18.
//  Copyright © 2017 Nitesh Kumar. All rights reserved.

import Foundation
import Alamofire
import SwiftyJSON


//MARK: Call Backs
typealias arrayDic = [[String:AnyObject]] //Array of dictionary
typealias ResponseJSON = JSON
typealias JSONDictionary = [String: Any]
typealias JSONArray = [JSONDictionary]
typealias APIServiceSuccessCallback = ((ResponseJSON) -> ())
typealias APIServiceFailureCallback = ((NetworkErrorReason?, Error?) -> ())
typealias JSONArrayResponseCallback = ((JSONArray?) -> ())
typealias JSONDictionaryResponseCallback = ((ResponseJSON?) -> ())
typealias ResponseCallBack = ((Bool, String?, NSError?) -> ())
typealias responseCallBackArrayDic = ((Bool, arrayDic, NSError?) -> ())



//MARK: Constant

public enum NetworkErrorReason: Error {
    case FailureErrorCode(code: Int, message: String)
    case InternetNotReachable
    case UnAuthorizedAccess
    case InvalidData
    case Other
}

struct Resource {
    let method: HTTPMethod
    let parameters: JSONDictionary?
    let headers: HTTPHeaders?
}

protocol APIService {
    var path: String { get }
    var resource: Resource { get }
}

let defaultSession = URLSession(configuration: .default)
// 2
var dataTask: URLSessionDataTask?

extension APIService {
    
    /**
     Method which needs to be called from the respective model class.
     - parameter successCallback:   successCallback with the JSON response.
     - parameter failureCallback:   failureCallback with ErrorReason, Error description and Error.
     */
    
    
    //MARK: Request Method to Send Request
    func request(isURLEncoded: Bool = false, success: @escaping APIServiceSuccessCallback, failure: @escaping APIServiceFailureCallback) {
        if Reachability.isConnectedToNetwork() == false {
            Utils.hideLoading()
            if let topVC = Utils.topViewController() {
                Utils.hideLoading()
                Utils.hideLoading(forTargetVC: topVC)
            }
            Utils.topViewController()?.showToast(withMessage: "app_something_went_wrong".localized)
        } else {
            do {
                
                debugPrint("********************************* API Request **************************************")
                debugPrint("Request URL:\(path)")
                debugPrint("Request resource: \(resource)")
                debugPrint("************************************************************************************")
                
                debugPrint("Request method: \(resource.method)")
                debugPrint("Request parameter:\(String(describing: resource.parameters))")
                debugPrint("Request headers: \(String(describing: resource.headers))")
                
                AF.request(path, method: resource.method, parameters: resource.parameters, encoding: URLEncoding.default , headers: resource.headers).response(completionHandler: { res in
                    
                    let response = res.response
                    let data = res.data
                    let error = res.error
                    
                    debugPrint("********************************* API Response *************************************")
                    debugPrint("\(response.debugDescription)")
                    debugPrint("************************************************************************************")
                    DispatchQueue.main.async { // Remove and move it to view controller
                        
                        
                        guard let data = data, error == nil else {                                                 // check for fundamental networking error
                            self.handleError(data: nil, response: response, httpurlResponse: nil, error: error as NSError?, callback: failure)
                            
                            
                            return
                        }
                        if let httpStatus = response, httpStatus.statusCode != 200 {
                            debugPrint("=============Error : \(httpStatus.statusCode)==========")
                            self.handleError(data: data, response: response, httpurlResponse: httpStatus, error: error as NSError?, callback: failure)
                            return
                        }
                        do {
                            let jsonData = try JSON(data: data)
                            let str = String(decoding: data, as: UTF8.self)
                            //print(str)
                            debugPrint("********************************* API Response JSON *************************************")
                            print("**********************\(jsonData.dictionaryObject?.prettyPrintedJSON ?? "")------------------<<<<<")
                            success(jsonData)
                        } catch let error {
                            print(error)
                            failure(.InvalidData, error)
                        }
                    }
                    
                    
                })
            }
        }
    }
    
 
    //MARK: Error Handling
    private func handleError(data : Data? ,response: URLResponse?,httpurlResponse : HTTPURLResponse? , error: NSError?, callback:APIServiceFailureCallback) {
        
        if let errorCode = httpurlResponse?.statusCode {
            guard let data = data, let responseJSON = try? JSON(data: data) else {
                callback(NetworkErrorReason.FailureErrorCode(code: errorCode, message:"Something went wrong. Please try again."), error)
                return
            }
            let responseString = String(data: data, encoding: .utf8)
            debugPrint("raw response: \(String(describing: responseString))")
            debugPrint("Couldn't read the data")
            let message = responseJSON["err"].string ?? "\("app_something_went_wrong".localized).\("app_please_try_again".localized)"
            callback(NetworkErrorReason.FailureErrorCode(code: errorCode, message: message), error)
        } else if let error = error{
            let customError = NSError(domain: "app_network_error".localized, code: error.code, userInfo: error.userInfo)
            print(customError)
            if error.localizedDescription == "app_internet_connection".localized{
                callback(NetworkErrorReason.InternetNotReachable, customError)
            }else{
                callback(NetworkErrorReason.Other, customError)
            }
        }
    }
}

//MARK: API Manager Class
class APIManager {
    class func errorForNetworkErrorReason(errorReason: NetworkErrorReason) -> NSError {
        var error: NSError!
        
        switch errorReason {
        case .InternetNotReachable:
            error = NSError(domain: "no_internet".localized, code: -1, userInfo: [kMessage : "app_internet_connection".localized])
        case .UnAuthorizedAccess:
            error = NSError(domain: "Authorization Failed", code: 0, userInfo: [kMessage : "Please Re-login to the app."])
        case let .FailureErrorCode(code, message):
            switch code {
            case 500:
                error = NSError(domain: "app_server_error".localized, code: code, userInfo: [kMessage : message])
            default:
                error = NSError(domain: "app_please_try_again".localized, code: code, userInfo: [kMessage : message])
            }
            
        case .Other:
            error = NSError(domain: "Please try again!", code: 0, userInfo: [kMessage : "app_something_went_wrong".localized])
        case .InvalidData:
            error = NSError(domain: "Please try again!", code: 0, userInfo: [kMessage : "app_something_went_wrong".localized])
        }
        return error
    }
}

//MARK: Indicator Class
/*
public class Indicator {
    
    public static let sharedInstance = Indicator()
    var blurImg = UIImageView()
    var indicator = UIActivityIndicatorView()
    static var isEnabledIndicator = true
    
    private init() {
        blurImg.frame = UIScreen.main.bounds
        blurImg.backgroundColor = UIColor.white
        blurImg.isUserInteractionEnabled = true
        blurImg.alpha = 0.7
        indicator.style = .whiteLarge
        indicator.center = blurImg.center
        indicator.startAnimating()
        indicator.color = UIColor.appThemeNavigationColor
    }
    
    func showIndicator() {
        DispatchQueue.main.async( execute: {
            Utils.topViewController()?.view.addSubview(self.blurImg)
            Utils.topViewController()?.view.addSubview(self.indicator)
        })
    }
    
    func hideIndicator(){
        DispatchQueue.main.async( execute: {
            self.blurImg.removeFromSuperview()
            self.indicator.removeFromSuperview()
        })
    }
}

*/
