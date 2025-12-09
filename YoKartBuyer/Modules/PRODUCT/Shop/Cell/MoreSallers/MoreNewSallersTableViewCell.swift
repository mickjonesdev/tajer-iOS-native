//
//  MoreNewSallersTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 3/20/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class MoreNewSallersTableViewCell: UITableViewCell {

    @IBOutlet weak var viewRating: UIView!
    @IBOutlet weak var layOutHeightRating: NSLayoutConstraint!
    @IBOutlet weak var imgRating: UIImageView!
    @IBOutlet weak var lblNameShop: UILabel!
    @IBOutlet weak var viewBottom: UIView!
    @IBOutlet weak var lblSoldBy: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblReviews: UILabel!
    @IBOutlet weak var lblRatings: UILabel!
    @IBOutlet weak var btnNameShop: UIButton!
    
    var moreSellersData:MoreSellersData?
    var dismissComplition:(()->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        imgRating.image = UIImage(named: "Star_blue")?.withRenderingMode(.alwaysTemplate)
        imgRating.tintColor = .orangeRatingColor
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    func setupCell(moreSellersData:MoreSellersData?,currency:String?){
        btnNameShop.isUserInteractionEnabled = false
        self.selectionStyle = .none
        //btnNameShop.attributedTitle(for: UIControl.State(rawValue: (moreSellersData?.shop_name?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addUnderline(), for: .normal)
        //btnNameShop.attributedTitle(for: moreSellersData?.shop_name.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.buttonbagroundColor), for: .normal)
        self.moreSellersData = moreSellersData
        let soldByKey = "app_sold_by".localized
        self.lblSoldBy?.attributedText = "\(soldByKey) :".toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansLight, size: 14.0)!)
        self.lblNameShop.attributedText = moreSellersData?.shop_name?.localized.htmlStringToAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 14.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline()
       // self.lblNameShop.setAttributedTitle(moreSellersData?.shop_name?.localized.htmlStringToAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 14.0)!).addForgroundColor(.textBlackColor).addUnderline(), for: .normal)
        self.btnNameShop.contentEdgeInsets = UIEdgeInsets(top: 0, left: 0.01, bottom: 0.01, right: 0)
    

        lblPrice.text = "\(currency ?? "$")\(moreSellersData?.theprice ?? "0")"
        lblReviews.attributedText = "\(moreSellersData?.shopTotalReviews ?? "0") Reviews".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        viewRating.isHidden = true
        layOutHeightRating.constant = 0
        if let shoprating =  moreSellersData?.shop_rating?.toInt{
            if shoprating > 0{
                lblRatings.attributedText = moreSellersData?.shop_rating?.localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
                viewRating.isHidden = false
                layOutHeightRating.constant = 20
            }
        }
//        else{
//            //lblRatings.attributedText = "\(moreSellersData?.shop_rating ?? "0").0".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
//        }
        let space = " ".toAttributedString()
        
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: moreSellersData?.theprice ?? "")
        let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black)
        productCombinedPrice.append(space)
        if let discount = moreSellersData?.discount?.emptyIsNIL {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(moreSellersData?.selprod_price ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice.append(discount)
        }
        lblPrice.attributedText = productCombinedPrice
        //self.willSetupViews()
    }
    func willSetupViews(){
        btnNameShop.underline()
        btnNameShop.setTitleColor(.textBlackColor, for: .normal)
        btnNameShop.contentHorizontalAlignment = .left
        btnNameShop.titleLabel?.font = UIFont.appFont(.NunitoSansMedium, size: 14.0)
        
        lblSoldBy.textColor = .textBlackColor
        lblSoldBy.font = UIFont.appFont(.NunitoSansLight, size: 13.0)
    }
    
    @IBAction func actionShopname(_ sender: Any) {
        //self.dismissComplition?()
        //guard let shopId = self.moreSellersData?.shop_id else { return }
    }
}
