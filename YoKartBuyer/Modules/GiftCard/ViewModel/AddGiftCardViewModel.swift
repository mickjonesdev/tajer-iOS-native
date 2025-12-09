//
//  AddGiftCardViewModel.swift
//  YoKartBuyer
//
//  Created by iOS on 26/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import Foundation
protocol AddGiftCardViewModelDelegate: AnyObject {
    func saveGiftCard(_manager: AddGiftCardViewModel, didsaveGiftCardSucessfully message: String)
    func saveGiftCard(_manager: AddGiftCardViewModel, didGetError error: YKApiError)
    func validateMessages(message:String)
}
class AddGiftCardViewModel{
    weak var delegate: AddGiftCardViewModelDelegate?
    var objPaymentSummeryModel:PaymentSummeryModel?
    init(withDelegate delegate: AddGiftCardViewModelDelegate?) {
        self.delegate = delegate
    }
    
    func validateFeilds(order_total_amount:String,ogcards_receiver_name:String,ogcards_receiver_email:String)->Bool{
        let amount = order_total_amount.trimmingCharacters(in: .whitespacesAndNewlines)
        let name = ogcards_receiver_name.trimmingCharacters(in: .whitespacesAndNewlines)
        let email = ogcards_receiver_email.trimmingCharacters(in: .whitespacesAndNewlines)
        if amount == ""{
            delegate?.validateMessages(message: "app_please_enter_amount".localized)
            return false
        }
        if name == ""{
            delegate?.validateMessages(message: "app_please_enter_name".localized)
            return false
        }
        if email == ""{
            delegate?.validateMessages(message: "app_please_enter_email".localized)
            return false
        }
        if !email.isValidEmail {
            delegate?.validateMessages(message:  "app_please_enter_valid_email".localized)
            return false
        }
        return true
    }
    
    func saveGiftCard(order_total_amount:String,ogcards_receiver_name:String,ogcards_receiver_email:String) {
        if self.validateFeilds(order_total_amount: order_total_amount, ogcards_receiver_name: ogcards_receiver_name, ogcards_receiver_email: ogcards_receiver_email){
            Utils.showLoading()
            APIHelper.makeAPIRequest(forAPI: .setupGiftCard(order_total_amount: order_total_amount, ogcards_receiver_name: ogcards_receiver_name, ogcards_receiver_email: ogcards_receiver_email), responseType: PaymentSummeryModel.self) { [weak self] (response) in
                guard let `self` = self else { return }
                switch response {
                case .error(let error):
                    self.delegate?.saveGiftCard(_manager: self, didGetError: error)
                case .success(let responseData, let responseMessage):
                    if let response = responseData {
                        self.objPaymentSummeryModel = response
                        self.delegate?.saveGiftCard(_manager: self, didsaveGiftCardSucessfully: responseMessage ?? "")
                    }
                    
                }
            }
        }
    }
}
