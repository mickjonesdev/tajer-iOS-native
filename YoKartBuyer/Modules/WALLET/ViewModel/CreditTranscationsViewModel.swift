//
//  CreditTranscationsViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/26/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol CreditTranscationsViewModelDelegate:AnyObject {
    
    func fetchCreditTransactionsList(_viewModel: CreditTranscationsViewModel, didFetchTranstionListSucessfully newindexPaths: [IndexPath])
    func fetchTransactionsList(_viewModel: CreditTranscationsViewModel, didGetError error: YKApiError)
    func refershTranscationList()
}


class CreditTranscationsViewModel {
    
    //MARK:- Variables
    
    weak var delegate: CreditTranscationsViewModelDelegate?
    
    var creditTrnastionsCellVMs: [TrnascationCellViewModel] = []
    var transtionListing: [CreditsListing] = []
    
    //MARK:- INIT
    
    init(withDelegate delegate: CreditTranscationsViewModelDelegate) {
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
    
    func fetchNextPageTranscations(type: Int) {
        controller.fetchTransactionsList(transcationType: type)
    }
    
    
    func createAllTranstionListIndexPath() {
        if self.creditTrnastionsCellVMs.count < controller.transcationList.count {
            creditTrnastionsCellVMs = controller.transcationList.map({ TrnascationCellViewModel(transcationModel: $0)})
            self.delegate?.refershTranscationList()
        } else {
            let newTranstions = controller.transcationList[creditTrnastionsCellVMs.count...]
            let newTranstionCellVms = newTranstions.map({ TrnascationCellViewModel(transcationModel: $0) })
            let newIndexPath = newTranstionCellVms.enumerated().map {
                IndexPath(item: self.creditTrnastionsCellVMs.count + $0.offset, section: 0)
            }
            self.creditTrnastionsCellVMs.append(contentsOf: newTranstionCellVms)
            self.delegate?.fetchCreditTransactionsList(_viewModel: self, didFetchTranstionListSucessfully: newIndexPath)
        }
    }
    
    
    
}


//MARK:- Manager Delegate Methods

extension CreditTranscationsViewModel: TranstionsListManagerDelegate {
    func withDrawPayouts(_manager: TranstionsListManager, didFetchPayoutMethodsSucessfully message: String) {
        print("")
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
