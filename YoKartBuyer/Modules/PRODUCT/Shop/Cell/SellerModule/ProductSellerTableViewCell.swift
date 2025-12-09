//
//  ProductSellerTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 12/23/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductSellerTableViewCell: UITableViewCell {
    
    @IBOutlet weak var lblDivider: UILabel!
    @IBOutlet weak var viewRating: UIView!
    @IBOutlet weak var lblTotalShopReviews: UILabel!
    @IBOutlet weak var lblShopRating: UILabel!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var soldByLbl: UILabel!
    @IBOutlet weak var shopNameBtn: UIButton!
    @IBOutlet weak var askQuestionBtn: MSBButton!
    @IBOutlet weak var viewMoreSellerLbl: UILabel!
    @IBOutlet weak var viewMoreSellerviewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var viewMoreSellerView: UIView!
    @IBOutlet weak var imgRating: UIImageView!
    var cellVm: ShopData?
    var ProductData : WishListProductsModel?
    var currency:String?
    var disSelectShopComplition:((_ productID:String?)->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        _setupView()
    }
    
    
    func setupCellUI(shopData cellVM : ShopData?,productDetail:WishListProductsModel?,currency:String?) {
        self.cellVm = cellVM
        self.ProductData = productDetail
        self.currency = currency
        //shopNameBtn.setTitle("", for: .normal)
        shopNameBtn.setAttributedTitle((cellVM?.shop_name ?? "").localized.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 14.0)!).addForgroundColor(.textBlackColor).addUnderline(), for: .normal)
        //shopNameBtn.underline()
        //shopNameBtn.setTitleColor(.textBlackColor, for: .normal)
       // shopNameBtn.titleLabel?.font = UIFont.appFont(.NunitoSansMedium, size: 14.0)
        if let rating = Double(cellVM?.shop_rating ?? ""){
            let newRating = rating.rounded(toPlaces: 1)
            lblShopRating.attributedText = "\(newRating)".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        }
       
            
        lblTotalShopReviews.attributedText =  ("\(cellVM?.shopTotalReviews ?? "") Reviews").localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        if (cellVM?.moreSellersArr?.count ?? 0) > 1 {
            viewMoreSellerviewHeightAnchor.constant = 45
            viewMoreSellerView.isHidden = false
            let sellerCounts = cellVM?.moreSellersArr?.count ?? 0
           // viewMoreSellerLbl.underLine()
            viewMoreSellerLbl.attributedText = "\("APP_OTHER_SELLERS".localized) (\(sellerCounts))".toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 14.0)!).addForgroundColor(.appThemeNavigationColor)
         //   viewMoreSellerLbl.underLine()
        } else {
            viewMoreSellerviewHeightAnchor.constant = 0
            viewMoreSellerView.isHidden = true
        }
        self.viewRating.isHidden = false
        if (cellVM?.shop_rating ?? "0.00") ==  "0.00" || (cellVM?.shop_rating ?? "0.0") ==  "0.0" || (cellVM?.shop_rating ?? "0") ==  "0"{
            self.viewRating.isHidden = true
        }
    }
    
    
    
    
    private func _setupView() {
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.containerView.roundCorners(corners: [.bottomLeft,.bottomRight], radius: 8)
        }
      //  soldByLbl.text = "app_sold_by".localized
    
        soldByLbl.attributedText = "app_sold_by".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        imgRating.image = UIImage(named: "Star_blue")?.withRenderingMode(.alwaysTemplate)
        imgRating.tintColor = .orangeRatingColor
        askQuestionBtn.setTitle("app_ask_a_questions".localized, for: .normal)
        askQuestionBtn.backgroundColor = .clear
        askQuestionBtn.setTitleColor(.textBlackColor, for: .normal)
        askQuestionBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        lblDivider.backgroundColor = .appThemeNavigationColor
        
     }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func viewMoreSellerBtnPress(_ sender: Any) {
//        Utils.topViewController()?.viewMoreNewSeller(productTitle: self.ProductData?.selprod_title ?? "", currency: self.currency ?? "", moreSellerList:  cellVm?.moreSellersArr ?? [])
        let storyboard = AppStoryboard.OldProductDetailPage.instance
        let moreSellerVC = storyboard.instantiateViewController(withIdentifier: "MoreNewSellerViewController") as! MoreNewSellerViewController
        moreSellerVC.hidesBottomBarWhenPushed = true
        moreSellerVC.currency = self.currency
        moreSellerVC.moreSellerList = cellVm?.moreSellersArr ?? []
        moreSellerVC.disSelectShopComplition = { [unowned self] productID in
            Utils.topViewController()?.dismiss(animated: true){
                self.disSelectShopComplition?(productID)
            }
        }
        Utils.topViewController()?.navigationController?.present(moreSellerVC, animated: true)
    }
    
    @IBAction func askQuestionBtnPress(_ sender: Any) {
        guard let shopId = ProductData?.shop_id?.toInt else { return }
        Utils.topViewController()?.askQuestionPage(shopId: shopId, shopName: ProductData?.shop_name ?? "")
    }
   
    @IBAction func shopNameBtnPress(_ sender: Any) {
        guard let shopId = ProductData?.shop_id else { return }
        Utils.topViewController()?.handleShopDetailsPage(shopId: shopId, shopName: ProductData?.shop_name ?? "")
    }
}
