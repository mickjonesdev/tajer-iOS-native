//
//  TranstionsListManager.swift
//  YoKartBuyer
//
//  Created by Mac on 10/23/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol TranstionsListManagerDelegate:AnyObject {
    func fetchAllTransactionsList(_manager: TranstionsListManager, didFetchTranstionListSucessfully newindexPaths: [CreditsListing])
    func fetchCreditTransactionsList(_manager: TranstionsListManager,didFetchTranstionListSucessfully newindexPaths: [CreditsListing])
    func fetchDebitTransactionsList(_manager: TranstionsListManager,didFetchTranstionListSucessfully newindexPaths: [CreditsListing])
    func fetchTransactionsList(_manager: TranstionsListManager, didGetError error: YKApiError)
    func withDrawPayouts(_manager: TranstionsListManager, didFetchPayoutMethodsSucessfully message: String)
    
    func redeemGiftCard(_manager: TranstionsListManager, didGetError error: YKApiError)
    func redeemGiftCard(_manager: TranstionsListManager, didredeemGiftCardSucessfully message: String)
}

extension TranstionsListManagerDelegate{
    func redeemGiftCard(_manager: TranstionsListManager, didGetError error: YKApiError){
        
    }
    func redeemGiftCard(_manager: TranstionsListManager, didredeemGiftCardSucessfully message: String){
        
    }
}

class TranstionsListManager {
    
    //MARK:- Variables
    
    weak var delegate: TranstionsListManagerDelegate?
    
    var page = 1
    var allTranscationsList: WalletTransactionsModel?
    var transcationList:[CreditsListing] = []
    var payoutDetails: WithDrawRequestPayoutModel?
    
    
    
    //MARK:- INIT
    
    init(withDelegate delegate: TranstionsListManagerDelegate?) {
        self.delegate = delegate
    }
    
    
    //MARK:- Call Network Manager Class  //
    
    func fetchTransactionsList(transcationType: Int) {
        YKNetworkHelper().makeAPIRequest(forAPI: .fetchTrnascationsList(debit_credit_type: transcationType, page: page), responseType: WalletTransactionsModel.self) { [weak self] (response) in
            switch response {
                
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.fetchTransactionsList(_manager: self, didGetError: error)
            case .success(let responseData, _):
                guard let `self` = self else { return }
                 guard let transtionData = responseData else { return }
                self.allTranscationsList = transtionData
                
                guard let trnascationList = transtionData.creditsListing else {
                    self.delegate?.fetchAllTransactionsList(_manager: self, didFetchTranstionListSucessfully: [])
                    return
                }
                
                if self.page == 1 {
                    self.transcationList = []
                }
                
                if trnascationList.count > 0 {
                    self.transcationList.append(contentsOf: trnascationList)
                    self.page += 1
                }
                self.delegate?.fetchAllTransactionsList(_manager: self, didFetchTranstionListSucessfully: trnascationList)
            }
        }
    }
    
    
    func fetchWithdrawPayOuts()  {
        APIHelper.makeAPIRequest(forAPI: .fetchWithdrawPayoutMethods, responseType: WithDrawRequestPayoutModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.fetchTransactionsList(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.payoutDetails = response
                }
                self.delegate?.withDrawPayouts(_manager: self, didFetchPayoutMethodsSucessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func redeemGiftCard(codeValue: String)  {
        APIHelper.makeAPIRequest(forAPI: .redeemGiftCard(codeValue: codeValue), responseType: WithDrawRequestPayoutModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.redeemGiftCard(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.payoutDetails = response
                }
                self.delegate?.redeemGiftCard(_manager: self, didredeemGiftCardSucessfully: responseMessage ?? "")
            }
        }
    }
        
}
