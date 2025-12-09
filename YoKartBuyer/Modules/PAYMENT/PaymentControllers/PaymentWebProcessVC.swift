//
//  PaymentWebProcessVC.swift
//  YoKartBuyer
//
//  Created by Mac on 11/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import WebKit

class PaymentWebProcessVC: UIViewController {
    
    //MARK:- IBOulets
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- Variables
    private lazy var tempTokenVm  = { return UserVM() }()
    var webUrlString = ""
    var orderId = ""
    var pluginCode = "" //CashOnDelivery
    var isComingforWalletRecharge: Bool = false
    var isfromGift:Bool = false
    var tokenId = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //navigationItem.title = "app_payment".localized
        self.setupHeaderView()
        getTempToken()
        self.clearCache()
        //self.clear(cache: true, cookies: true)
        
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    func clearCache(){
        if #available(iOS 9.0, *) {
          let websiteDataTypes = NSSet(array: [WKWebsiteDataTypeDiskCache, WKWebsiteDataTypeMemoryCache])
          let date = NSDate(timeIntervalSince1970: 0)
            WKWebsiteDataStore.default().removeData(ofTypes: websiteDataTypes as! Set<String>, modifiedSince: date as Date, completionHandler:{ })
        } else {
            var libraryPath = NSSearchPathForDirectoriesInDomains(.libraryDirectory, .userDomainMask, false).first!
            libraryPath += "/Cookies"

            do {
                try FileManager.default.removeItem(atPath: libraryPath)
            } catch {
              print("error")
            }
            URLCache.shared.removeAllCachedResponses()
        }
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_payment")
    }
    
    private func _loadWebView(tempToken: String) {
        webView.navigationDelegate = self
        webView.scrollView.delegate = self
        // webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        webView.scrollView.showsVerticalScrollIndicator = false
        let params = [
            "user_id": UserDeafultData.UserID ?? "" ,
            "_token": UserDeafultData.loginToken ?? "",
            "ttk": tempToken
            
        ]
        
//        var request = URLRequest(url: URL(string: "\(webUrlString)?requestFromApi=1")!)
        var request = URLRequest(url: URL(string: "\(webUrlString)?requestFromApi=1&tokenId=\(tokenId)")!)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.setValue(UserDeafultData.languageId ?? "", forHTTPHeaderField: "X-LANGUAGE-ID")
        request.setValue(UserDeafultData.currencyCode ?? "", forHTTPHeaderField: "X-CURRENCY-ID")
        request.setValue(UserDeafultData.appSessionToken ?? "", forHTTPHeaderField: "X-APP-SESSION-ID")
//        request.setValue("1", forHTTPHeaderField: "X-REQUESTED-FROM-APP")
        let postString = self.getPostString(params: params)
        request.httpBody = postString.data(using: .utf8)
        webView.contentMode = .scaleAspectFit
        Utils.showLoading()
        _ = self.webView?.load(request)
        
    }
    
    
    private func getPostString(params: [String:String]) -> String {
        var data = [String]()
        for(key, value) in params {
            data.append(key + "=\(value)")
        }
        return data.map { String($0) }.joined(separator: "&")
    }
    
    func openPaymentSucessPage(isPaymentFailure: Bool, orderType: PlaceOrdertype) {
        let storyboard = AppStoryboard.OrderReview.instance
        let placeOrderVC = storyboard.instantiateViewController(withIdentifier: "PlacedOrderReviewVC") as!  PlacedOrderReviewVC
        placeOrderVC.orderId = orderId
        placeOrderVC.placeOrderType = orderType
        placeOrderVC.isFromGift = self.isfromGift
        self.navigationController?.pushViewController(placeOrderVC, animated: true)
    }
    
}

extension PaymentWebProcessVC: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return nil
    }
    
    func scrollViewWillBeginZooming(_ scrollView: UIScrollView, with view: UIView?) {
        scrollView.pinchGestureRecognizer?.isEnabled = false
    }
}

//MARK:- WebView Delegate Methods

extension PaymentWebProcessVC: WKNavigationDelegate {
    
    func webView(_ webView: WKWebView, didCommit navigation: WKNavigation!) {
        if pluginCode != "CashOnDelivery" || pluginCode != "Liqpay" {
            Utils.hideLoading(forTargetVC: self)
        }
    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if pluginCode != "CashOnDelivery" || pluginCode != "Liqpay" {
            Utils.hideLoading(forTargetVC: self)
        }
    }
    
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: any Error) {
        Utils.hideLoading(forTargetVC: self)
    }
    
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if let urlStr = navigationAction.request.url?.absoluteString {
            print(urlStr)
            if urlStr.contains(PaymentConstant.paymentSuccess) {
                if isComingforWalletRecharge  {
                    for controller in self.navigationController!.viewControllers as Array {
                        if controller.isKind(of: MainWalletTranstionVC.self) {
                            self.navigationController!.popToViewController(controller, animated: true)
                            break
                        }
                    }
                   // self.navigationController?.popToRootViewController(animated: true)
                } else {
                    if isfromGift{
                        let orderNumber = navigationAction.request.url?.lastPathComponent ?? ""
                        self.orderId = orderNumber
                        openPaymentSucessPage(isPaymentFailure: false, orderType: .orderPlaceSucessfully)
                    }else{
                        Utils.hideLoading(forTargetVC: self)
                        openPaymentSucessPage(isPaymentFailure: false, orderType: .orderPlaceSucessfully)
                    }
                    
                }
            } else if urlStr.contains(PaymentConstant.paymentFail) {
                if isComingforWalletRecharge  {
                    self.navigationController?.popToRootViewController(animated: true)
                } else {
                    Utils.hideLoading(forTargetVC: self)
                    openPaymentSucessPage(isPaymentFailure: true, orderType: .paymnetfailure)
                }
            } else if urlStr.contains(PaymentConstant.paymentCancel) {
//                self.navigationController?.popViewController(animated: true)
                Utils.hideLoading(forTargetVC: self)
                openPaymentSucessPage(isPaymentFailure: true, orderType: .pamentCancel)
            } else if (urlStr == PaymentConstant.paymentError) {
                Utils.hideLoading(forTargetVC: self)
                if Utils.topViewController()!.isKind(of: PlacedOrderReviewVC.self) {
                    print("============= PlacedOrderReviewVC ===================")
                }
                else {
                    currentViewController?.showToast(withMessage: "app_select_another_payment_method".localized)
                    self.navigationController?.popViewController(animated: true)
                }
            }
            
            decisionHandler(.allow)
        }
    }
}

//MARK:- API Calls


extension PaymentWebProcessVC {
    func getTempToken() {
        Utils.showLoading(forTargetVC: self)
        tempTokenVm.getTempToken { (success, message, error) in
            if self.pluginCode != "CashOnDelivery" || self.pluginCode != "Liqpay" {
                Utils.hideLoading(forTargetVC: self)
            }
            if error == nil {
                if success {
                    guard let tempId = self.tempTokenVm.aggrementUrl?.tempToken else { return }
                    self._loadWebView(tempToken: tempId)
                } else {
                    Utils.hideLoading(forTargetVC: self)
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                Utils.hideLoading(forTargetVC: self)
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
}
extension PaymentWebProcessVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        if let targetVC = navigationController?.viewControllers.first(where: { $0 is MainCartListViewController }) {
            navigationController?.popToViewController(targetVC, animated: true)
        }
    }
}

class UserVerifier: NSObject, URLSessionDelegate, URLSessionTaskDelegate {
    
    private var completion: ((String?) -> Void)?
    private var finalURL: URL?
    
    func verify(url: String, completion: @escaping (String?) -> Void) {
        self.completion = completion
        
        guard let requestURL = URL(string: url) else {
            completion(nil)
            return
        }
        
        let session = URLSession(configuration: .default, delegate: self, delegateQueue: nil)
        let task = session.dataTask(with: requestURL) { [weak self] _, response, error in
            if let error = error {
                print("Error: \(error)")
                self?.completion?(nil)
                return
            }
            
            if let final = self?.finalURL?.absoluteString,
               let comps = URLComponents(string: final),
               let token = comps.queryItems?.first(where: { $0.name == "r" })?.value {
                completion(token)
            } else {
                completion(nil)
            }
        }
        task.resume()
    }
    
    // MARK: - Capture Redirects
    func urlSession(_ session: URLSession,
                    task: URLSessionTask,
                    willPerformHTTPRedirection response: HTTPURLResponse,
                    newRequest request: URLRequest,
                    completionHandler: @escaping (URLRequest?) -> Void) {
        finalURL = request.url
        completionHandler(request) // continue following
    }
}
