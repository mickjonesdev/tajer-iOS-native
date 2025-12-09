//
//  SocialLinkVC.swift
//  YoKartBuyer
//
//  Created by Mac on 12/21/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import WebKit

class SocialLinkVC: UIViewController {
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet private weak var webView: WKWebView!
    
    var urlString : URL?
    var appDelete = false
    var comeFrom = false
    var headerName:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        var request = URLRequest(url: urlString!)
        self.setupHeaderView()
        //        request.httpMethod = "POST"
        //        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        //        request.setValue(UserDeafultData.languageId ?? "", forHTTPHeaderField: "X-LANGUAGE-ID")
        
        self.webView?.load(request)
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
//    func setupHeaderView(){
//        headerView.delegate = self
//        if comeFrom == true {
//            headerView.setTitleHeader(title: "app_privacy_policy")
//        } else {
//            headerView.setTitleHeader(title: "")
//        }
//    }
//}
    func setupHeaderView() {
           headerView.delegate = self
           if let headerTitle = headerName {
               headerView.setTitleHeader(title: headerTitle)
           } else if comeFrom {
               headerView.setTitleHeader(title: "app_privacy_policy")
           } else {
               headerView.setTitleHeader(title: "")
           }
        headerView.lblTitleHeader.font = UIFont.appFont(.NunitoSansSemiBold, size: 15)!
       }
   }

// MARK: - Web View Delegate Methods

extension SocialLinkVC: UIWebViewDelegate {
    
    func webView(_ webView: WKWebView, didCommit navigation: WKNavigation!) {
        Utils.hideLoading(forTargetVC: self)
    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        Utils.hideLoading(forTargetVC: self)
    }
    
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if let urlStr = navigationAction.request.url?.absoluteString {
            print(urlStr)
            if urlStr.contains(PaymentConstant.paymentSuccess) {
                
                currentViewController?.showToast(withMessage: "app_select_another_payment_method".localized)
                self.navigationController?.popViewController(animated: true)
            }
            decisionHandler(.allow)
        }
    }
    
}

extension SocialLinkVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
