//
//  DebitTranscationsViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/26/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol DebitTranscationsViewModelDelegate:AnyObject {
    
    func fetchDebitTransactionsList(_viewModel: DebitTranscationsViewModel, didFetchTranstionListSucessfully newindexPaths: [IndexPath])
    func fetchTransactionsList(_viewModel: DebitTranscationsViewModel, didGetError error: YKApiError)
    func refershTranscationList()
}


class DebitTranscationsViewModel {
    
    //MARK:- Variables
    
    weak var delegate: DebitTranscationsViewModelDelegate?
    
    var debitTrnastionsCellVMs: [TrnascationCellViewModel] = []
    var transtionListing: [CreditsListing] = []
    
    //MARK:- INIT
    
    init(withDelegate delegate: DebitTranscationsViewModelDelegate) {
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
        if self.debitTrnastionsCellVMs.count < controller.transcationList.count {
            debitTrnastionsCellVMs = controller.transcationList.map({ TrnascationCellViewModel(transcationModel: $0)})
            self.delegate?.refershTranscationList()
        } else {
            let newTranstions = controller.transcationList[debitTrnastionsCellVMs.count...]
            let newTranstionCellVms = newTranstions.map({ TrnascationCellViewModel(transcationModel: $0) })
            let newIndexPath = newTranstionCellVms.enumerated().map {
                IndexPath(item: self.debitTrnastionsCellVMs.count + $0.offset, section: 0)
            }
            self.debitTrnastionsCellVMs.append(contentsOf: newTranstionCellVms)
            self.delegate?.fetchDebitTransactionsList(_viewModel: self, didFetchTranstionListSucessfully: newIndexPath)
        }
    }
    
    
    
}


//MARK:- Manager Delegate Methods

extension DebitTranscationsViewModel: TranstionsListManagerDelegate {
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

