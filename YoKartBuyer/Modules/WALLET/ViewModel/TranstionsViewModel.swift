//
//  TranstionsViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/23/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

enum Transactions {
    case allTransactionsList
    case creditTransactions
    case debeitTransactions
    
    var type: Int {
        switch self {
            
        case .allTransactionsList:
            return -1
        case .creditTransactions:
            return 1
        case .debeitTransactions:
            return 2
        }
    }
}


protocol TransactionsViewModelDelegate:AnyObject {
    
    func fetchAllTransactionsList(_viewModel: TransactionsViewModel, didFetchTranstionListSucessfully newindexPaths: [IndexPath])
    func fetchTransactionsList(_viewModel: TransactionsViewModel, didGetError error: YKApiError)
    func refershTranscationList()
    func withDrawPayouts(_manager: TransactionsViewModel, didFetchPayoutMethodsSucessfully message: String)
    
    func redeemGiftCard(_viewModel: TransactionsViewModel, didGetError error: YKApiError)
    func redeemGiftCard(_manager: TransactionsViewModel, didRedeemGiftCardSucessfully message: String)
}
extension TransactionsViewModelDelegate{
    func redeemGiftCard(_viewModel: TransactionsViewModel, didGetError error: YKApiError){
        
    }
    func redeemGiftCard(_manager: TransactionsViewModel, didRedeemGiftCardSucessfully message: String){
        
    }
}


class TransactionsViewModel {
    
    //MARK:- Variables
    
    weak var delegate: TransactionsViewModelDelegate?
    
    var allTrnastionsCellVMs: [TrnascationCellViewModel] = []
    var transtionListing: [CreditsListing] = []
    var trancationDetails: WalletTransactionsModel?
    
    //MARK:- INIT
    
    init(withDelegate delegate: TransactionsViewModelDelegate?) {
        self.delegate = delegate
    }
    
    lazy var controller: TranstionsListManager = {
        return TranstionsListManager(withDelegate: self)
    }()
    
    
    func fetchTransactionsList(transactionType: Int) {
        Utils.showLoading()
        controller.page = 1
        controller.fetchTransactionsList(transcationType: transactionType)
    }
    
    func fetchPayouts() {
        Utils.showLoading()
        controller.fetchWithdrawPayOuts()
    }
    
    func fetchNextPageTranscations(type: Int) {
        controller.fetchTransactionsList(transcationType: type)
    }
    
    func redeemGiftCard(codeValue: String)  {
        controller.redeemGiftCard(codeValue: codeValue)
    }
    func createAllTranstionListIndexPath() {
        trancationDetails = controller.allTranscationsList
        if self.allTrnastionsCellVMs.count < controller.transcationList.count {
            allTrnastionsCellVMs = controller.transcationList.map({ TrnascationCellViewModel(transcationModel: $0)})
            self.delegate?.refershTranscationList()
        } else {
            let newTranstions = controller.transcationList[allTrnastionsCellVMs.count...]
            let newTranstionCellVms = newTranstions.map({ TrnascationCellViewModel(transcationModel: $0) })
            let newIndexPath = newTranstionCellVms.enumerated().map {
                IndexPath(item: self.allTrnastionsCellVMs.count + $0.offset, section: 0)
            }
            self.allTrnastionsCellVMs.append(contentsOf: newTranstionCellVms)
            self.delegate?.fetchAllTransactionsList(_viewModel: self, didFetchTranstionListSucessfully: newIndexPath)
        }
    }
    
    
    
}


//MARK:- Manager Delegate Methods

extension TransactionsViewModel: TranstionsListManagerDelegate {
    func redeemGiftCard(_manager: TranstionsListManager, didGetError error: YKApiError) {
        self.delegate?.redeemGiftCard(_viewModel: self, didGetError: error)
    }
    
    func redeemGiftCard(_manager: TranstionsListManager, didredeemGiftCardSucessfully message: String) {
        self.delegate?.redeemGiftCard(_manager: self, didRedeemGiftCardSucessfully: message)
    }
    
    func withDrawPayouts(_manager: TranstionsListManager, didFetchPayoutMethodsSucessfully message: String) {
        self.delegate?.withDrawPayouts(_manager: self, didFetchPayoutMethodsSucessfully: message)
    }
    
    func fetchAllTransactionsList(_manager: TranstionsListManager, didFetchTranstionListSucessfully newindexPaths: [CreditsListing]) {
        createAllTranstionListIndexPath()
    }
    
    func fetchCreditTransactionsList(_manager: TranstionsListManager, didFetchTranstionListSucessfully newindexPaths: [CreditsListing]) {
        print("")
    }
    
    func fetchDebitTransactionsList(_manager: TranstionsListManager, didFetchTranstionListSucessfully newindexPaths: [CreditsListing]) {
        print("")
    }
    
    func fetchTransactionsList(_manager: TranstionsListManager, didGetError error: YKApiError) {
        self.delegate?.fetchTransactionsList(_viewModel: self, didGetError: error)
    }
    
  
    
    
}
