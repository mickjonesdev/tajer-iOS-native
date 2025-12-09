//
//  MoresellerListViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 9/20/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit


class MoresellerListViewController: UIViewController {
    @IBOutlet weak var sellerTableview: UITableView!
    
    var sellerArray : [MoreSellersData] = []
    var currencycode = ""
    var productName = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationItem.title = productName
        sellerTableview.reloadData()
        // Do any additional setup after loading the view.
    }
   
}
//MARK:- Tableview Methods

extension MoresellerListViewController : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         return sellerArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ViewSellerDetailsCell", for: indexPath) as! ViewSellerDetailsCell
        cell.shopNameTxt.attributedText = sellerArray[indexPath.row].shop_name?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!).addForgroundColor(.buttonbagroundColor)
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
            cell.currentPriceTxt.textAlignment = .left
        }else {
            cell.currentPriceTxt.textAlignment = .right
        }
        
        let discountPrice =  getFormattedPrice(cost: sellerArray[indexPath.row].theprice ?? "")
        let productCombinedPrice = (discountPrice).toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        cell.currentPriceTxt.attributedText = productCombinedPrice
        
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.Product.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        detailVC.productID = sellerArray[indexPath.row].selprod_id ?? ""
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.productName = productName
        self.navigationController?.pushViewController(detailVC, animated: true)
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 64
        
    }
    
    
}
