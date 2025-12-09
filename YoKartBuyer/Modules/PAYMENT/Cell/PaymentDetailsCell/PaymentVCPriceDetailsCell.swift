//
//  PaymentVCPriceDetailsCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/25/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class PaymentVCPriceDetailsCell: UITableViewCell {
    @IBOutlet weak var priceDetailsHeaderTxt: UILabel!
    @IBOutlet weak var priceDetailsTableView: UITableView!
    @IBOutlet weak var totalPriceKeyLabel: UILabel!
    @IBOutlet weak var priceValueLabel: UILabel!
    
    var paymentResponseData : PaymentSummeryModel?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        priceDetailsHeaderTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        totalPriceKeyLabel.font = UIFont.appFont(.NunitoSansRegular, size: 17.0)
        priceValueLabel.font = UIFont.appFont(.NunitoSansRegular, size: 18.0)

        priceDetailsHeaderTxt.text = "app_price_details".localized
        priceDetailsTableView.dataSource = self
        priceDetailsTableView.delegate = self
    }
    
    func setUpPriceDetailsView(paymentData : PaymentSummeryModel?) {
        totalPriceKeyLabel.text = paymentData?.netPayable?.value
        priceValueLabel.text = paymentData?.netPayable?.key
        paymentResponseData = paymentData
        priceDetailsTableView.reloadData()
     }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- Tableview Methods

extension PaymentVCPriceDetailsCell : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return paymentResponseData?.priceDetail?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! rateListCell
        cell.tiitleLbl.text = paymentResponseData?.priceDetail?[indexPath.row].key
        cell.rateValue.text = paymentResponseData?.priceDetail?[indexPath.row].value
        cell.selectionStyle = .none
        return cell
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 30
    }
    
    
}
