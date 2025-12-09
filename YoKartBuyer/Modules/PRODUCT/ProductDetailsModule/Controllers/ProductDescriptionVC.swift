//
//  ProductDescriptionVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import WebKit

class ProductDescriptionVC: UIViewController {
    
    var productInfo: WishListProductsModel?
    @IBOutlet weak var productDetailtxtView: GrowingTextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.productDetailtxtView.text = ""
        productDetailtxtView.isEditable = false
        if productInfo?.product_description?.trim == "" {
            Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized)
        } else {
            Utils.removeEmptyIndicationView(inView: self.view)
            self.productDetailtxtView.attributedText = productInfo?.product_description?.htmlStringToAttributedString()
          //  self.productDetailtxtView.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        }
    }
}
