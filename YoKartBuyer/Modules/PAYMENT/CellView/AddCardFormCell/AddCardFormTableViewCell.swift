//
//  AddCardFormTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/9/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Stripe
import CreditCardForm
import Alamofire


protocol saveCardDelegate: AnyObject {
    func saveCardDelegate(_ class: AddCardFormTableViewCell)
}

class AddCardFormTableViewCell: UITableViewCell {
    
    @IBOutlet weak var creditCardView: UIView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var checkBoxBtn: MSBButton!
    
    var delegate: saveCardDelegate?
    var customerId = ""
    var cardFormDetails: CreditCardFormModel?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        checkBoxBtn.tintColor = .greemTranstationColor
        createTextField()
        // Initialization code
    }
    
    //MARK:- Private Variable
     let paymentTextField = STPPaymentCardTextField()
     private var cardHolderNameTextField: TextField!
     private var cardParams: STPPaymentMethodCardParams!

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    @IBAction func checkBoxBtn(_ sender: Any) {
        cardFormDetails?.isSaveCard.toggle()
        let image = cardFormDetails!.isSaveCard ? UIImage(named: "checkbox") : UIImage(named: "uncheck_box")
        checkBoxBtn.setImage(image, for: .normal)
        
    }
    
    @IBAction func saveCardBtnPress(_ sender: Any) {
        //fetchStripeToken()
    }
   
    
    func createTextField() {
        cardHolderNameTextField = TextField(frame: CGRect(x: 15, y: 50, width: self.containerView.frame.size.width - 30, height: 44))
        cardHolderNameTextField.placeholder = "app_card_holder".localized
        cardHolderNameTextField.font = UIFont.systemFont(ofSize: 16)
        cardHolderNameTextField.delegate = self
        cardHolderNameTextField.translatesAutoresizingMaskIntoConstraints = false
        cardHolderNameTextField.setBottomBorder()
        cardHolderNameTextField.addTarget(self, action: #selector(AddCreditCardVC.textFieldDidChange(_:)), for: .editingChanged)
        containerView.addSubview(cardHolderNameTextField)
        
        
        paymentTextField.frame = CGRect(x: 15, y: 50, width: self.containerView.frame.size.width - 30, height: 44)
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
        
        containerView.addSubview(paymentTextField)
        
        NSLayoutConstraint.activate([
            paymentTextField.topAnchor.constraint(equalTo: cardHolderNameTextField.bottomAnchor, constant: 32),
            paymentTextField.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            paymentTextField.widthAnchor.constraint(equalToConstant: self.containerView.frame.size.width-85),
            paymentTextField.heightAnchor.constraint(equalToConstant: 44)
        ])
        
        NSLayoutConstraint.activate([
            cardHolderNameTextField.topAnchor.constraint(equalTo: creditCardView.bottomAnchor, constant: 32),
            cardHolderNameTextField.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            cardHolderNameTextField.widthAnchor.constraint(equalToConstant: self.containerView.frame.size.width-85),
            cardHolderNameTextField.heightAnchor.constraint(equalToConstant: 44)
         ])
    }
    
}

extension AddCardFormTableViewCell : STPPaymentCardTextFieldDelegate {
    
    func paymentCardTextFieldDidChange(_ textField: STPPaymentCardTextField) {
        cardFormDetails?.cvvNumber = textField.cvc
        cardFormDetails?.accountNumber = textField.cardNumber
        cardFormDetails?.expireYear = UInt(textField.expirationYear)
        cardFormDetails?.expireMonth = UInt(textField.expirationMonth)
    }
}


extension AddCardFormTableViewCell: UITextFieldDelegate {
    @objc func textFieldDidChange(_ textField: UITextField) {
        print(textField.text ?? "")
        cardFormDetails?.customerName = textField.text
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


