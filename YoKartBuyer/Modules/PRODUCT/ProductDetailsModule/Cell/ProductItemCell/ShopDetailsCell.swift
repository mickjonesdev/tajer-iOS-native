//
//  ShopDetailsCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/23/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ShopDetailsCell: UITableViewCell {
    
    //MARK:- IBOulets
    @IBOutlet weak var shopNameBtn: UIButton!
    @IBOutlet weak var askQuestionBtn: UIButton!
    @IBOutlet weak var viewMoreSellerBtn: UIButton!
    
    //MARK:- Variables
    var shopData : Shop?
    var productModel : SingleProductModel?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        shopNameBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        askQuestionBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        viewMoreSellerBtn.titleLabel?.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
    }
    
    func setupShopUI(shopData cellVM : SingleProductModel) {
        shopData = cellVM.shop
        productModel = cellVM
        shopNameBtn.setTitle(cellVM.shop?.shop_name, for: .normal)
        askQuestionBtn.setTitle("app_ask_questions".localized, for: .normal)
        viewMoreSellerBtn.setTitle("app_view_more_sellers".localized, for: .normal)
        if cellVM.product?.data?.moreSellersArr?.count == 0 || cellVM.product?.data?.moreSellersArr?.count == nil {
            viewMoreSellerBtn.isHidden = true
        } else {
            viewMoreSellerBtn.isHidden = false
        }
        
    }
    
    
    //MARK:- Cell Button Actions
    @IBAction func openStoreBtnPress(_ sender: Any) {
        guard let shopId = shopData?.shop_id else { return }
        Utils.topViewController()?.handleShopDetailsPage(shopId: shopId, shopName: "")
    }
    
    
    @IBAction func askQuestionBtnPress(_ sender: Any) {
        guard let shopId = shopData?.shop_id?.toInt else { return }
        Utils.topViewController()?.askQuestionPage(shopId: shopId, shopName: shopData?.shop_name ?? "")
    }
    
    @IBAction func viewMoreSellerBtnPress(_ sender: Any) {
       //Utils.topViewController()?.viewMoreSeller(productTitle: productModel?.product?.data?.selprod_title ?? "", currency: productModel?.currencySymbol ?? "", moreSellerList:  productModel?.product?.data?.moreSellersArr ?? [])
    }
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
