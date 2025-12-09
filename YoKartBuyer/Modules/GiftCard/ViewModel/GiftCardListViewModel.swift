//
//  GiftCardListViewModel.swift
//  YoKartBuyer
//
//  Created by iOS on 22/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import Foundation

protocol GiftCardListViewModelDelegate: AnyObject {
    func fetchGiftCardList(_manager: GiftCardListViewModel, didFetchGiftCardListSucessfully message: String)
    func fetchGiftCardList(_manager: GiftCardListViewModel, didGetError error: YKApiError)
    
    func setAutoRenewSubscription(_manager: GiftCardListViewModel, didSetAutoRenewSubscriptionSucessfully message: String)
    func setAutoRenewSubscription(_manager: GiftCardListViewModel, didGetError error: YKApiError)
    
    func renewSubscription(_manager: GiftCardListViewModel, didRenewSubscriptionSucessfully message: String)
    func renewSubscription(_manager: GiftCardListViewModel, didGetError error: YKApiError)
}

class GiftCardListViewModel{
    weak var delegate: GiftCardListViewModelDelegate?
    lazy var controller: GiftCardListManager = {
        return GiftCardListManager(withDelegate: self)
    }()
    var objGiftCardsArrModel : [GiftCardsArrModel]?
    var currentPage = 1
    var totalPage = 1
    var pageSize = 0
    var autoRenew:Bool = false
    var orderPaymentStatusArr:[String]?
    var useStatusArr:[String]?
    init(withDelegate delegate: GiftCardListViewModelDelegate?) {
        self.delegate = delegate
    }
    func fetchGiftCardList(page: String, keyword:String,ogcards_status:String,order_payment_status:String){
        if self.totalPage >= currentPage{
            Utils.showLoading()
            controller.fetchGiftCardList(page: page, keyword: keyword, ogcards_status: ogcards_status, order_payment_status: order_payment_status)
        }
    }
    private func setGiftCardData(_manager: GiftCardListManager,message: String){
        if let objGiftCardListModel = _manager.objGiftCardListModel{
            self.totalPage = objGiftCardListModel.pageCount?.toInt ?? 0
            self.pageSize = objGiftCardListModel.pageSize?.toInt ?? 0
            self.orderPaymentStatusArr = objGiftCardListModel.orderPaymentStatusArr
            self.useStatusArr = objGiftCardListModel.useStatusArr
            if let list = objGiftCardListModel.giftCards{
                if self.currentPage == 1{
                    self.objGiftCardsArrModel = list
                }else{
                    self.objGiftCardsArrModel?.append(contentsOf: list)
                }
            }
        }
        self.delegate?.fetchGiftCardList(_manager: self, didFetchGiftCardListSucessfully: message)
    }
}
extension GiftCardListViewModel:GiftCardListManagerDelegate{
    func fetchGiftCardList(_manager: GiftCardListManager, didFetchGiftCardListSucessfully message: String) {
        self.setGiftCardData(_manager: _manager, message: message)
    }
    
    func fetchGiftCardList(_manager: GiftCardListManager, didGetError error: YKApiError) {
        self.delegate?.fetchGiftCardList(_manager: self, didGetError: error)
    }
    
    func setAutoRenewSubscription(_manager: GiftCardListManager, didsetAutoRenewSubscriptionSucessfully message: String) {
        
    }
    
    func setAutoRenewSubscription(_manager: GiftCardListManager, didGetError error: YKApiError) {
        
    }
    
    func renewSubscription(_manager: GiftCardListManager, didRenewSubscriptionSucessfully message: String) {
        
    }
    
    func renewSubscription(_manager: GiftCardListManager, didGetError error: YKApiError) {
        
    }
    
    
}
