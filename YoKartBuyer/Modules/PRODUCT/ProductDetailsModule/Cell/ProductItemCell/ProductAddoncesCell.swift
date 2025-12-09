//
//  ProductAddoncesCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delegate

protocol AddAddonsCellDelegate: AnyObject {
    func seletedAddons(_cell : ProductAddoncesCell, didSelectOptionWithID addonsData : [WishListProductsModel])
}

class ProductAddoncesCell: UITableViewCell {
    @IBOutlet weak var checkboxBtn: UIButton!
    @IBOutlet weak var productImage: UIImageView!
    @IBOutlet weak var categotyLbl: UILabel!
    @IBOutlet weak var productNameLbl: UILabel!
    @IBOutlet weak var sellingPriceLbl: UILabel!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var viewDivider: UIView!
    
    //MARK:- Variables
    var tapIndex = Int()
    weak var addondsDataDelegate : AddAddonsCellDelegate?
    var addonsArrayDataModel : [WishListProductsModel] = []
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        //categotyLbl.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
       // productNameLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        sellingPriceLbl.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
        containerView.backgroundColor = .white
    }
    
    func setupAddonsProductUI(addonListData cellVM : [WishListProductsModel]?, index : Int,currencyType : String) {
        tapIndex = index
        addonsArrayDataModel = cellVM ?? []
        let addondListData = cellVM?[index]
        if let imageUrl = URL(string: addondListData?.product_image_url ?? "") {
            productImage.sd_setImage(with: imageUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        categotyLbl.attributedText = addondListData?.selprod_title?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.blackLight)
        productNameLbl.text = addondListData?.prodcat_name
        
        let space = " ".toAttributedString()
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: addondListData?.theprice ?? "")
        let productCombinedPrice = ( discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice.append(space)
        if let discount = addondListData?.discount?.emptyIsNIL {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(addondListData?.selprod_price ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice.append(discount)
        }
        sellingPriceLbl.attributedText = productCombinedPrice
        
        if addondListData?.isSeletedItem ?? false {
          checkboxBtn.setImage(UIImage(named: "checkbox"), for: .normal)
          checkboxBtn.tintColor = UIColor.radioSelect
        } else {
           checkboxBtn.setImage(UIImage(named: "uncheck_box"), for: .normal)
           checkboxBtn.tintColor = UIColor.radioUnSelect
        }
        
        checkboxBtn.tag = index
        
    }

    @IBAction func checkBoxBtnPress(_ sender: UIButton) {
        let addonData = addonsArrayDataModel[sender.tag]
        addonData.isSeletedItem.toggle()
        addondsDataDelegate?.seletedAddons(_cell: self, didSelectOptionWithID: addonsArrayDataModel)
        
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
