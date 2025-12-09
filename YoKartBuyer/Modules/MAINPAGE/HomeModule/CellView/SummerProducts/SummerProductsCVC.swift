//
//  SummerProductsCVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 19/01/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class SummerProductsCVC: UICollectionViewCell {
    
    
    @IBOutlet private weak var containerView: UIView!
    @IBOutlet private weak var productImge: UIImageView!
    @IBOutlet private weak var productNameLbl: UILabel!
    @IBOutlet private weak var sellproductPriceLbl: UILabel!
    @IBOutlet weak var notAvliableView: UIView!
    @IBOutlet weak var notAvliablelbl: UILabel!
    @IBOutlet weak var lblProductCategoryName: UILabel!
    @IBOutlet  weak var soldOutContainerView: UIView!
    @IBOutlet  weak var btnSoldOut: MSBButton!
    @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!
    
    var productCellVm: HomeProductCellViewModel?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        notAvliablelbl.attributedText =  "app_not_avaialble".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 11.0)!)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.containerView.layoutIfNeeded() // Ensure proper layout before setting shadow
            self.setupShadow()
        }
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.containerView.layoutIfNeeded()
            self.setupShadow()
        }
    }

    private func setupShadow() {
        containerView.layer.borderColor = UIColor.borderColorGray.cgColor
        containerView.layer.borderWidth = 1
        containerView.layer.cornerRadius = 8
        containerView.layer.shadowColor = UIColor.gray.cgColor
        containerView.layer.shadowOpacity = 0.4
        containerView.layer.shadowOffset = CGSize(width: 0, height: 1)
        containerView.layer.shadowRadius = 2
        containerView.layer.masksToBounds = false
//
//        Vw.layer.shadowOffset = CGSize(width: 0, height: 0.6)
//        Vw.layer.shadowRadius = 6.0
//        Vw.layer.shadowOpacity =  0.4
          let cornerRadius: CGFloat = containerView.layer.cornerRadius
          let shadowPath = UIBezierPath(roundedRect: containerView.bounds, cornerRadius: cornerRadius)
          containerView.layer.shadowPath = shadowPath.cgPath
      
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        ribbonContainerView.setupView()
    }
    
    func setupView(model: HomeProductCellViewModel?) {
        if model?.isRibbonsAvailable == true, let ribbonsData = model?.ribbons {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
        lblProductCategoryName.attributedText = model?.categoryName
        contentView.layer.cornerRadius = 8
        if let url = URL(string: model?.productImage ?? "") {
            productImge.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        btnSoldOut.isUserInteractionEnabled = false
        productNameLbl.attributedText = model?.sellproductTitle
        sellproductPriceLbl.attributedText = model?.productCombinedPrice
        btnSoldOut.backgroundColor = .redThemeColor
        btnSoldOut.setTitle("app_sold_out".localized, for: .normal)
        btnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        if UserDeafultData.isGeoLocationEnable == "1" {
            if model?.isProductAvliable ?? true {
                notAvliableView.isHidden = true
                soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? false : true
            } else {
                notAvliableView.isHidden = false
                notAvliableView.backgroundColor = UIColor.black.withAlphaComponent(0.8)
                notAvliablelbl.textColor = .white
                soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? true : true
            }
        }else {
            notAvliableView.isHidden = true
            soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? false : true
        }
        btnSoldOut.isHidden = soldOutContainerView.isHidden
    }
    
}
