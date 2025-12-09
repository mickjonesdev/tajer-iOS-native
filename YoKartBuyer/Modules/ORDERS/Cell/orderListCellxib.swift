//
//  orderListCellxib.swift
//  YoKartBuyer
//
//  Created by Mac on 6/10/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class orderListCellxib: UITableViewCell {
    @IBOutlet weak var productNameTxt: UILabel!
    @IBOutlet weak var orderDateLbl: UILabel!
    @IBOutlet weak var orderIdLbl: UILabel!
    @IBOutlet weak var productImg: UIImageView!
    @IBOutlet weak var shippedViewLbl: MSBLabel!
    @IBOutlet weak var quantiyLbl: MSBLabel!
    @IBOutlet weak var indicationView: MSBView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var lblViewCompleteOrder: UILabel!
    var orderResponse: OrdersListModel?
    var viewCompleteOrderClouser:((_ orderId:String?, _ orderNumber:String?,_ isFromOrderPlaced:Bool)->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
         _setupFont()
    }
    
    private func _setupFont() {
        productNameTxt.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        orderIdLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        quantiyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        shippedViewLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        orderDateLbl.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        lblViewCompleteOrder.attributedText = "app_view_complete_order".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()

        let gestureRecog = UITapGestureRecognizer(target: self, action: #selector(self.didTapOnViewCompleteOrder(_:)))
        lblViewCompleteOrder.addGestureRecognizer(gestureRecog)
        lblViewCompleteOrder.isUserInteractionEnabled = true
       
    }
    
//    @IBAction func didTapOnViewCompleteOrder(_ sender: Any) {
//        self.viewCompleteOrderClouser?(self.orderResponse?.order_id,self.orderResponse?.op_invoice_number,true)
//    }
    @objc func didTapOnViewCompleteOrder(_ tapgesture:UIGestureRecognizer){
        self.viewCompleteOrderClouser?(self.orderResponse?.order_id,self.orderResponse?.op_invoice_number,true)
    }
    func setupView(orderResponse: OrdersListModel) {
        
       
        self.orderResponse = orderResponse
        lblViewCompleteOrder.isHidden = true
        lblViewCompleteOrder.attributedText = "".toAttributedString()
        if let totalOrderInt = orderResponse.totOrders?.toInt{
            if totalOrderInt > 1{
                lblViewCompleteOrder.isHidden = false
                lblViewCompleteOrder.attributedText = "app_view_complete_order".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()
            }
        }
        productNameTxt.text = orderResponse.op_selprod_title
        orderIdLbl.text = "#" + (orderResponse.op_invoice_number)!
        
        let qtykey = "\(orderResponse.op_qty ?? "") | \(orderResponse.op_selprod_options ?? "")"
        quantiyLbl.text = "app_quantity".localized + " "  + qtykey
        
        let formattedDate =  orderResponse.order_date_added?.toDate(withFormat: "yyyy-MM-dd HH:mm:ss").toString(dateFormat: DateFormatterType.newDateFormat.rawValue)
        orderDateLbl.text = formattedDate
        if let url = URL(string: orderResponse.product_image_url ?? "") {
            productImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        shippedViewLbl.text = orderResponse.orderstatus_name
        
        if let color = orderResponse.orderstatus_color_code {
            let bagroundColor = hexStringToUIColor(hex: color)
            indicationView.backgroundColor = bagroundColor
        }
        

    }
    func setupView(orderChildResponse: ChildOrderDetail) {
        lblViewCompleteOrder.isHidden = true
        lblViewCompleteOrder.attributedText = "".toAttributedString()
        productNameTxt.text = orderChildResponse.op_selprod_title
        orderIdLbl.text = "#" + (orderChildResponse.op_invoice_number)!
        
        let qtykey = "\(orderChildResponse.op_qty ?? "") | \(orderChildResponse.op_selprod_options ?? "")"
        quantiyLbl.text = "app_quantity".localized + " "  + qtykey
        
        let formattedDate =  orderChildResponse.order_date_added?.toDate(withFormat: "yyyy-MM-dd HH:mm:ss").toString(dateFormat: DateFormatterType.newDateFormat.rawValue)
        orderDateLbl.text = formattedDate
        if let url = URL(string: orderChildResponse.product_image_url ?? "") {
            productImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        shippedViewLbl.text = orderChildResponse.orderstatus_name
        
        if let color = orderChildResponse.orderstatus_color_code {
            let bagroundColor = hexStringToUIColor(hex: color)
            indicationView.backgroundColor = bagroundColor
        }
        

    }
}
