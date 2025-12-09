//
//  ProductShipingDetailTableViewCell.swift
//  YoKartBuyer
//
//  Created by iOS on 28/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ProductShipingDetailTableViewCell: UITableViewCell {
    @IBOutlet weak var layoutHeightTextView: NSLayoutConstraint!

    @IBOutlet weak var viewDropDown: UIView!
    @IBOutlet weak var lblMessageDropDown: UILabel!
    @IBOutlet weak var imgDropDown: UIImageView!
    @IBOutlet weak var layoutBottomSuperView: NSLayoutConstraint!
    @IBOutlet weak var viewTextMessage: UIView!
    @IBOutlet weak var txtMessage: UITextView!
    @IBOutlet weak var productImage: MSBImageView!
    @IBOutlet weak var productNamelbl: UILabel!
    @IBOutlet weak var optionsLbl: UILabel!
    @IBOutlet weak var sellProductPriceLbl: UILabel!
    @IBOutlet weak var shopNameLbl: UILabel!
    @IBOutlet weak var layoutLeadingView: NSLayoutConstraint!
    @IBOutlet weak var layoutTrilingView: NSLayoutConstraint!
    @IBOutlet weak var layoutTopView: NSLayoutConstraint!
    @IBOutlet weak var viewDivider: UIView!
    
    //MARK: Variables
    var messagesDataDict : [String:String] = [:]
    var selectedProducts: [String:String] = [:]
    var allProductsSelected: Bool = false
    var products:CartShopProduct?
    var shippingOrderReviewProductCellViewModel:ShippingOrderReviewProductCellViewModel?
    var productsPickup: ProductItemsCellVM?
    var pickupCartOrederProductCellViewModel:PickupCartOrederProductCellViewModel?
    var product : CartItemProductModel?
    var isTypePickup = false
    var productCount:Int?
    var idSelProd:String?
    var expandTextViewHeight:CGFloat = 140
    var normalTextViewHeight:CGFloat = 40
    var isExpended = false
    var updateRowHeight:(()->Void)?
    var isChecked: Bool = false

    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.selectionStyle = .none
        self.contentView.backgroundColor = .clear
        self.contentView.layer.cornerRadius = 0
        self.productImage.layer.cornerRadius = 10
        self.productImage.layer.borderWidth = 1
        self.productImage.layer.borderColor = UIColor.systemGray2.cgColor
        self.layoutLeadingView.constant = 0
        self.layoutTrilingView.constant = 0
        self.layoutTopView.constant = 15
        self.shopNameLbl.isHidden = false
        txtMessage.delegate = self
        txtMessage.text = "app_write_comment".localized
        txtMessage.textColor = .lightGray
        txtMessage.font = UIFont.appFont(.NunitoSansRegular, size: 12)
        self.txtMessage.layer.cornerRadius = 5
        self.txtMessage.layer.borderWidth = 1
        self.txtMessage.layer.borderColor = UIColor.gray.cgColor
        lblMessageDropDown.attributedText = "app_add_message".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12)!)
        //lblMessageDropDown.layer.cornerRadius = 5
        self.viewDropDown.add3dShadow()
        
//        NotificationCenter.default.addObserver(self,
//                                               selector: #selector(self.didReceiveSelectProductStatus),
//                                               name: NSNotification.Name("selectProductStatus"),
//                                               object: nil)
        
      
        
        // Initialization code
        
    }
    @IBAction func actionDropDown(_ sender: Any) {
        if isExpended{
            self.normalView()
        }else{
            self.expendedView()
        }
    }
  
    func expendedView(){
        isExpended = true
        self.layoutHeightTextView.constant = self.expandTextViewHeight
        imgDropDown.transform = imgDropDown.transform.rotated(by: .pi)
        updateRowHeight?()
    }
    func normalView(){
        isExpended = false
        self.layoutHeightTextView.constant = self.normalTextViewHeight
        imgDropDown.transform = imgDropDown.transform.rotated(by: .pi)
        updateRowHeight?()
    }
    func setupData(model: CartShopProduct?,prodoctCount:Int) {
        self.productCount = prodoctCount
        self.products = model
        self.idSelProd = model?.productModel?.selprod_id
//        if productCount ?? 0 >= 2 {
//            checkImgNsLayoutTrealing.constant = 0
//            checkNsLayoutWidth.constant = 0
//            checkBtn.isHidden = true
//            checkImgView.isHidden = true
//
//        } else {
//
//            // Show elements if product count is less than 2 or not set
//            checkImgNsLayoutTrealing.constant = 8
//            checkNsLayoutWidth.constant = 20
//            checkBtn.isHidden = false
//            checkImgView.isHidden = false
//        }
       

        self.idSelProd = model?.productModel?.selprod_id
        self.productImage.sd_setImage(with: model?.productImageURL, placeholderImage: nil, options: [], progress: nil, completed: nil)
        self.productNamelbl.attributedText = model?.productTitle?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!)
        self.optionsLbl.attributedText = model?.options?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        
        
        let quantityKey = "\("app_qty".localized): ".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        let quantityValue = (model?.productModel?.quantity ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        quantityKey.append(quantityValue)
        self.shopNameLbl.attributedText = quantityKey
        
        
        
        let space = " ".toAttributedString()
        
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: model?.productModel?.theprice ?? "")
        let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice.append(space)
        if let discount = model?.productModel?.discount?.emptyIsNIL {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(model?.productModel?.selprod_price ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice.append(discount)
        }
        sellProductPriceLbl.attributedText = productCombinedPrice
        
//        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: model?.productModel?.theprice ?? "")
//                let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.black)
//                productCombinedPrice.append(space)
//                if let discount = model?.productModel?.discount?.emptyIsNIL {
//                    let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(model?.productModel?.selprod_price ?? "")" )
//                    let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
//                    productCombinedPrice.append(originalPrice)
//                    productCombinedPrice.append(space)
//                    let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
//                    productCombinedPrice.append(discount)
//                }
//                sellProductPriceLbl.attributedText = productCombinedPrice
//        self.sellProductPriceLbl.attributedText = model.productCombinedPrice
//        self.shopNameLbl.attributedText = model.shopName

    }
    func setupDataOrderReview(model: ShippingOrderReviewProductCellViewModel?) {
        layoutHeightTextView.constant = 0
        self.viewTextMessage.isHidden = true
        //layoutBottomSuperView.constant = 0
        self.shippingOrderReviewProductCellViewModel = model
        self.productImage.sd_setImage(with: model?.productImage, placeholderImage: nil, options: [], progress: nil, completed: nil)
        self.productNamelbl.attributedText = model?.title?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!)
        self.optionsLbl.attributedText = model?.options?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        
        let quantityKey = "\("app_qty".localized): ".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        let quantityValue = (model?.qty ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        quantityKey.append(quantityValue)
        self.shopNameLbl.attributedText = quantityKey
        
//        self.sellProductPriceLbl.attributedText = (model?.price ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        
        let space = " ".toAttributedString()
        
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: model?.price ?? "")
        let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.black)
        productCombinedPrice.append(space)
        if let discount = model?.discount?.emptyIsNIL {
            let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(model?.sellProductPrice ?? "")" )
            let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice.append(discount)
        }
        sellProductPriceLbl.attributedText = productCombinedPrice
//        self.shopNameLbl.attributedText = model.shopName

    }
    func setupDataPickup(model: ProductItemsCellVM?) {
        if let idSelProd = model?.productVM?.selprod_id {
            self.idSelProd = idSelProd
            if let value = self.messagesDataDict["op_comments[\(idSelProd)]"]{
                if value.trimmingCharacters(in: .whitespacesAndNewlines) != ""{
                    self.txtMessage.text = value
                    self.txtMessage.textColor = .black
                }
            }
        }
        self.productsPickup = model
        self.productImage.sd_setImage(with: model?.productImageUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
        self.productNamelbl.attributedText = model?.selproductTitle?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!)
        self.optionsLbl.attributedText = model?.options?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        
        let quantityKey = "\("app_qty".localized): ".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        let quantityValue = (model?.productVM?.quantity ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        quantityKey.append(quantityValue)
        self.shopNameLbl.attributedText = quantityKey
        
        let space = " ".toAttributedString()
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: model?.productVM?.theprice ?? "")
                let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.black)
                productCombinedPrice.append(space)
        if let discount = model?.productVM?.discount?.emptyIsNIL {
                    let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(model?.productVM?.selprod_price ?? "")" )
                    let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
                    productCombinedPrice.append(originalPrice)
                    productCombinedPrice.append(space)
                    let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
                    productCombinedPrice.append(discount)
                }
                sellProductPriceLbl.attributedText = productCombinedPrice
        //self.sellProductPriceLbl.attributedText = (model?.price ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
//        self.shopNameLbl.attributedText = model.shopName

    }
    func setupDataPickupCartOreder(model: PickupCartOrederProductCellViewModel?) {
        layoutHeightTextView.constant = 0
        self.viewTextMessage.isHidden = true
        self.pickupCartOrederProductCellViewModel = model
        self.productImage.sd_setImage(with: model?.productImage, placeholderImage: nil, options: [], progress: nil, completed: nil)
        self.productNamelbl.attributedText = model?.title?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!)
        self.optionsLbl.attributedText = model?.options?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        self.sellProductPriceLbl.attributedText = (model?.sellProductPrice ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        let quantityKey = "\("app_qty".localized): ".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        let quantityValue = (model?.productVM?.quantity ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        quantityKey.append(quantityValue)
        self.shopNameLbl.attributedText = quantityKey
        DispatchQueue.main.async {
            self.layoutLeadingView.constant = 15
            self.layoutTrilingView.constant = 15
            self.layoutTopView.constant = 15
        }
        let space = " ".toAttributedString()
        let discountPrice = Utils.topViewController()?.getFormattedPrice(cost: model?.productVM?.theprice ?? "")
                let productCombinedPrice = (discountPrice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.black)
                productCombinedPrice.append(space)
        if let discount = model?.productVM?.discount?.emptyIsNIL {
                    let finalPrice = Utils.topViewController()?.getFormattedPrice(cost: "\(model?.productVM?.selprod_price ?? "")" )
                    let originalPrice  = (finalPrice ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
                    productCombinedPrice.append(originalPrice)
                    productCombinedPrice.append(space)
                    let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
                    productCombinedPrice.append(discount)
                }
                sellProductPriceLbl.attributedText = productCombinedPrice
//        self.shopNameLbl.attributedText = model.shopName

    }
    func setupDataPickupCartOrederComplete(model: OrderProductListingCellViewModel?) {
//           self.contentView.backgroundColor = .white
//           self.contentView.layer.cornerRadius = 10
            if let url = URL(string: model?.productImage ?? ""){
                self.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
            self.productNamelbl.attributedText = model?.productTitle?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!)
            self.optionsLbl.attributedText = model?.options?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
        
//        let quantityKey = "\("app_qty".localized): ".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
//        let quantityValue = (model?.productVM?.quantity ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
//        quantityKey.append(quantityValue)
//        self.shopNameLbl.attributedText = quantityKey
        self.shopNameLbl.isHidden = true
        
        if let priceDetail = model?.productVm?.priceDetail{
                if priceDetail.count>0{
                    let amountArr = priceDetail.filter {$0.key == "Amount" }
                    if amountArr.count>0{
                        self.sellProductPriceLbl.attributedText = (amountArr[0].value ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
                    }
                }
            }
        DispatchQueue.main.async {
            self.layoutLeadingView.constant = 20
            self.layoutTrilingView.constant = 20
            self.layoutTopView.constant = 20
        }

        }
}
extension ProductShipingDetailTableViewCell:UITextViewDelegate{
    func textViewShouldBeginEditing(_ textView: UITextView) -> Bool {
        if textView.textColor == .lightGray{
            textView.text = ""
            textView.textColor = .black
        }
        return true
    }
    
    func textViewShouldEndEditing(_ textView: UITextView) -> Bool {
        if textView.text == ""{
            textView.text = "app_write_comment".localized
            textView.textColor = .lightGray
        }
        return true
    }
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let currentText = textView.text ?? ""
        // attempt to read the range they are trying to change, or exit if we can't
        guard let stringRange = Range(range, in: currentText) else { return false }
        // add their new text to the existing text
        let updatedText = currentText.replacingCharacters(in: stringRange, with: text)
        // make sure the result is under 16 characters
        if  updatedText.count > 250 {
            let remaningCount =  updatedText.count - 250
            Utils.topViewController()?.showAlertMessage(title: "Your message is too long", message: "Please edit it down to \(remaningCount) characters")
        }
        return updatedText.count <= 250
    }
    
    func textViewDidChange(_ textView: UITextView) {
        if let message = textView.text{
            NotificationCenter.default.post(name: NSNotification.Name("updateMessage"), object: nil,userInfo: ["data":["message":message,"id":self.idSelProd ?? ""]])
        }
    }
}
