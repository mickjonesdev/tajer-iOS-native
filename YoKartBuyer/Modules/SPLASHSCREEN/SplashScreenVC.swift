//
//  SplashScreenVC.swift
//  YoKartBuyer
//
//  Created by Mac on 12/13/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import SwiftyJSON
import AVFoundation

var isUserVerifyBtnTap = false

class SplashScreenVC: UIViewController {
    @IBOutlet weak var bagroundView: UIView!
    @IBOutlet weak var appLogo: UIImageView!
    @IBOutlet weak var indicator: UIActivityIndicatorView!
    
    lazy private var viewModel = { return UserVM() }()
    var player: AVPlayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.bagroundView.backgroundColor = .white
        socialEnablesAPI()
        playSplashVideo()
//        let appdelegate = UIApplication.shared.delegate as? AppDelegate
//        appdelegate?.setMainRootView()

        
//        if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
//            let storyboard = UIStoryboard(name: "Address", bundle: nil)
//            let mainViewController = storyboard.instantiateViewController(withIdentifier: "AddAddressViewController") as! AddAddressViewController
//            let navigationController = UINavigationController(rootViewController: mainViewController)
//            
//            appDelegate.window?.rootViewController = navigationController
//            appDelegate.window?.makeKeyAndVisible()
//        }
    }
}

   // MARK: - API Method
   extension SplashScreenVC {
       func socialEnablesAPI() {
           indicator.isHidden = false
           indicator.startAnimating()
           let myGroup = DispatchGroup()
           myGroup.enter()
           viewModel.socialPulginEnable { (_, _, error) in
               if let error = error {
                   print("Splash Screen Data Fetch error: ", error)
               }
               myGroup.leave()
           }

           myGroup.enter()
           getIntialLanguage { (languageDataModel) in
               let langaugeCode: LocalLanguage = languageDataModel?.languageLabels?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue ? .arabic : .english
               UserDeafultData.currentLanguage = languageDataModel?.languageLabels
               UserDeafultData.isWishlistEnable = languageDataModel?.isWishlistEnable
               UserDeafultData.CONF_ENABLE_WITHDRAWALS = languageDataModel?.CONF_ENABLE_WITHDRAWALS
               UserDeafultData.isLoginWithMobileEnable = languageDataModel?.canSendSms
               UserDeafultData.isSeeAddReview = languageDataModel?.canAddReview
               UserDeafultData.isGeoLocationEnable = languageDataModel?.locationEnable
               UserDeafultData.languageId = languageDataModel?.siteLangId
               UserDeafultData.isNewsLetterEnabled = languageDataModel?.newsletterEnabled
               UserDeafultData.CONF_SIGNUP_WITH_PHONE_ENABLE = languageDataModel?.CONF_SIGNUP_WITH_PHONE_ENABLE
               
               DispatchQueue.main.async {
                   LocalLanguage.language = langaugeCode
                   myGroup.leave()
               }
           }

           myGroup.notify(queue: .main) {
               DispatchQueue.main.async {
                   self.indicator.isHidden = true
                   self.indicator.stopAnimating()
                   let appdelegate = UIApplication.shared.delegate as? AppDelegate
                   DispatchQueue.main.asyncAfter(deadline: .now() + 9) {
                      // appdelegate?.setMainRootView()
                   }
               }
           }
       }

       func playSplashVideo() {
           if let videoPath = Bundle.main.path(forResource: "Tajer Splash animation 3 sec", ofType: "mp4") {
               let videoURL = URL(fileURLWithPath: videoPath)
               // Start the video playback
               DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                   self.view.layoutIfNeeded()
                   self.player = AVPlayer(url: videoURL)

                   let playerLayer = AVPlayerLayer(player: self.player)
                   playerLayer.frame = self.appLogo.bounds
                   playerLayer.videoGravity = .resizeAspectFill
                   self.appLogo.layer.addSublayer(playerLayer)
                   self.player?.play()// Forces an immediate layout update on the main thread
               }
               // Remove the video after playback ends
               NotificationCenter.default.addObserver(self, selector: #selector(videoDidFinish), name: .AVPlayerItemDidPlayToEndTime, object: player?.currentItem)
           }
       }
       
       @objc func videoDidFinish() {
           player?.pause()
           player = nil
           DispatchQueue.main.async {
               self.view.layoutIfNeeded()
           }
           let appdelegate = UIApplication.shared.delegate as? AppDelegate
           appdelegate?.setMainRootView()
       }

       func getIntialLanguage(completionHandler: @escaping (_ languageModel: LanguageDataModel?) -> ()) {
           var request = URLRequest(url: URL(string: BASE_API_URL.appending("home/splash-screen-data"))!)
           request.setValue(UserDeafultData.languageId ?? "", forHTTPHeaderField: "X-LANGUAGE-ID")
           request.setValue(UserDeafultData.appSessionToken ?? "", forHTTPHeaderField: "X-APP-SESSION-ID")
           print(request)
           let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
               if let datanew = data {
                   let responseJSON = String(data: datanew, encoding: .utf8)
                   print(responseJSON ?? "No Response JSON")
               }
               
               if let data = data,
                  let responseJSON = try? JSON(data: data),
                  let responseData = try? responseJSON["data"].rawData(),
                  let requestData = try? JSONDecoder().decode(LanguageDataModel.self, from: responseData) {
                   if let sessionToken = requestData.app_session_id {
                       if UserDeafultData.appSessionToken == nil {
                           UserDeafultData.appSessionToken = sessionToken
                       }
                   }
                   if let freeShippingAmount = requestData.CONF_MIN_ORDER_VALUE_FOR_FREE_SHIPPING {
                       UserDeafultData.minimumOrderCartAmount = freeShippingAmount
                   }
                   if let verifyNowEnable = requestData.CONF_SMS_PLUGIN_ENABLED {
                       UserDeafultData.verifyNumber = verifyNowEnable
                   }
                   print(requestData)
                   completionHandler(requestData)
               } else {
                   print("Getting Language Error: ", error ?? "")
                   completionHandler(nil)
               }
           }
           task.resume()
       }
   }



//        loadGif()
//    }
//}
//
////MARK:- API Method
//
//extension SplashScreenVC {
//    func socialEnablesAPI(){
//        indicator.isHidden = false
//        indicator.startAnimating()
//        let myGroup = DispatchGroup()
//        myGroup.enter()
//        viewModel.socialPulginEnable { (_, _, error) in
//            if let error = error {
//                print("Splash Screen Data Fetch error: ", error)
//            }
//            myGroup.leave()
//            
//        }
//       // if UserDeafultData.languageId == nil {
//            myGroup.enter()
//            getIntialLanguage { (languageDataModel) in
//                let langaugeCode: LocalLanguage = languageDataModel?.languageLabels?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue ? .arabic : .english
//                UserDeafultData.currentLanguage = languageDataModel?.languageLabels
//                UserDeafultData.isWishlistEnable = languageDataModel?.isWishlistEnable
//                UserDeafultData.isLoginWithMobileEnable = languageDataModel?.canSendSms
//                UserDeafultData.isSeeAddReview = languageDataModel?.canAddReview
//                UserDeafultData.isGeoLocationEnable = languageDataModel?.locationEnable
//                UserDeafultData.languageId = languageDataModel?.siteLangId
//                UserDeafultData.isNewsLetterEnabled = languageDataModel?.newsletterEnabled
//                
//                DispatchQueue.main.async {
//                    LocalLanguage.language = langaugeCode
//                    myGroup.leave()
//                }
//            }
//      //  }
//        myGroup.notify(queue: .main) {
//            DispatchQueue.main.async {
//                self.indicator.isHidden = true
//                self.indicator.stopAnimating()
//                let appdelegate = UIApplication.shared.delegate as? AppDelegate
//                 //appdelegate?.setRootView()
//               DispatchQueue.main.asyncAfter(deadline: .now() + 4) {
//                    appdelegate?.setMainRootView()
//                }
//            }
//        }
//        
//    }
//    func loadGif() {
//        if let path = Bundle.main.path(forResource: "Splash screen", ofType: "gif") {
//            let url = URL(fileURLWithPath: path)
//            appLogo.loadGif(url: url)
//        }
//    }
//    
//
//    func getIntialLanguage(completionHandler: @escaping (_ languageModel: LanguageDataModel?)-> ()) {
//        //home/language-labels/
//        var request = URLRequest(url: URL(string: BASE_API_URL.appending("home/splash-screen-data"))!)
//        request.setValue(UserDeafultData.languageId ?? "", forHTTPHeaderField: "X-LANGUAGE-ID")
//        request.setValue(UserDeafultData.appSessionToken ?? "", forHTTPHeaderField: "X-APP-SESSION-ID")
//        print(request)
//        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
//            if let datanew = data{
//                let responseJSON = String(data: datanew, encoding: .utf8)//try? JSON(data: datanew)
//                print(responseJSON)
//            }
//            
//            if let data = data,
//                let responseJSON = try? JSON(data: data),
//                let responseData = try? responseJSON["data"].rawData(),
//                let requestData = try? JSONDecoder().decode(LanguageDataModel.self, from: responseData) {
//                if let sessionToken = requestData.app_session_id{
//                    if UserDeafultData.appSessionToken == nil{
//                        UserDeafultData.appSessionToken = sessionToken
//                    }
//                }
//                print(requestData)
//                completionHandler(requestData)
//            } else {
//                print("Getting Language Error: ", error ?? "")
//                completionHandler(nil)
//            }
//        }
//        task.resume()
//    }
//}
//extension UIImageView {
//    func loadGif(url: URL) {
//        DispatchQueue.global().async {
//            if let data = try? Data(contentsOf: url) {
//                let source = CGImageSourceCreateWithData(data as CFData, nil)
//                var images = [UIImage]()
//                let count = CGImageSourceGetCount(source!)
//                
//                for i in 0..<count {
//                    if let image = CGImageSourceCreateImageAtIndex(source!, i, nil) {
//                        images.append(UIImage(cgImage: image))
//                    }
//                }
//                DispatchQueue.main.async {
//                    self.animationImages = images
//                    self.animationDuration = Double(count) * 0.1 // Adjust the speed
//                    self.startAnimating()
//                }
//            }
//        }
//    }
//}


