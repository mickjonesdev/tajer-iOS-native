import UIKit
import WebKit

class PaymentDoneVC: BaseVC {
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    @IBOutlet weak var paymentWebViewContainerView: UIView?
    @IBOutlet weak var paymentWebView: WKWebView!
    
    //MARK:- Variables
    var webString = ""
    var orderID = ""
    var isComingforWalletRecharge = false
    var isCompletionRequest = true
    
    //MARK:- ViewLifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        let request = URLRequest(url: URL(string: webString)!)
        self.paymentWebView?.load(request)
        paymentWebView.uiDelegate = self
        paymentWebView.navigationDelegate = self
    }
}

//MARK:- WKNavigationDelegate
extension PaymentDoneVC: WKNavigationDelegate, WKUIDelegate {
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping ((WKNavigationActionPolicy) -> Void)) {
        if let currentUrlString = navigationAction.request.url?.absoluteString {
            print("CurrentURL = ", currentUrlString)
            if isCompletionRequest == false {
                decisionHandler(.allow)
            }
            let Url = BASE_URL.appending("/")
            if currentUrlString == Url {
                currentViewController?.showToast(withMessage: "app_select_another_payment_method".localized)
                self.navigationController?.popViewController(animated: true)
                decisionHandler(.allow)
            }
            
            // redirect back after 2 seconds, if payement is success or fail.
            if currentUrlString.contains("payment-success") ||
                currentUrlString.contains("payment-failed") {
                isCompletionRequest = false
                let deadlineTime = DispatchTime.now() + .seconds(0)
                DispatchQueue.main.asyncAfter(deadline: deadlineTime) {
                    if self.isComingforWalletRecharge == true {
                        self.navigationController?.popToRootViewController(animated: true)
                    } else {
                        
                        let storyboard = AppStoryboard.PaymentDetails.instance
                        let placeOrderVC = storyboard.instantiateViewController(withIdentifier: "OrderPlacedViewController") as!  OrderPlacedViewController
                        placeOrderVC.orderId = self.orderID
                        self.navigationController?.pushViewController(placeOrderVC, animated: true)
                    }
                }
                decisionHandler(.cancel)
            }
            
            else if currentUrlString.contains("custom/payment-cancel") {
                if isComingforWalletRecharge == true {
                    self.navigationController?.popToRootViewController(animated: true)
                    
                } else {
                    let storyboard = AppStoryboard.PaymentDetails.instance
                    let placeOrderVC = storyboard.instantiateViewController(withIdentifier: "OrderPlacedViewController") as!  OrderPlacedViewController
                    placeOrderVC.orderId = self.orderID
                    placeOrderVC.isPaymentFailure = true
                    self.navigationController?.pushViewController(placeOrderVC, animated: true)
                }
                
                decisionHandler(.cancel)
            } else {
                decisionHandler(.allow)
            }
            
        }
        decisionHandler(.cancel)
    }
    
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        Utils.showLoading(forTargetVC: self)
    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        Utils.hideLoading(forTargetVC: self)
    }
}


