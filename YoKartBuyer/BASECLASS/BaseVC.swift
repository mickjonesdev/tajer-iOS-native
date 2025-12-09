//
//  BaseVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/20/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import UIKit
import FittedSheets

class BaseVC: UIViewController,UIGestureRecognizerDelegate {
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.interactivePopGestureRecognizer?.delegate = self
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = true
    }
    
    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        return self.navigationController?.viewControllers.count ?? 0 > 1
    }

    
//    override var preferredStatusBarStyle: UIStatusBarStyle {
//        if #available(iOS 13.0, *) {
//            return .lightContent
//        } else {
//            return .lightContent
//        }
//    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .darkContent // or .darkContent for black text/icons
    }

    
  override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
       
    }
    //MARK: *************   Show Alert   ***************
    func showAlert(message: String?, title:String = "app_yo_kart".localized, otherButtons:[String:((UIAlertAction)-> ())]? = nil, cancelTitle: String = "app_Ok".localized, cancelAction: ((UIAlertAction)-> ())? = nil) {
        let newTitle = title.capitalized
        let newMessage = message
        let alert = UIAlertController(title: newTitle, message: newMessage, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancelTitle, style: .cancel, handler: cancelAction))
        
        if otherButtons != nil {
            for key in otherButtons!.keys {
                alert.addAction(UIAlertAction(title: key, style: .default, handler: otherButtons![key]))
            }
        }
        present(alert, animated: true, completion: nil)
    }
    
    
    func showErrorMessage(error: NSError?, cancelAction: ((UIAlertAction)-> ())? = nil) {
        var title = "app_error".localized
        var message = "app_something_went_wrong".localized
        if error != nil {
            title = error!.domain
            message = error!.userInfo["message"] as? String ?? ""
        }
        let newTitle = title.capitalized
        let newMessage = message.capitalized
        let alert = UIAlertController(title: newTitle, message: newMessage, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .cancel, handler: cancelAction))
        present(alert, animated: true, completion: nil)
    }
    
    func showAlertWithOkCompliton(message:String?,okComplition:@escaping(()->Void)){
        let alertController = UIAlertController(title: "app_yo_kart".localized, message: message, preferredStyle: .alert)

        alertController.addAction(UIAlertAction(title: "app_Ok".localized, style: .default,handler: { action in
            okComplition()
        }))
        present(alertController, animated: true, completion: nil)
    }
    func showAlertWithOkCancelCompliton(message:String?,okComplition:@escaping(()->Void)){
        let alertController = UIAlertController(title: "app_yo_kart".localized, message: message, preferredStyle: .alert)

        alertController.addAction(UIAlertAction(title: "app_Ok".localized, style: .default,handler: { action in
            okComplition()
        }))
        alertController.addAction(UIAlertAction(title: "app_cancel".localized, style: .cancel,handler: { action in
            
        }))
        present(alertController, animated: true, completion: nil)
    }
}


