//
//  sellerInfo.swift
//  YoKartBuyer
//
//  Created by Mac on 9/20/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol moreSellerInfoListDelegate: AnyObject {
    func sellerDetails(_ cell: sellerInfo)
}

protocol askQuestiontoShopDelegate: AnyObject {
    func askQuestion(_ cell: sellerInfo)
}

protocol viewSellerShopDelegate: AnyObject {
    func viewShop(_ cell: sellerInfo)
}


class sellerInfo: UITableViewCell {
    @IBOutlet weak var shopname: UILabel!
    @IBOutlet weak var headerTxt: UILabel!
    @IBOutlet weak var askQuestionBtn: UIButton!
    @IBOutlet weak var viewMoreSellerBtn: UIButton!
    
    
    var sellerListDelegate : moreSellerInfoListDelegate?
    var askQusDelegate : askQuestiontoShopDelegate?
    var shopDelegate : viewSellerShopDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func setupSellerOptions(sellerData : Shop?,moreSellerOptions : [MoreSellersArr]) {
        let labelTxt = "app_sold_by".localized
        headerTxt.text = labelTxt
        shopname.text = sellerData?.shop_name ?? ""
        askQuestionBtn.setTitle("app_ask_questions".localized, for: .normal)
        askQuestionBtn.setTitleColor(UIColor.appThemeNavigationColor, for: .normal)
        if moreSellerOptions.count != 0 {
            viewMoreSellerBtn.setTitle("app_view_more_sellers".localized, for: .normal)
            viewMoreSellerBtn.isUserInteractionEnabled = true
            askQuestionBtn.setTitleColor(UIColor.appThemeNavigationColor, for: .normal)
        } else {
            viewMoreSellerBtn.setTitle("", for: .normal)
            viewMoreSellerBtn.isUserInteractionEnabled = false
        }
        
    }
    
    @IBAction func askQuestionBtnPress(_ sender: Any) {
        askQusDelegate?.askQuestion(self)
    }
   
    
    @IBAction func viewMoresellerPress(_ sender: Any) {
        sellerListDelegate?.sellerDetails(self)
        
    }
    
    @IBAction func viewshopBtnPress(_ sender: Any) {
        shopDelegate?.viewShop(self)
    }
  
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
