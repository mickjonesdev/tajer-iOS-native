//
//  ProductWishListCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductWishListCollectionViewCell: UICollectionViewCell {
    
    //MARK:- IBOulets
    @IBOutlet private weak var productImage: MSBImageView!
    @IBOutlet private weak var titleLbl: UILabel!
    @IBOutlet private weak var currentPriceLbl: UILabel!
    @IBOutlet weak var addTowishListBtn: UIButton!
    @IBOutlet weak var movetoCartBtn: UIButton!
    @IBOutlet weak var favImage: UIImageView!
    
    @IBOutlet  weak var soldOutContainerView: UIView!
    @IBOutlet  weak var btnSoldOut: MSBButton!
    
    @IBOutlet weak var notAvliableView: UIView!
    @IBOutlet weak var notAvliablelbl: UILabel!
    
    @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!
    
    //MARK:- Variabels
    var itemRemovetoWishList: ((Int) -> ())? = nil
    var movetoCart: ((Int) -> ())? = nil
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        ribbonContainerView.setupView()
    }
    
    func setupView(cellVM: ProductCellViewModel?, currency: String) {
        contentView.layer.cornerRadius = 6
        contentView.layer.masksToBounds = true
        guard let productDataModel = cellVM?.product else { return }
        
        // Set Ribbons
        if cellVM?.isRibbonAvailable == true, let ribbonsData = cellVM?.ribbons {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
        
        if let imageUrl = URL(string: productDataModel.product_image_url ?? "") {
            productImage.sd_setImage(with: imageUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
       titleLbl.attributedText = productDataModel.selprod_title?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 15.0)!)
        currentPriceLbl.attributedText = cellVM?.productCombinedPrice
        
        btnSoldOut.backgroundColor = .redThemeColor
        btnSoldOut.setTitle("app_sold_out".localized, for: .normal)
        btnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)

        if UserDeafultData.isGeoLocationEnable == "1" {
            if cellVM?.availableInLocation == "0" {
                notAvliableView.isHidden = false
                notAvliableView.backgroundColor = UIColor.black.withAlphaComponent(0.8)
                notAvliablelbl.textColor = .white
                notAvliablelbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
                soldOutContainerView.isHidden = false//(cellVM?.isSoldOut ?? false) ? true : true
                btnSoldOut.isHidden = true
            } else {
                soldOutContainerView.isHidden = (cellVM?.isSoldOut ?? false) ? false : true
                notAvliableView.isHidden = true
                btnSoldOut.isHidden = soldOutContainerView.isHidden
                
            }
        } else {
            notAvliableView.isHidden = true
            soldOutContainerView.isHidden = (cellVM?.isSoldOut ?? false) ? false : true
            btnSoldOut.isHidden = soldOutContainerView.isHidden
        }
        
    }
    

    @IBAction func moveToCartBtn(_ sender: UIButton) {
        movetoCart?(sender.tag)
        
    }
    
    @IBAction func addWishListBtnPress(_ sender: UIButton) {
        itemRemovetoWishList?(sender.tag)
        
    }
}
