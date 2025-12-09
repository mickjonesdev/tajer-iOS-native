//
//  OrderDetailPaymentTypeTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderDetailPaymentTypeTableViewCell: UITableViewCell {
    @IBOutlet weak var paymentMethodKeyLbl: UILabel!
    @IBOutlet weak var paymentMethodValueLbl: UILabel!
    @IBOutlet weak var lblShippingKey: UILabel!
    @IBOutlet weak var payNowBtn: UIButton!
    @IBOutlet weak var lblShippingValue: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblDevider: UILabel!
    
    
    
    var isGetOrderRecipt : ((Bool) -> ())? = nil
    var isPayNowBtnPress: ((Bool) -> ())? = nil
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _setupFont()
    }
    
    
    private func _setupFont() {
        paymentMethodKeyLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        paymentMethodValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
      
        payNowBtn.titleLabel?.font =  UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        lblShippingKey.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        lblShippingValue.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        lblDate.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }

    @IBAction func emailRecieptBtnPress(_ sender: Any) {
        isGetOrderRecipt?(true)
        
    }
    
    @IBAction func payNowBtnPress(_ sender: Any) {
        isPayNowBtnPress?(true)
    }
    
    func setupView(paymentType: String, orderID: String, orderData: ViewOrderData?) {
        let orderDetails = orderData?.childOrderDetail?.first
        if orderDetails?.orderstatus_id == OrderStatusType.paymentPending.value && orderDetails?.plugin_code == "TransferBank" {
            payNowBtn.isHidden = false
        } else {
            payNowBtn.isHidden = true
        }
        payNowBtn.setAttributedTitle("app_pay_now".localized.toAttributedString().addUnderline(), for: .normal)
        payNowBtn.tintColor = .userAunteticationPageColor
        paymentMethodKeyLbl.text = "app_payment_method".localized
        paymentMethodValueLbl.text = paymentType
        if paymentType.trimmingCharacters(in: .whitespacesAndNewlines) == ""{
            self.paymentMethodKeyLbl.text = ""
            self.lblDevider.isHidden = true
        }
        
        
        if orderData?.orderDetail?.pickupDetail?.opshipping_date == nil {
            
            if orderDetails?.op_product_type != "1" {
                
                lblShippingKey.isHidden = true
                lblShippingValue.isHidden = true
                lblDate.isHidden = true
    //            lblShippingValue.isHidden = true
    //            lblShippingKey.isHidden = true
                
            } else {
                lblShippingKey.isHidden = false
                lblShippingValue.isHidden = false
                lblDate.isHidden = false
                lblShippingKey.text = "app_shipping_mode".localized
                lblShippingValue.text = orderDetails?.opshipping_label
                lblDate.text = ""
            }

            
        } else {
            lblShippingKey.isHidden = false
            lblShippingValue.isHidden = false
            lblDate.isHidden = false
            lblShippingKey.text = "app_pickup_date_and_time".localized
            let slotDetails = orderData?.orderDetail?.pickupDetail
            let slotTime = (slotDetails?.opshipping_time_slot_from ?? "") + " - " + (slotDetails?.opshipping_time_slot_to ?? "")
            lblShippingValue.text = slotTime
            lblDate.text = slotDetails?.opshipping_date
        }
        
       
        
        //emailReciept.text = "app_email_order_receipt".localized
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
