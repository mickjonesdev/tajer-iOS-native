//
//  ProductDetailsCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos
import SDWebImage
extension Double {
    /// Rounds the double to decimal places value
    func rounded(toPlaces places:Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
}
class ProductDetailsCell: UITableViewCell {
    @IBOutlet weak var viewMinOrderQTY: UIView!
    @IBOutlet weak var viewProductStatus: UIView!
    @IBOutlet weak var imgRating: UIImageView!
    @IBOutlet weak var categoryNameLbl: UILabel!
    @IBOutlet weak var productLbl: UILabel!
    @IBOutlet weak var sellingPriceLbl: UILabel!
    @IBOutlet weak var ratingView: CosmosView!
    @IBOutlet weak var inclusiveTxtLbl: UILabel!
    @IBOutlet weak var lblNotAvailableForLocation: UILabel!
    @IBOutlet weak var lblNotAvailableForLocationAnchor : NSLayoutConstraint!
    @IBOutlet weak var lblReviews: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblProdtStatus: UILabel!
    @IBOutlet weak var viewRating: UIView!
    @IBOutlet weak var badgeCollectionView: UICollectionView!
    @IBOutlet weak var lblQtyOrder: UILabel!
    @IBOutlet weak var layoutHeightCollectionBadge: NSLayoutConstraint!
    //MARK:- Variable
    @IBOutlet weak var layoutHeightMinimumOrder: NSLayoutConstraint!
    @IBOutlet weak var layoutHeightInclusivetext: NSLayoutConstraint!
    
    var productCellVm: WishListProductsModel!
    var currencyType = ""
    override func awakeFromNib() {
        super.awakeFromNib()
       // categoryNameLbl.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
       // productLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
       // lblProdtStatus.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        sellingPriceLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        inclusiveTxtLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
        lblNotAvailableForLocation.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
        lblQtyOrder.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
        layoutHeightInclusivetext.constant = 20
        layoutHeightMinimumOrder.constant = 20
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(ratingViewTapped(tapGestureRecognizer:)))
        self.ratingView?.isUserInteractionEnabled = true
        self.ratingView?.addGestureRecognizer(tapGestureRecognizer)
        imgRating.image  = UIImage(named: "Star_blue")?.withRenderingMode(.alwaysTemplate)
        imgRating.tintColor = .orangeRatingColor
        self.registerCell()
    }
    func registerCell(){
        self.badgeCollectionView.register(ProductDetailBadgesCVC.nib, forCellWithReuseIdentifier: ProductDetailBadgesCVC.identifier)
        self.badgeCollectionView.delegate = self
        self.badgeCollectionView.dataSource = self
    }
    @objc func ratingViewTapped(tapGestureRecognizer: UITapGestureRecognizer) {
        Utils.topViewController()?.openRatingReviewPage(productId: productCellVm.selprod_id, model: productCellVm, currency: currencyType)
    }
    @objc func didTapOnBrand(_ sender:UITapGestureRecognizer){
        guard let brandId = productCellVm.brand_id else { return }
        let titleStr = productCellVm.brand_name ?? ""
        Utils.topViewController()?.openAllProductListPage(type: .brandList, id: brandId, title: titleStr,comeTo: "BrandList")
    }
    func setupProductDetailUI(productData cellVM : WishListProductsModel,currenyType : String) {
        
        productCellVm = cellVM
        productLbl.attributedText = cellVM.selprod_title?.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 18.0)!).addForgroundColor(.textBlackColor)
        categoryNameLbl.attributedText = cellVM.brand_name?.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(self.didTapOnBrand(_:)))
        categoryNameLbl.addGestureRecognizer(tapGesture)
        categoryNameLbl.isUserInteractionEnabled = true
        lblProdtStatus.attributedText = "(\(cellVM.selprod_condition_title ?? ""))".toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 13.0)!).addForgroundColor(.textBlackColor)
        ratingView?.rating = Double(cellVM.prod_rating?.toFloat ?? 0.0)
        lblQtyOrder.text = "\("app_min_order_qty".localized) : \(cellVM.selprod_min_order_qty ?? "")"
        if let rating = Double(cellVM.prod_rating ?? ""){
            let newRating = rating.rounded(toPlaces: 1)
            lblRating.attributedText = "\(newRating)".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        }
        
            
        
    
        
        let reviews = "app_review".localized
        lblReviews.attributedText = "\(cellVM.totReviews ?? "") \(reviews)s".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        if cellVM.inclusiveTax == "1" {
            inclusiveTxtLbl.text = "app_inclusive_tax".localized
            layoutHeightInclusivetext.constant = 20
            inclusiveTxtLbl.isHidden = false
        }else{
            layoutHeightInclusivetext.constant = 0
            inclusiveTxtLbl.isHidden = true
        }
        viewRating.isHidden = false
        if (cellVM.prod_rating ?? "0.00") ==  "0.00" || (cellVM.prod_rating ?? "0.0") ==  "0.0" || (cellVM.prod_rating ?? "0") ==  "0"{
            self.viewRating.isHidden = true
        }
        
        let space = " ".toAttributedString()
        
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: cellVM.theprice ?? "")
        let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice.append(space)
        if let discount = cellVM.discount?.emptyIsNIL {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(cellVM.selprod_price ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice.append(discount)
        }
        sellingPriceLbl.attributedText = productCombinedPrice
        lblNotAvailableForLocation.isHidden = true
        lblNotAvailableForLocationAnchor.constant = 0
//        if UserDeafultData.isGeoLocationEnable == "1" {
//            if cellVM.availableInLocation == "0" {
//                lblNotAvailableForLocation.textColor = .redThemeColor
//                lblNotAvailableForLocation.text = "app_not_avaialble".localized
//                lblNotAvailableForLocation.isHidden = false
//
//            } else {
//                lblNotAvailableForLocation.isHidden = true
//                lblNotAvailableForLocationAnchor.constant = 0
//            }
//        } else {
//            lblNotAvailableForLocation.isHidden = true
//            lblNotAvailableForLocationAnchor.constant = 0
//        }
        if self.productCellVm.badges?.count == 0{
            self.badgeCollectionView.isHidden = true
            self.layoutHeightCollectionBadge.constant = 0
        }
        self.badgeCollectionView.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
extension ProductDetailsCell:UICollectionViewDelegate{
    
}
extension ProductDetailsCell:UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        productCellVm.badges?.count ?? 0
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ProductDetailBadgesCVC.identifier, for: indexPath) as!ProductDetailBadgesCVC
        cell.imgView.sd_imageIndicator = SDWebImageActivityIndicator.gray
        if let urlStr = self.productCellVm.badges?[indexPath.item].url{
            if let url = URL(string: urlStr){
                cell.imgView.sd_setImage(with: url, placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
            }
        }
        
        return cell
    }
}
extension ProductDetailsCell:UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 30, height: 30)
    }
}
