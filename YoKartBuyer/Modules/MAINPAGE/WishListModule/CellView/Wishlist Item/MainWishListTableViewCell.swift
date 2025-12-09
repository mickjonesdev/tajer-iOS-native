//
//  MainWishListTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class MainWishListTableViewCell: UITableViewCell {
    
    @IBOutlet weak var layoutBottomView: NSLayoutConstraint!
    @IBOutlet weak var wishListNameLbl: UILabel!
    @IBOutlet weak var deleteBtn: UIButton!
    @IBOutlet weak var wishListProductCountLbl: UILabel!
    @IBOutlet weak var radioBtnPress: UIButton!
    
    //MARK:- Variabels
    
    var deleteWishList: ((Int) -> ())? = nil
    var addItemtoWishList: ((Int) -> ())? = nil
    
   
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setupView(cellVm: MainWishListCellViewModel?, isAddItemtoWishList: Bool) {
        if isAddItemtoWishList {
            contentView.backgroundColor = UIColor.offerCoponsBaggroundColor
            radioBtnPress.isHidden = false
            deleteBtn.isHidden = true
        } else {
            deleteBtn.isHidden = false
            radioBtnPress.isHidden = true
            contentView.backgroundColor = UIColor.appBaggroundColor
            if cellVm?.wishListType == "3" {
                deleteBtn.isHidden = true
            } else {
                deleteBtn.isHidden = false
            }
           
        }

        radioBtnPress.tintColor = .greemTranstationColor
        wishListNameLbl.attributedText = cellVm?.wishListTitle?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!)
        if cellVm?.addedProductCount == "" {
            wishListProductCountLbl.attributedText = "(0)".toAttributedString().addForgroundColor(.lightGray)
        } else {
            wishListProductCountLbl.attributedText = "(\(cellVm?.addedProductCount ?? "0"))".toAttributedString().addForgroundColor(.lightGray)
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func radioBtnPress(_ sender: UIButton) {
        radioBtnPress.setImage(UIImage(named: "radio_click"), for: .normal)
        addItemtoWishList?(sender.tag)
    }
   
    @IBAction func deleteBtnPress(_ sender: UIButton) {
        deleteWishList?(sender.tag)
    }
}
