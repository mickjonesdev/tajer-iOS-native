//
//  AppStoreUpdation.swift
//  YoKartBuyer
//
//  Created by Mac on 12/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

import UIKit

enum CustomError: Error {
   case jsonReading
   case invalidIdentifires
   case invalidURL
   case invalidVersion
   case invalidAppName
}

class AppStoreUpdate: NSObject {
    
    static let shared = AppStoreUpdate()

    func showAppStoreVersionUpdateAlert(isForceUpdate: Bool) {
        
        do {
            //Get Bundle Identifire from Info.plist
            guard let bundleIdentifire = Bundle.main.infoDictionary?["CFBundleIdentifier"] as? String else {
                print("No Bundle Info found.")
                throw CustomError.invalidIdentifires
            }
            
            // Build App Store URL
            guard let url = URL(string:"http://itunes.apple.com/lookup?bundleId=" + bundleIdentifire) else {
                print("Isse with generating URL.")
                throw CustomError.invalidURL
            }
            
            let serviceTask = URLSession.shared.dataTask(with: url) { (responseData, response, error) in
                
                do {
                    // Check error
                    if let error = error { throw error }
                    //Parse response
                    guard let data = responseData else { throw CustomError.jsonReading }
                    let result = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                    let itunes = ItunesAppInfoItunes.init(fromDictionary: result as! [String : Any])
                    print(itunes.results ?? [ItunesAppInfoResult]())
                    if let itunesResult = itunes.results.first {
                        print("App Store Varsion: ",itunesResult.version ?? "")
                        
                        //Get Bundle Version from Info.plist
                        guard let appShortVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String else {
                            print("No Short Version Info found.")
                            throw CustomError.invalidVersion
                        }
                        guard itunesResult.version.compare(appShortVersion, options: .numeric) == .orderedDescending else {
                            print("App store version lower or equal")
                            return
                        }
                        
                        var message = ""
                        if let appName = Bundle.main.infoDictionary?["CFBundleName"] as? String {
                            message = "\(appName) has new version(\(itunesResult.version!)) available on App Store."
                        } else {
                            message = "This app has new version(\(itunesResult.version!)) available on App Store."
                        }
                        
                        DispatchQueue.main.async {
                            self.showUpdateAlert(message: message, appStoreURL: itunesResult.trackViewUrl, isForceUpdate: isForceUpdate)
                        }
                    }
                } catch {
                    print(error)
                }
            }
            serviceTask.resume()
        } catch {
            print(error)
        }
    }
    
    func showUpdateAlert(message : String, appStoreURL: String, isForceUpdate: Bool) {
        
        let controller = UIAlertController(title: "app_new_version".localized, message: message, preferredStyle: .alert)
        
        //Optional Button
        if !isForceUpdate {
            controller.addAction(UIAlertAction(title: "app_later".localized, style: .cancel, handler: { (_) in }))
        }
        
        controller.addAction(UIAlertAction(title: "app_update".localized, style: .default, handler: { (_) in
            guard let url = URL(string: appStoreURL) else {
                return
            }
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
            
        }))
        
        let applicationDelegate = UIApplication.shared.delegate as? AppDelegate
        applicationDelegate?.window?.rootViewController?.present(controller, animated: true)
        
    }
}
