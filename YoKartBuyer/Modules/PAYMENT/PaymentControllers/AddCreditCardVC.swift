//
//  AddCreditCardVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Stripe
import CreditCardForm
import PassKit
import Alamofire


enum OpneAddNewCardPage {
    case fromCheckoutScreen
    case fromAccountScreen
}


class AddCreditCardVC: UIViewController {
    
    //MARK:- IBOutlets
    @IBOutlet weak var creditCardView: CreditCardFormView!
    @IBOutlet weak var checkBoxBtn: UIButton!
    @IBOutlet weak var defaultLbl: UILabel!
    @IBOutlet weak var saveCardbtn: MSBButton!
    @IBOutlet weak var applePayBtn: UIButton!
    @IBOutlet weak var addDefaultView: UIView!
    @IBOutlet weak var defaultViewHeightConstant: NSLayoutConstraint!
    
    //MARK:- Variables
    let paymentTextField = STPPaymentCardTextField()
    
    var isSaveCardDuringPayment: Bool = false
    var isSaveCard: Bool = false
    
    var customerID = ""
    var stripeSecreteKey = ""
    var orderID = ""
    var cardID = ""
    var isOpnePageFrom: OpneAddNewCardPage?
    var orderType = ""
    var checkoutType: CheckoutType?
    var isSaveCardSuccessfully: ((Bool) -> ())? = nil
   
    
    //MARK:- Private Variable
    private lazy var addCardManager: YKAddCardManger = {
          return YKAddCardManger()
    }()
    private var cardHolderNameTextField: TextField!
    private var cardParams: STPPaymentMethodCardParams!
    
    private lazy var viewModel: StripePaymentViewModel = { [ unowned self ] in
        return StripePaymentViewModel(withDelegate: self)
    }()
   
    override func viewDidLoad() {
        super.viewDidLoad()
       
        if customerID == "" {
            viewModel.bindCustomer()
        }
        _setupUI()
        createTextField()

        // Do any additional setup after loading the view.
    }
    
    //MARK:- SetUPUI
    
    private func _setupUI() {
        saveCardbtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        applePayBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)

        if isOpnePageFrom != OpneAddNewCardPage.fromCheckoutScreen {
            addDefaultView.isHidden = true
            navigationItem.title = "app_add_card".localized
            saveCardbtn.setTitle("app_save".localized, for: .normal)
            defaultViewHeightConstant.constant = 0
        } else {
            navigationItem.title = "app_payment".localized
            saveCardbtn.setTitle("app_pay_now".localized, for: .normal)
           
            addDefaultView.isHidden = false
            defaultViewHeightConstant.constant = 35
        }
        checkBoxBtn.tintColor = .greemTranstationColor
        defaultLbl.attributedText = "app_save_card_for_future_payments".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        saveCardbtn.setTitleColor(.buttonTextColor, for: .normal)
        saveCardbtn.backgroundColor = .buttonbagroundColor
       
        setupApplePayButton()
    }
    
    func setupApplePayButton() {
        let btnApplePay: PKPaymentButton
        btnApplePay = PKPaymentButton(paymentButtonType: .buy, paymentButtonStyle: .black)
        btnApplePay.addTarget(self, action:#selector(payByApplePay), for: .touchUpInside)
        btnApplePay.frame = CGRect.init(x: 0, y: 0, width: self.applePayBtn.frame.width, height: self.applePayBtn.frame.height)
        applePayBtn.addSubview(btnApplePay)
    }
    
    @objc func payByApplePay()
    {
       
        let paymentRequest = StripeAPI.paymentRequest(withMerchantIdentifier:STPPaymentConfiguration.shared.appleMerchantIdentifier!, country:"US", currency:"USD")
        let summaryItem = PKPaymentSummaryItem(label: "Apple iPhone 8 Plus", amount: NSDecimalNumber(string: "699.0"))
        paymentRequest.paymentSummaryItems = [summaryItem]
        if StripeAPI.canSubmitPaymentRequest(paymentRequest)
        {
            let objApplePay = PKPaymentAuthorizationViewController(paymentRequest: paymentRequest)
            objApplePay?.delegate = self
            self.present(objApplePay!, animated: true, completion: nil)
        }
        else
        {
            print("Apple pay is not configured properly")
            print("Please add card to your account.")
        }
    }
    
    
    func createTextField() {
        creditCardView.backLineColor = .clear
        cardHolderNameTextField = TextField(frame: CGRect(x: 15, y: 199, width: self.view.frame.size.width - 30, height: 44))
        cardHolderNameTextField.placeholder = "app_card_holder".localized
        cardHolderNameTextField.font = UIFont.systemFont(ofSize: 16)
        cardHolderNameTextField.delegate = self
        cardHolderNameTextField.translatesAutoresizingMaskIntoConstraints = false
        cardHolderNameTextField.setBottomBorder()
        cardHolderNameTextField.addTarget(self, action: #selector(AddCreditCardVC.textFieldDidChange(_:)), for: .editingChanged)
        view.addSubview(cardHolderNameTextField)
        
        
        paymentTextField.frame = CGRect(x: 15, y: 199, width: self.view.frame.size.width - 30, height: 44)
        paymentTextField.delegate = self
        paymentTextField.translatesAutoresizingMaskIntoConstraints = false
        paymentTextField.borderWidth = 0
        paymentTextField.postalCodeEntryEnabled = false
        let border = CALayer()
        let width = CGFloat(1.0)
        border.borderColor = UIColor.darkGray.cgColor
        border.frame = CGRect(x: 0, y: paymentTextField.frame.size.height - width, width:  paymentTextField.frame.size.width, height: paymentTextField.frame.size.height)
        border.borderWidth = width
        paymentTextField.layer.addSublayer(border)
        paymentTextField.layer.masksToBounds = true
        
        view.addSubview(paymentTextField)
        
        NSLayoutConstraint.activate([
            paymentTextField.topAnchor.constraint(equalTo: cardHolderNameTextField.bottomAnchor, constant: 20),
            paymentTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            paymentTextField.widthAnchor.constraint(equalToConstant: self.view.frame.size.width-34),
            paymentTextField.heightAnchor.constraint(equalToConstant: 44)
        ])
        
        NSLayoutConstraint.activate([
            cardHolderNameTextField.topAnchor.constraint(equalTo: creditCardView.bottomAnchor, constant: 20),
            cardHolderNameTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cardHolderNameTextField.widthAnchor.constraint(equalToConstant: self.view.frame.size.width-34),
            cardHolderNameTextField.heightAnchor.constraint(equalToConstant: 44)
         ])
    }
    
    
    
    
    //MARK:- Button Actions
    
    @IBAction func checkboxBtnPress(_ sender: Any) {
        if isOpnePageFrom == OpneAddNewCardPage.fromCheckoutScreen {
            isSaveCardDuringPayment.toggle()
            let image = isSaveCardDuringPayment ? UIImage(named: "checkbox") : UIImage(named: "uncheck_box")
            checkBoxBtn.setImage(image, for: .normal)
        }
        
    }
   
    @IBAction func saveCardBtnPress(_ sender: Any) {
        if cardHolderNameTextField.text?.emptyIsNIL == "" || paymentTextField.cardNumber?.emptyIsNIL == "" || paymentTextField.expirationYear == 0 || paymentTextField.expirationMonth == 0 ||  paymentTextField.cvc?.emptyIsNIL == "" {
            self.showToast(withMessage: "app_error_card_details".localized)
            return 
        }
        fetchStripeToken()
    }
    
}


 //MARK:- Payment Card Delegate Methods

extension AddCreditCardVC : STPPaymentCardTextFieldDelegate {

    func paymentCardTextFieldDidChange(_ textField: STPPaymentCardTextField) {
        creditCardView.paymentCardTextFieldDidChange(cardNumber: textField.cardNumber, expirationYear: UInt(textField.expirationYear), expirationMonth: UInt(textField.expirationMonth), cvc: textField.cvc)
    }
    
    func paymentCardTextFieldDidEndEditingExpiration(_ textField: STPPaymentCardTextField) {
        creditCardView.paymentCardTextFieldDidEndEditingExpiration(expirationYear: UInt(textField.expirationYear))
    }
    
    func paymentCardTextFieldDidBeginEditingCVC(_ textField: STPPaymentCardTextField) {
        creditCardView.paymentCardTextFieldDidBeginEditingCVC()
    }
    
    func paymentCardTextFieldDidEndEditingCVC(_ textField: STPPaymentCardTextField) {
        creditCardView.paymentCardTextFieldDidEndEditingCVC()
    }
}

//MARK:- TextField Delegate

extension AddCreditCardVC: UITextFieldDelegate {
@objc func textFieldDidChange(_ textField: UITextField) {
    creditCardView.cardHolderString = textField.text!
}

func textFieldShouldReturn(_ textField: UITextField) -> Bool {
    if textField == cardHolderNameTextField {
        textField.resignFirstResponder()
        paymentTextField.becomeFirstResponder()
    } else if textField == paymentTextField  {
        textField.resignFirstResponder()
    }
    return true
  }
}


//MARK:- Border Extension

extension UITextField {
    
    func setBottomBorder() {
        self.borderStyle = UITextField.BorderStyle.none
        let border = CALayer()
        let width = CGFloat(0.4)
        border.borderColor = UIColor.darkGray.cgColor
        border.frame = CGRect(x: 0, y: self.frame.size.height - width,   width:  self.frame.size.width, height: self.frame.size.height)
        border.borderWidth = width
        self.layer.addSublayer(border)
        self.layer.masksToBounds = true
    }
}

//MARK:- Apple Pay Delegate Methods

extension AddCreditCardVC: PKPaymentAuthorizationViewControllerDelegate {
    func paymentAuthorizationViewControllerDidFinish(_ controller: PKPaymentAuthorizationViewController) {
        controller.dismiss(animated: true, completion: nil)
    }
    
    func paymentAuthorizationViewController(_ controller: PKPaymentAuthorizationViewController, didAuthorizePayment payment: PKPayment, handler completion: @escaping (PKPaymentAuthorizationResult) -> Void)
    {
        print("Payment : \(payment)")
        STPAPIClient.shared.createToken(with: payment) { (token, error) in
            print("Token : \(String(describing: token))")
            let result = PKPaymentAuthorizationResult(status: .success, errors: nil)
            completion(result)
        }
    }
    
    
}



              //

//MARK:- API Methods

extension AddCreditCardVC {
    
    func fetchStripeToken() {
        let cardParams = STPCardParams()
        cardParams.number = paymentTextField.cardNumber
        cardParams.expYear = UInt(paymentTextField.expirationYear)
        cardParams.expMonth = UInt(paymentTextField.expirationMonth)
        cardParams.cvc = paymentTextField.cvc
        cardParams.name = cardHolderNameTextField.text ?? ""
        Utils.showLoading()
        STPAPIClient.shared.createToken(withCard: cardParams) { (token, error) in
            if error == nil || token != nil {
                guard let token = token else { return }
                print(token.tokenId)
                if self.isOpnePageFrom == OpneAddNewCardPage.fromCheckoutScreen {
                    if self.isSaveCardDuringPayment {
                        self.saveCard(token: token.tokenId)
                    } else {
                        self.createPaymentMethod()
                    }
                } else {
                    self.saveCard(token: token.tokenId)
                }
            } else {
                Utils.hideLoading()
                self.showToast(withMessage: error?.localizedDescription ?? "")
              
            }
        }
    }
    
   //Save Card Method
    func saveCard(token: String) {
        self.createCard(stripeId: customerID, tokenID: token) { (success, cardData) in
            Utils.hideLoading()
            if success {
                Utils.hideLoading()
                if self.isOpnePageFrom == OpneAddNewCardPage.fromCheckoutScreen {
                    self.paymentHanding(cardData: cardData)
                } else {
                    self.isSaveCardSuccessfully?(true)
                    self.navigationController?.popViewController(animated: true)
                    self.showToast(withMessage: "app_card_added_successfully".localized)
                }
            } else {
                currentViewController?.showToast(withMessage: cardData.debugDescription)
                
            }
        }
    }
    
    
    func paymentHanding(cardData: [String: Any]?) {
        let orderId = self.orderID
        let cardDetails = SavedCardListViewModel()
        
        if let cardId = cardData?["id"] as? String {
            cardDetails.cardId = cardId
            if let cardType = cardData?["funding"] as? String {
                cardDetails.cardType = cardType
            }
            if let expireMonth = cardData?["exp_month"] as? Int {
                cardDetails.expireMonth = expireMonth.toString
            }
            if let expireYear = cardData?["exp_year"] as? Int {
                cardDetails.expireYear = expireYear.toString
            }
            if let lastDigit = cardData?["last4"] as? String {
                cardDetails.cardLastDigit = lastDigit.toString
            }
            cardDetails.customerName = self.cardHolderNameTextField.text ?? ""
            cardDetails.isCardSeleted = true
            guard let checkout = self.checkoutType else { return }
            switch checkout {
                
            case .pickupCheckout:
                self.openOrderReviewController(seletedCard: cardDetails, seletedPluginMethod: nil, orderId: orderId, isUseWallet: false, walletMoney: "")
            case .shippingCheckout:
                self.openShippingOrderReviewPage(seletedCard: cardDetails, seletedPluginMethod: nil, orderId: orderId, isUseWallet: false, walletMoney: "")
            }
        }
    }
    
   
    
    func createPaymentMethod() {
        let cardParameter = STPPaymentMethodCardParams()
        cardParameter.number = paymentTextField.cardNumber
        cardParameter.expYear = paymentTextField.expirationYear as NSNumber
        cardParameter.expMonth = paymentTextField.expirationMonth as NSNumber
        cardParameter.cvc =  paymentTextField.cvc
        let stpPament =
            STPPaymentMethodParams(card: cardParameter, billingDetails: nil, metadata: nil)
        STPAPIClient.shared.createPaymentMethod(with: stpPament) { (paymentDetails, error) in
            Utils.hideLoading()
            if error == nil {
                if let paymentMethod = paymentDetails {
                    print(paymentMethod)
                    
                    let orderId = self.orderID
                    let cardDetails = SavedCardListViewModel()
                    cardDetails.customerName = self.cardHolderNameTextField.text ?? ""
                    cardDetails.cardType = paymentMethod.card?.funding
                    cardDetails.expireYear = paymentMethod.card?.expYear.toString
                    cardDetails.expireMonth = paymentMethod.card?.expMonth.toString
                    cardDetails.cardLastDigit = paymentMethod.card?.last4
                    cardDetails.cardId = paymentMethod.stripeId
                    cardDetails.isCardSeleted = true
                    guard let checkout = self.checkoutType else { return }
                    switch checkout {
                        
                    case .pickupCheckout:
                        self.openOrderReviewController(seletedCard: cardDetails, seletedPluginMethod: nil, orderId: orderId, isUseWallet: false, walletMoney: "")
                    case .shippingCheckout:
                        self.openShippingOrderReviewPage(seletedCard: cardDetails, seletedPluginMethod: nil, orderId: orderId, isUseWallet: false, walletMoney: "")
                    }
                } else {
                    print(error?.localizedDescription ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    
    func createCard(stripeId: String, tokenID: String, completion:@escaping (_ success: Bool,[String: Any]?) -> Void) {
        let headers: HTTPHeaders = ["Authorization": "Bearer \("sk_test_5pqIx9GfsoZ6Xj6I81e5eEEd00kPR17pbL")"]
        let body = ["source": tokenID] as [String : Any]
        let urlRequest = "https://api.stripe.com/v1/customers/\(stripeId)/sources"
        AF.request(urlRequest, method : .post, parameters : body, encoding : URLEncoding.default , headers : headers).responseData { dataResponse
            in
            let response = dataResponse.response
            let data = dataResponse.data
            let error = dataResponse.error
            let object = STPCustomerDeserializer.init(data: data, urlResponse: response, error: error)
            
            print(object.customer?.stripeID ?? "")
            let httpResonse = response?.statusCode
            let cardResponse = object.customer?.allResponseFields as? [String: Any]
            if httpResonse == 200 {
                completion(true, cardResponse)
            } else {
                completion(false, cardResponse)
                print(error?.localizedDescription ?? "app_something_went_wrong".localized)
            }
        }
    }
    
    func openOrderReviewController(seletedCard: SavedCardListViewModel?, seletedPluginMethod:PaymentGatewaysViewModel?, orderId: String, isUseWallet: Bool, walletMoney: String) {
        let storyboard = AppStoryboard.OrderReview.instance
        let orderReviewVC = storyboard.instantiateViewController(withIdentifier: "PickupOrderReviewViewController") as!  PickupOrderReviewViewController
        orderReviewVC.seletdCardVm = seletedCard
        orderReviewVC.seletedPluginVm = seletedPluginMethod
        orderReviewVC.isWalletSeleted = isUseWallet
        orderReviewVC.walletMoney = walletMoney
        orderReviewVC.orderID = orderId
        orderReviewVC.orderType = orderType
        self.navigationController?.pushViewController(orderReviewVC, animated: true)
    }
    
    func openShippingOrderReviewPage(seletedCard: SavedCardListViewModel?, seletedPluginMethod:PaymentGatewaysViewModel?, orderId: String, isUseWallet: Bool, walletMoney: String) {
        let storyboard = AppStoryboard.OrderReview.instance
        let orderReviewVC = storyboard.instantiateViewController(withIdentifier: "OrderReviewViewController") as!  OrderReviewViewController
        orderReviewVC.seletdCardVm = seletedCard
        orderReviewVC.seletedPluginVm = seletedPluginMethod
        orderReviewVC.isWalletSeleted = isUseWallet
        orderReviewVC.walletMoney = walletMoney
        orderReviewVC.orderID = orderId
        orderReviewVC.orderType = orderType
        self.navigationController?.pushViewController(orderReviewVC, animated: true)
    }
    
    
}


//MARK:- View Model Delegate Method

extension AddCreditCardVC: StripePaymentViewModelDelegate {
    func stripePayment(_viewModel: StripePaymentViewModel, didBindCustomerSucessfully message: String) {
        Utils.hideLoading()
        self.customerID = viewModel.controller.customerID ?? ""
    }
    
    func stripePayment(_viewModel: StripePaymentViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
    }
    
    
}



extension AddCreditCardVC {
    
    //MARK:- Create Customer
    
    func createUserWith(email: String, token: STPToken?, completion: @escaping (Error?, STPCustomer?) -> ()) {
        let headers: HTTPHeaders = ["Authorization": "Bearer \("sk_test_5pqIx9GfsoZ6Xj6I81e5eEEd00kPR17pbL")"] //The secret key
        let body = ["email": email, "source": token?.tokenId ?? ""] as [String : Any]
        let urlString = "https://api.stripe.com/v1/customers"
        AF.request(urlString, method : .post, parameters : body, encoding : URLEncoding.default , headers : headers).responseData { dataResponse
            in
            let response = dataResponse.response
            let data = dataResponse.data
            let error = dataResponse.error
            let object = STPCustomerDeserializer.init(data: data, urlResponse: response, error: error)
            completion(object.error, object.customer)
            print(object.customer?.stripeID ?? "")
            
            }
        }
    
    
    //MARK:- Update Card
    
    func updateCard(stripeId: String, tokenID: String, completion:@escaping (_ success: Bool) -> Void) {
        let headers: HTTPHeaders = ["Authorization": "Bearer \("sk_test_5pqIx9GfsoZ6Xj6I81e5eEEd00kPR17pbL")"]
        let body = ["source": tokenID] as [String : Any]
        let urlRequest = "https://api.stripe.com/v1/customers/\(stripeId)/sources"
        AF.request(urlRequest, method : .post, parameters : body, encoding : URLEncoding.default , headers : headers).responseData { dataResponse
            in
            let response = dataResponse.response
    
            let error = dataResponse.error
            let httpResonse = response?.statusCode
            if httpResonse == 200 {
                completion(true)
                } else {
                completion(false)
                print(error?.localizedDescription ?? "")
                }
            }
        }
}

//MARK:- API Intergartion

extension AddCreditCardVC {
    func paymentChargeAPI(orderid: String,cardID: String) {
        Utils.showLoading(forTargetVC: self)
        addCardManager.stripeConnectChargePayment(orderID: orderid, card_id: cardID) { (sucess, message, error) in
            if error == nil {
                if sucess {
                    self.confirmPaymentIntents(clientSecret:self.addCardManager.stripeCardListModel?.clientSecret ?? "", paymentMethodId:cardID)
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
}

extension AddCreditCardVC {
    func confirmPaymentIntents(clientSecret:String, paymentMethodId:String) {
        let paymentIntentParams = STPPaymentIntentParams(clientSecret: clientSecret)
        paymentIntentParams.paymentMethodId = paymentMethodId
        paymentIntentParams.returnURL = "https://api.stripe.com" // to open your app after 3D authentication
        let paymentManager = STPPaymentHandler.shared()
        paymentManager.confirmPayment(paymentIntentParams, with: self) { (status, paymentIntent, error) in
            Utils.hideLoading(forTargetVC: self)
            switch (status)
            {
            case .succeeded:
                break
            case .canceled:
                break
            case .failed:
                break
            @unknown default:
                break
            }
        }
    }
}

extension AddCreditCardVC: STPAuthenticationContext {
    func authenticationPresentingViewController() -> UIViewController {
        return self
    }
}
            
                    
                        
                            
                        
                            
                        
                
            
            
         
    
    

