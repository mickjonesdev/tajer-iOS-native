//
//  TranstionsTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/10/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class TranstionsTableViewCell: UITableViewCell {

    @IBOutlet weak var imgStatus: UIImageView!
    @IBOutlet weak var transcationIdLbl: UILabel!
    @IBOutlet weak var timeSlotLbl: UILabel!
    @IBOutlet weak var amountLbl: UILabel!
    @IBOutlet weak var paymentStatusLbl: UILabel!
    @IBOutlet weak var statusIndicator: MSBView!
    @IBOutlet weak var lblComission: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupView()
    }
    
    func setupView() {
        
        transcationIdLbl.font = UIFont.appFont(DefaultFont.NunitoSansRegular
                                       , size: 14.0)!
        timeSlotLbl.font = UIFont.appFont(DefaultFont.NunitoSansRegular
                                       , size: 13.0)!
        amountLbl.font = UIFont.appFont(DefaultFont.NunitoSansExtraBold
                                       , size: 20.0)!
        paymentStatusLbl.font = UIFont.appFont(DefaultFont.NunitoSansRegular
                                       , size: 12.0)!
        contentView.backgroundColor = .appBaggroundColor
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    func setupView(model: TrnascationCellViewModel, currency: String) {
        transcationIdLbl.text =  model.transcationId ?? ""
        
        lblComission.text = model.transactionUtxn
        timeSlotLbl.text = model.date?.replacingOccurrences(of: "-", with: " ")
        paymentStatusLbl.text = model.transcationStatusLable
        if model.paymentType == "1" {
            amountLbl.text = "+\(model.transcationCredit ?? "")"
            amountLbl.textColor = .black
        } else {
            amountLbl.text =  "-\(model.transcationDebit ?? "")"
            amountLbl.textColor = .black
        }
        imgStatus.image = nil
        if model.transcationStatus == "0" {
            paymentStatusLbl.textColor = .black
            imgStatus.image = UIImage(named: "white-cancel")
            statusIndicator.backgroundColor = .redThemeColor
        } else {
            paymentStatusLbl.textColor = .black
            imgStatus.image = UIImage(named: "ic_small_white_tick")
            statusIndicator.backgroundColor = .greemTranstationColor
        }
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
