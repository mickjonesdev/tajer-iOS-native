//
//  QuantityVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/8/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol updateCartDelegate {
    func  cartUpdate(ItemCount : Int,key : String)
}


class QuantityVC: BaseVC {
    
    @IBOutlet weak var quantiyheaderLbl: UILabel!
    @IBOutlet weak var quantiyTxt: UITextField!
    @IBOutlet weak var cancelBtn: MSBButton!
    @IBOutlet weak var saveBtn: MSBButton!
    @IBOutlet weak var alretMsge: UILabel!
    
    var stockQuantiy = ""
    var productname = ""
    var productKey = ""
    var delegate : updateCartDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        cancelBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        saveBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        quantiyTxt.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        quantiyheaderLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        alretMsge.font = UIFont.appFont(.NunitoSansRegular, size: 10.0)
    }
    
    @IBAction func cancelBtnActn(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    @IBAction func saveBtnActn(_ sender: Any) {
        if quantiyTxt.isEmpty {
            alretMsge.isHidden = false
            self.alretMsge.text = "app_please_enter_valid_item_qty".localized
            return
        }
        if (quantiyTxt.text?.toDouble) == nil {
            self.alretMsge.text = "app_please_enter_valid_item_qty".localized
            return
        }
        
        if quantiyTxt.text!.toInt! <= 0 {
            self.alretMsge.text = "app_please_enter_valid_item_qty".localized
            return
        }
        
        if (quantiyTxt.text!.toInt!) > stockQuantiy.toInt!{
            alretMsge.isHidden = false
             self.alretMsge.text = "We're sorry! we have only \(stockQuantiy) of \(productname)"
            return
        }
      
        self.dismiss(animated: true) {
            self.delegate?.cartUpdate(ItemCount: self.quantiyTxt.text!.toInt!, key: self.productKey)
        }
    }
    
}
