//
//  TrnascationCellViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/26/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


class TrnascationCellViewModel {
    
    var transcationDebit: String?
    var transcationCredit: String?
    var paymentType: String?
    var date: String?
    var transcationComment: String?
    var transcationStatus: String?
    var transcationStatusLable: String?
    var transcationId: String?
    var transactionUtxn:String?
    
    init(transcationModel: CreditsListing) {
        self.transcationCredit = transcationModel.utxn_credit
        self.transcationDebit = transcationModel.utxn_debit
        self.paymentType = transcationModel.txnPaymentType
        self.transcationId = transcationModel.utxn_id
        self.date = transcationModel.utxn_date
        self.transcationComment = transcationModel.utxn_comments
        self.transcationStatus = transcationModel.utxn_status
        self.transcationStatusLable = transcationModel.utxn_statusLabel
        self.transactionUtxn = transcationModel.utxn_comments
     }
    
    
}
