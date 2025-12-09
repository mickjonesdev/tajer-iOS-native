import Foundation


protocol PayPalPaoutManagerDelegate: AnyObject {
    func paypalPayOut(_manager: PayPalPaoutManager, didSentWithdrawRequestSucessfully message: String)
    func paypalPayOut(_manager: PayPalPaoutManager, didGetError error: YKApiError)
}

class PayPalPaoutManager {
    
    //MARK:- Variables
    weak var delegate: PayPalPaoutManagerDelegate?
     var paypalModel: PayPalPayOutModel = PayPalPayOutModel()
    
    //MARK:- INIT
    init(withDelegate delegate: PayPalPaoutManagerDelegate?) {
        self.delegate = delegate
    }
    
    func payaplWithDrawRequest() {
        APIHelper.makeAPIRequest(forAPI: .paypalWithDrawRequest(model: paypalModel), successCompletion: { [weak self] (responseMsg) in
            guard let `self` = self else { return }
            self.delegate?.paypalPayOut(_manager: self, didSentWithdrawRequestSucessfully: responseMsg?.localizedDescription ?? "")
        }) { [weak self] (error) in
            guard let `self` = self else { return }
            self.delegate?.paypalPayOut(_manager: self, didGetError: error)
        }
    }
}
