//
//  OrderDetailStatusTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderDetailStatusTableViewCell: UITableViewCell {
   
    @IBOutlet private weak var orderstatusKeyLbl: UILabel!
    @IBOutlet private weak var statusIndicateview: MSBView!
    @IBOutlet private weak var statusValueLbl: UILabel!
    
    @IBOutlet weak var lblDate: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _setupFont()
    }
    
    
    private func _setupFont() {
        orderstatusKeyLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        statusValueLbl.font = UIFont.appFont(.NunitoSansMedium, size: 15.0)
        lblDate.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
    }
    
    func setupView(orderItemDetails: ChildOrderDetail?, invoiceNumber: String?) {
        orderstatusKeyLbl.text = "app_order_status".localized
        
        statusValueLbl.text = orderItemDetails?.orderstatus_identifier
        

        let formattedDate =  orderItemDetails?.order_date_added?.toDate(withFormat: "yyyy-MM-dd HH:mm:ss").toString(dateFormat: DateFormatterType.newDateFormat.rawValue)
       
        lblDate.text = formattedDate
        
        
        if let color = orderItemDetails?.orderstatus_color_code {
            statusIndicateview.backgroundColor = hexStringToUIColor(hex: color)
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
