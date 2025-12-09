import UIKit
import WebKit

class InstagramLoginWebView: UIViewController {
    
    @IBOutlet weak var instagramLoginView: WKWebView!
    var activityIndicator: UIActivityIndicatorView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.title = "INSTAGRAM"
        activityIndicator.isHidden = true
        activityIndicator.color = .black
        activityIndicator.style = .large
        activityIndicator.frame = CGRect(x: 0, y: 0, width: 50, height: 50)
        activityIndicator.center = self.view.center
        
        _ = String(format: "format: %@?client_id=%@&redirect_uri=%@&response_type=token&scope=%@&DEBUG=True", arguments: [INSTAGRAM_IDS.INSTAGRAM_AUTHURL,INSTAGRAM_IDS.INSTAGRAM_CLIENT_ID,INSTAGRAM_IDS.INSTAGRAM_REDIRECT_URI, INSTAGRAM_IDS.INSTAGRAM_SCOPE])
        instagramLoginView.navigationDelegate = self
        let str = "https://api.instagram.com/oauth/authorize/?client_id=e44b4245a7794296bc557128c6bd88b9&redirect_uri=https://dev.yokartv8.4livedemo.com/guest-user/login-instagram&response_type=token&scope=basic&DEBUG=True"
        
        guard let urlStr = URL(string: str) else { return }
        
        let urlRequest = URLRequest.init(url: urlStr)
        instagramLoginView.load(urlRequest)
    }
}

extension InstagramLoginWebView : WKUIDelegate,WKNavigationDelegate {
    func webView(_ webView: WKWebView,didStartProvisionalNavigation navigation: WKNavigation){
        activityIndicator.isHidden = false
        activityIndicator.startAnimating()
      //  UIApplication.shared.isNetworkActivityIndicatorVisible = true
    }

    func webView(_ webView: WKWebView,didFinish navigation: WKNavigation){
        activityIndicator.isHidden = true
        activityIndicator.stopAnimating()
      //  UIApplication.shared.isNetworkActivityIndicatorVisible = false
        if let text = webView.url?.absoluteURL{
             print(text)
            
        }
     }

    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        decisionHandler(.allow)
    }
     
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        print(error.localizedDescription)
    }
}


