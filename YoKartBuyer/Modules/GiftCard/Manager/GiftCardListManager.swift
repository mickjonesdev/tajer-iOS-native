//
//  GiftCardListManager.swift
//  YoKartBuyer
//
//  Created by iOS on 22/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import Foundation
protocol GiftCardListManagerDelegate: AnyObject {
    func fetchGiftCardList(_manager: GiftCardListManager, didFetchGiftCardListSucessfully message: String)
    func fetchGiftCardList(_manager: GiftCardListManager, didGetError error: YKApiError)
    
    func setAutoRenewSubscription(_manager: GiftCardListManager, didsetAutoRenewSubscriptionSucessfully message: String)
    func setAutoRenewSubscription(_manager: GiftCardListManager, didGetError error: YKApiError)
    
    func renewSubscription(_manager: GiftCardListManager, didRenewSubscriptionSucessfully message: String)
    func renewSubscription(_manager: GiftCardListManager, didGetError error: YKApiError)
}
class GiftCardListManager{
    var objGiftCardListModel:GiftCardListModel?
    weak var delegate: GiftCardListManagerDelegate?
    init(withDelegate delegate: GiftCardListManagerDelegate?) {
        self.delegate = delegate
    }
    
    func fetchGiftCardList(page: String, keyword:String,ogcards_status:String,order_payment_status:String) {
        APIHelper.makeAPIRequest(forAPI: .searchGiftCard(page: page, keyword: keyword, ogcards_status: ogcards_status, order_payment_status: order_payment_status), responseType: GiftCardListModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
            case .error(let error):
                self.delegate?.fetchGiftCardList(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.objGiftCardListModel = response
                    self.delegate?.fetchGiftCardList(_manager: self, didFetchGiftCardListSucessfully: responseMessage?.localizedDescription ?? "")
                }
                
            }
        }
    }
//    func setAutoRenewSubscription(value:Bool) {
//        APIHelper.makeAPIRequest(forAPI: .setAutoRenewSubscription(value: value), successCompletion: { [weak self](message) in
//            guard let self = self else { return }
//            self.delegate?.setAutoRenewSubscription(_manager: self, didsetAutoRenewSubscriptionSucessfully: message ?? "")
//        }) {[weak self] (error) in
//            guard let self = self else { return }
//            self.delegate?.setAutoRenewSubscription(_manager: self, didGetError: error)
//        }
//    }
//    
//    func renewSubscription(valueid:String) {
//        APIHelper.makeAPIRequest(forAPI: .renewSubscription(value: valueid), successCompletion: { [weak self](message) in
//            guard let self = self else { return }
//            self.delegate?.renewSubscription(_manager: self, didRenewSubscriptionSucessfully: message ?? "")
//        }) {[weak self] (error) in
//            guard let self = self else { return }
//            self.delegate?.renewSubscription(_manager: self, didGetError: error)
//        }
//    }
}
