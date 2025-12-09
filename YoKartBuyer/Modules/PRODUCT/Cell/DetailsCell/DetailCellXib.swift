//
//  DetailCellXib.swift
//  YoKartBuyer
//
//  Created by Mac on 8/8/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import FloatRatingView



//MARK:- Protocol Delgate
protocol ShareProductLinkDelegate: AnyObject {
    func productLink(_ cell: DetailCellXib, productLink : String)
}

protocol reviewPageDelegate: AnyObject {
    func productReview(_ cell: DetailCellXib)
}

protocol reloadTableViewDelegate : AnyObject {
    func reloadProductDetailTableview(_ cell: DetailCellXib,isDescrExpand : Bool)
}

class DetailCellXib: UITableViewCell {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    
    @IBOutlet weak var stockLabel: UILabel!
//    @IBOutlet weak var readMoreText: ReadMoreTextView!
    @IBOutlet weak var headerTitleTxt: UILabel?
    @IBOutlet weak var productNameTxt: UILabel?
    @IBOutlet weak var categoryTxt: UILabel?
    @IBOutlet weak var currentPriceTxt: UILabel?
    @IBOutlet weak var orginalPriceTxt: UILabel?
    @IBOutlet weak var discountTxt: UILabel?
    @IBOutlet weak var descrptionTxt: UILabel?
    @IBOutlet weak var ratingView: FloatRatingView?
    @IBOutlet weak var ratingCountTxt: UILabel?
    @IBOutlet weak var favBtn: UIButton?
    @IBOutlet weak var shareBtn: UIButton?
    @IBOutlet weak var deescrptionTxtView: GrowingTextView!
    @IBOutlet weak var readMoreBtn: UIButton!
    @IBOutlet weak var readmoreHeight: NSLayoutConstraint!
    
    var delegate : ShareProductLinkDelegate?
    var link = ""
    var productReviewDelegate : reviewPageDelegate?
    var productDetailsData : WishListProductsModel?
    var reloadDelegate : reloadTableViewDelegate?
    var isExpandDescription = false
   
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(ratingViewTapped(tapGestureRecognizer:)))
        self.ratingView?.isUserInteractionEnabled = true
        self.ratingView?.addGestureRecognizer(tapGestureRecognizer)
        // Initialization code
    }
    
    
    @objc func ratingViewTapped(tapGestureRecognizer: UITapGestureRecognizer) {
        productReviewDelegate?.productReview(self)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
    }
   
    
    //MARK:- setUp Cell Data
    func productDetails(productDetails : SingleproductDetails?,currencSymbol : String,isDescExpand : Bool){
        if productDetails != nil {
            let productInfo =  productDetails?.data
            productDetailsData = productInfo
            
            readMoreBtn.setTitle("app_show_more".localized, for: .normal)
            readMoreBtn.setTitleColor(UIColor.appThemeNavigationColor, for: .normal)
            productNameTxt?.text = productInfo?.selprod_title ?? ""
            headerTitleTxt?.text = productInfo?.prodcat_name ?? ""
           // descrptionTxt?.text = productInfo?.product_description
            descrptionTxt?.attributedText = productInfo?.product_description?.trim.htmlStringToAttributedString().setFont(font: .systemFont(ofSize: 14.0))
            ratingView?.rating = Double(productInfo?.prod_rating?.toFloat ?? 0.0)
            ratingView?.editable = false
            if UserDeafultData.isSeeAddReview == "0" {
                ratingView?.isHidden = true
            }
            ratingCountTxt?.text = productInfo?.prod_rating
            orginalPriceTxt?.text = productInfo?.theprice ?? ""
            currentPriceTxt?.text = productInfo?.selprod_price ?? ""
            print(descrptionTxt?.calculateMaxLines() ?? 0)
//            if productInfo?.product_description?.trim == "" {
//                readMoreBtn.isHidden = true
//                readmoreHeight.constant = 0
//            }
            if (descrptionTxt?.calculateMaxLines() ?? 0) <= 2 {
                productInfo?.isDescCollapsed = true
            }
            if productInfo?.isDescCollapsed == true {
                readMoreBtn.isHidden = true
                readmoreHeight.constant = 0
                descrptionTxt?.numberOfLines = 0
            } else {
                readMoreBtn.isHidden = false
                readmoreHeight.constant = 20
                descrptionTxt?.numberOfLines = 2
            }
            if UserDeafultData.isWishlistEnable == "1" {
                if productInfo?.is_in_any_wishlist == "0" || productInfo?.is_in_any_wishlist == nil {
                    self.favBtn?.setImage(UIImage(named: "remove_fav"), for: .normal)
                }
                else{
                    self.favBtn?.setImage(UIImage(named: "add_fav"), for: .normal)
                }
            } else {
                if productInfo?.ufp_id == "0" || productInfo?.ufp_id == nil     {
                    favBtn?.setImage(UIImage(named: "remove_fav"), for: .normal)
                }
                else{
                    favBtn?.setImage(UIImage(named: "add_fav"), for: .normal)
                }
            }
            
            
            
            if productInfo?.selprod_stock == "0" {
                stockLabel.text = "app_sold_out".localized
                stockLabel.textColor = UIColor.redThemeColor
            }
            
            //Calculate Discount
            if productInfo?.theprice != "" {
                if let discount = productInfo?.discount?.emptyIsNIL {
                    orginalPriceTxt?.isHidden = false
                    discountTxt?.isHidden = false
                    currentPriceTxt?.text = currencSymbol + "\(productInfo?.theprice ?? "")"
                    orginalPriceTxt?.attributedText = "\(currencSymbol)\(productInfo?.selprod_price ?? "")".toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
                    discountTxt?.text =   discount
                } else {
                    currentPriceTxt?.text = currencSymbol + "\(productInfo?.theprice ?? "")"
                    orginalPriceTxt?.isHidden = true
                    discountTxt?.isHidden = true
                }
            }
        }
            
    }
    
    @IBAction func readMoreBtn(_ sender: Any) {
        
        readMoreBtn.isHidden = true
        productDetailsData?.isDescCollapsed.toggle()
        reloadDelegate?.reloadProductDetailTableview(self, isDescrExpand: true)
    }
    
      
    @IBAction func favBtnActn(_ sender: Any) {
        if UserDeafultData.loginToken == nil {
            Utils.topViewController()?.presentLoginPage()
           // currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        let productID = productDetailsData?.selprod_id
        if favBtn?.currentImage == UIImage(named: "remove_fav") {
            favBtn?.setImage(UIImage(named: "add_fav"), for: .normal)
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : productID!, action: "1")
            } else {
                addRemoveFavouriteApi(productID: productID!, action: "1")
            }
        }
        else{
            favBtn?.setImage(UIImage(named: "remove_fav"), for: .normal)
            if UserDeafultData.isWishlistEnable == "1" {
               addRemoveWishListApi(productID : productID!, action: "0")
            } else {
                addRemoveFavouriteApi(productID: productID!, action: "0")
            }
        }
      
    }
  
    @IBAction func shareBtnActn(_ sender: Any) {
        delegate?.productLink(self, productLink: "")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
}

extension DetailCellXib {
   
    func addRemoveWishListApi(productID : String,action : String){
        viewModel.addRemoveWishList(productId: productID, rowAction: action){ (success, message, error) in
            if error == nil{
                if success{
                    // self.productsCollectionView.reloadData()
                }else{
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func addRemoveFavouriteApi(productID : String,action : String){
        viewModel.addRemoveFavourite(ProductId: productID, rowAction: action){ (success, message, error) in
            if error == nil{
                if success{
                    // self.productsCollectionView.reloadData()
                }else{
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
}


extension UILabel {
    func calculateMaxLines() -> Int {
        let maxSize = CGSize(width: frame.size.width, height: CGFloat(Float.infinity))
        let charSize = font.lineHeight
        let text = (self.text ?? "") as NSString
        let textSize = text.boundingRect(with: maxSize, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font], context: nil)
        let linesRoundedUp = Int(ceil(textSize.height/charSize))
        return linesRoundedUp
    }
}



//            readMoreText.isEditable = false
//            readMoreText?.attributedText = productInfo?.product_description?.htmlStringToAttributedString().setFont(font: .systemFont(ofSize: 14.0))
//            let readMoreTextAttributes: [NSAttributedString.Key: Any] = [
//                NSAttributedString.Key.foregroundColor: contentView.tintColor,
//                NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14.0)
//            ]
//            readMoreText.maximumNumberOfLines = 3
//            readMoreText.shouldTrim = true
//            readMoreText.attributedReadMoreText = NSAttributedString(string: "... Read more", attributes: readMoreTextAttributes)
//
//            readMoreText.onSizeChange = { _ in
//                print("tap")
//            }
            
