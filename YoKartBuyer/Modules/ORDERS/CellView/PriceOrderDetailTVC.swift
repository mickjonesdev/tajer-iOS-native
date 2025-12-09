//
//  PriceOrderDetailTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 05/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PriceOrderDetailTVC: UITableViewCell {

    @IBOutlet weak var priceTablView: UITableView!
    
    @IBOutlet weak var lblBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var vwOrderSeprator: UIView!
    @IBOutlet weak var lblOrderHeight: NSLayoutConstraint!
    @IBOutlet weak var lblOrderDetails: UILabel!
//    @IBOutlet weak var priceDetailKeyLbl: UILabel!
//    @IBOutlet weak var priceDetailValueLbl: UILabel!
    
    var priceDetailArray = [PriceDetail]()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        priceTablView.delegate = self
        priceTablView.dataSource = self
        priceTablView.register(UINib.init(nibName: "PriceListTVC", bundle: nil), forCellReuseIdentifier: "PriceListTVC")
        lblOrderDetails.text = "app_order_details".localized
        lblOrderDetails.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
    }

   
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setupView(priceCellVM: [PriceDetail]?) {
        priceDetailArray = priceCellVM!
//        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
//            priceDetailValueLbl.textAlignment = .left
//        }else {
//            priceDetailValueLbl.textAlignment = .right
//        }
//        priceDetailKeyLbl.attributedText = (priceCellVM?.key ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textGray)
//        priceDetailValueLbl.attributedText = (priceCellVM?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.textBlackColor)
    }
}


extension PriceOrderDetailTVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return priceDetailArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let priceDetailsCell = tableView.dequeueReusableCell(withIdentifier: "PriceListTVC", for: indexPath) as! PriceListTVC
        
        if indexPath.row == (priceDetailArray.count - 1) {
           // priceDetailsCell.vwLine.isHidden = false
    
            priceDetailsCell.priceDetailKeyLbl.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
            priceDetailsCell.priceDetailValueLbl.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
        } else {
            priceDetailsCell.vwLine.isHidden = true
            priceDetailsCell.priceDetailKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
            priceDetailsCell.priceDetailValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        }
        if indexPath.row == (priceDetailArray.count - 2) {
            priceDetailsCell.vwLine.isHidden = false
          
        } else {
            priceDetailsCell.vwLine.isHidden = true
        }
        
        priceDetailsCell.setupView(priceCellVM: priceDetailArray[indexPath.row])
        return priceDetailsCell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 27
    }
}
