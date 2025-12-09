//
//  PartyDressCVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 06/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PartyDressCVC: UICollectionViewCell {
    
    @IBOutlet weak var layoutTrealingCell: NSLayoutConstraint!
    @IBOutlet weak var layoutLeadingCell: NSLayoutConstraint!
    @IBOutlet weak var containerView: UIView!
    //@IBOutlet private weak var containerView: MSBView!
    @IBOutlet weak var imgVwProduct: MSBImageView!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var notAvliableView: UIView!
    @IBOutlet weak var notAvliablelbl: UILabel!
    @IBOutlet  weak var soldOutContainerView: UIView!
    @IBOutlet weak var btnSoldOut: MSBButton!
    @IBOutlet private weak var ribbonContainerView: RibbonsContainerView!
    var productCellVm: HomeProductCellViewModel?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.containerView.layoutIfNeeded() // Ensure proper layout before setting shadow
            self.setupShadow()
        }
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.contentView.layoutIfNeeded() // Ensure proper layout before setting shadow
            self.setupShadow()
        }
    }

    private func setupShadow() {
        containerView.clipsToBounds = false
        containerView.layer.borderColor = UIColor.borderColorGray.cgColor
        containerView.layer.borderWidth = 1
        containerView.layer.cornerRadius = 8
        containerView.layer.shadowColor = UIColor.gray.cgColor
        containerView.layer.shadowOpacity = 0.3
        containerView.layer.shadowOffset = CGSize(width: 0, height: 1)
        containerView.layer.shadowRadius = 1
        
    
        containerView.layer.masksToBounds = false
//
//        Vw.layer.shadowOffset = CGSize(width: 0, height: 0.6)
//        Vw.layer.shadowRadius = 6.0
//        Vw.layer.shadowOpacity =  0.4
        let width = containerView.bounds.width
        let height = containerView.bounds.height
        let cornerRadius: CGFloat = contentView.layer.cornerRadius

        // ✅ Shadow Path for Only Left, Right & Bottom
        let shadowPath = UIBezierPath()
        shadowPath.move(to: CGPoint(x: 0, y: cornerRadius)) // Start from top-left rounded corner
        shadowPath.addLine(to: CGPoint(x: width, y: cornerRadius)) // Top-right rounded corner
        shadowPath.addLine(to: CGPoint(x: width, y: height)) // Bottom-right
        shadowPath.addLine(to: CGPoint(x: 0, y: height)) // Bottom-left
        shadowPath.close()

        contentView.layer.shadowPath = shadowPath.cgPath
    }

    func setupView(model: HomeProductCellViewModel?) {
        productCellVm = model
        //contentView.layer.cornerRadius = 8
        if model?.isRibbonsAvailable == true, let ribbonsData = model?.ribbons {
            ribbonsData.forEach({
                if let selectedShape = RibbonShapeType(rawValue: $0.badge_shape_type ?? ""), let position = Position(rawValue: $0.blinkcond_position ?? ""), let ribbonTitle = $0.badge_name, let bgColor = $0.badge_color {
                    ribbonContainerView.addRibbon(type: selectedShape, position: position, bgColor: hexStringToUIColor(hex: bgColor), textColor: .white, titleText: ribbonTitle)
                }
            })
        }
        if let url = URL(string: model?.productImage ?? "") {
            imgVwProduct.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        lblPrice.attributedText = model?.productCombinedPrice
        
        btnSoldOut.isUserInteractionEnabled = false
        btnSoldOut.setTitle("app_sold_out".localized, for: .normal)
        btnSoldOut.backgroundColor = .redThemeColor
        btnSoldOut.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        if UserDeafultData.isGeoLocationEnable == "1" {
            if model?.isProductAvliable ?? true {
                notAvliableView.isHidden = true
                soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? false : true
            } else {
                notAvliableView.isHidden = false
                notAvliableView.backgroundColor = UIColor.black
                notAvliablelbl.textColor = .white
                soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? true : true
            }
        } else {
            notAvliableView.isHidden = true
            soldOutContainerView.isHidden = (model?.isSoldOut ?? false) ? false : true
        }
        btnSoldOut.isHidden = soldOutContainerView.isHidden
        
    }
    
}
