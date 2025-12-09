//
//  SaveLaterItemTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class SaveLaterItemTableViewCell: UITableViewCell {
    @IBOutlet weak var productNamelbl: UILabel!
    @IBOutlet weak var producImgView: MSBImageView!
    @IBOutlet weak var optionsLbl: UILabel!
    @IBOutlet weak var sellproductPriceLbl: UILabel!
    @IBOutlet weak var deleteBtn: MSBButton!
    @IBOutlet weak var movetoCartBtn: MSBButton!
    @IBOutlet weak var soldByLbl: UILabel!
    @IBOutlet weak var imgContainerView: UIView!

    //MARK:- Variables
    
    var cancel:((CartProductCellVM?) -> ())? = nil
    var movetoCart:((CartProductCellVM?) -> ())? = nil
    var cartItemCellVM: CartProductCellVM?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
       setupCellUI()
    }
    
    
    func setupCellUI() {
        movetoCartBtn.setAttributedTitle("app_move_to_cart".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.textBlackColor), for: .normal)
        movetoCartBtn.layer.cornerRadius = 5
        movetoCartBtn.layer.borderWidth = 1
        movetoCartBtn.layer.borderColor = UIColor.black.cgColor
        
        deleteBtn.layer.cornerRadius = 5
        deleteBtn.layer.borderWidth = 1
        deleteBtn.layer.borderColor = UIColor.black.cgColor
        
//        deleteBtn.layer.cornerRadius = 4
//        deleteBtn.layer.masksToBounds = true
//        movetoCartBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
//        movetoCartBtn.layer.masksToBounds = true
        imgContainerView.layer.cornerRadius = 10.0
        imgContainerView.layer.borderWidth = 1
        imgContainerView.clipsToBounds = true
        imgContainerView.layer.borderColor = UIColor.lightGray.withAlphaComponent(0.5).cgColor
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    func setupView(model: CartProductCellVM) {
        cartItemCellVM = model
        self.producImgView.sd_setImage(with: model.productImageUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
        self.productNamelbl.attributedText = model.productName
        self.optionsLbl.attributedText = model.options?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
        self.soldByLbl.attributedText = model.shopName
        
        self.sellproductPriceLbl.attributedText = model.productCombinedPrice
    }
    
    @IBAction func movetoCartBtnPress(_ sender: Any) {
        movetoCart?(cartItemCellVM)
        
    }
    @IBAction func deleteBtnPress(_ sender: Any) {
        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_remove_cart_item_label".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
            self.cancel?(self.cartItemCellVM)
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        Utils.topViewController()?.present(alert, animated: true)
       
    }
}
