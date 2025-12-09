//
//  CartListTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

enum CartUpdateType {
    case movetoWishList
    case movetoCart
    case delete
    case saveforLater
    case removeItemtoSavefromLater
    case addItemInCartFromSave4Later
    
}

enum ProductDeliveryOption {
    case forPickupOnly
    case shipping
}


protocol AvilableCartItemDelegate: AnyObject {
    func removeCartItemCell<T:UITableViewCell>(_class: T, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType)
    //func removeSaveLaterItemCell(_class: SaveLaterTableViewCell, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType)
}

protocol NotAvliableItemonCartDelegate: AnyObject {
    func refreshview()
    func notAvliableItem(_class: CartListTableViewCell, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType )
}

protocol SaveForLaterItemDelegate: AnyObject {
    func saveforLaterItem(_class: SaveLaterTableViewCell, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType )
}

protocol DeleteProductsCartDelegate: AnyObject {
    func refreshviews()
}




class CartListTableViewCell: UITableViewCell {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    var reloadComplition:(()->Void)?
    
    //MARK:- Variables
    var indexpath = 0
    var cartCellType: CartItemsModel?
    var tableviewCellType: CartListSectionType?
    var cartItemsCellVM: [CartProductCellVM] = []
    var optionsType: ProductDeliveryOption?
    var deliveryOption: DeliveryOptionsType?
    var regulerOptionSelected:Int?
    var isAllDeliveryOptionSelected:Bool = false
    
    var aviuableData: Int = 0
    weak var avliableItemDelegate:AvilableCartItemDelegate?
    weak var notAvliableItemDelegate:NotAvliableItemonCartDelegate?
    weak var saveforLaterItemDelegate:SaveForLaterItemDelegate?
    weak var objTapNavigationViewDelegate:TapNavigationViewDelegate?
    weak var deleteProductsCartDelegate:DeleteProductsCartDelegate?

    var cellRowArr:[IndexPath] = []
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    var addCommentAct: ((String)->())?
    var messagesDataDict : [String:String] = [:]
    var productShipingModelArray: [ProductShipingModel]?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        tableView.reloadData()
        tableView.layer.cornerRadius = 8
        tableView.dataSource = self
        tableView.delegate = self
       _registertableViewCells()
        tableView.isScrollEnabled = false
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0
        }
        tableView.estimatedRowHeight = 100
        tableView.rowHeight = UITableView.automaticDimension
       
        // Initialization code
    }
    
    
    func setupTableviewData(cellType: CartListSectionType,cartItemCellVM: [CartProductCellVM], type: DeliveryOptionsType,product:Int) {
        tableviewCellType = cellType
        deliveryOption = type
        
        if tableviewCellType == CartListSectionType.nonDeliverable {
            tableView.layer.borderWidth = 1
            tableView.layer.borderColor = UIColor.black.cgColor
        } else {
           tableView.layer.borderWidth = 0
            tableView.layer.borderColor = UIColor.white.cgColor
        }
        cartItemsCellVM = cartItemCellVM
//        self.tableViewHeightAnchor?.constant = CGFloat(cartItemsCellVM.count*200)
        self.tableView.layoutIfNeeded()
        self.tableView.layoutSubviews()
        
        var shippingHeight = 0.0
        if regulerOptionSelected == 4 {
            shippingHeight = isAllDeliveryOptionSelected ? 0.0 : CGFloat(self.cartItemsCellVM.count * 40)
        }
        self.tableViewHeightAnchor?.constant = CGFloat(self.cartItemsCellVM.count*235) + shippingHeight
        tableView.reloadData()
        
//        tableView.reloadData{
//            UIView.setAnimationsEnabled(false)
//            self.tableView.beginUpdates()
//            self.tableView.endUpdates()
//            UIView.setAnimationsEnabled(true)
//            self.tableView.layoutSubviews()
//            self.tableView.layoutIfNeeded()
////            self.tableViewHeightAnchor?.constant = self.tableView.contentSize.height
//            self.tableViewHeightAnchor?.constant = CGFloat(self.cartItemsCellVM.count*235)
//            self.updateRowHeight?(CGFloat(self.cartItemsCellVM.count*235))
//        }
        
       //CGFloat(cartItemsCellVM.count*200)

    }
    
    //MARK:- Setup TableView Cell
    func _registertableViewCells() {
        tableView.register(UINib.init(nibName: "CartItemIssueTableViewCell", bundle: nil), forCellReuseIdentifier: "CartItemIssueTableViewCell")
        tableView.register(UINib.init(nibName: "CartItemTableViewCell", bundle: nil), forCellReuseIdentifier: "CartItemTableViewCell")
        tableView.register(UINib.init(nibName: "CartListHeaderView", bundle: nil), forCellReuseIdentifier: "CartListHeaderView")
        tableView.register(UINib.init(nibName: "SaveLaterItemTableViewCell", bundle: nil), forCellReuseIdentifier: "SaveLaterItemTableViewCell")
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @objc func tapLabel(gesture: UITapGestureRecognizer) {
        if gesture.view?.tag == 0{
            NotificationCenter.default.post(name: NSNotification.Name("tap_navigator"), object: nil,userInfo: ["data":DeliveryOptionsType.pickup])
        }else{
            NotificationCenter.default.post(name: NSNotification.Name("tap_navigator"), object: nil,userInfo: ["data":DeliveryOptionsType.shipping])
        }
        //self.notAvliableItemDelegate?.refreshview()
    }
    
    @objc func buttonClicked(sender:UIButton){
        
        self.deleteProductsCartDelegate?.refreshviews()
    }
    
}

//MARK:- TableView Delegate Methods

extension CartListTableViewCell: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        self.tableView.rowHeight = UITableView.automaticDimension
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableviewCellType == .nonDeliverable {
            return 70
        }
        return 0
    }
}

//MARK:- TableView DataSource Method

extension CartListTableViewCell: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cartItemsCellVM.count
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        if tableviewCellType == .nonDeliverable {
            let cell = tableView.dequeueReusableCell(withIdentifier: "CartListHeaderView") as! CartListHeaderView
            cell.storeView.isHidden = true
            cell.storeViewHeightAnchor.constant = 0
            //var gestureLbl = UITapGestureRecognizer()
            if deliveryOption ==  DeliveryOptionsType.shipping {
                
                cell.btnCross.tag = section
                cell.btnCross.addTarget(self,action:#selector(buttonClicked),for:.touchUpInside)
                cell.missingCartView.backgroundColor = .black
                let text = "app_cart_shipping_error_msg".localized
                let text1 = "app_cart_pick_order".localized
                cell.carterrorIssueLbl.attributedText = "\(text)".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.buttonTextColor)
                cell.lblShipAndPickEntireOrder.attributedText = text1.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.link).setAlign(align: .left).addUnderline()
                cell.btnShipPick.setAttributedTitle(text1.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.link).setAlign(align: .left).addUnderline(), for: .normal)
                cell.btnShipPick.tag = 0
                cell.btnShipPick.addTarget(self, action: #selector(self.didTapButton(btn:)), for: .touchUpInside)
            } else {
                cell.btnCross.tag = section
                cell.btnCross.addTarget(self,action:#selector(buttonClicked),for:.touchUpInside)
                cell.missingCartView.backgroundColor = .black
                let text = "app_cart_pickup_error_msg".localized
                let text1 = "app_cart_ship_order".localized
                cell.carterrorIssueLbl.attributedText = "\(text)".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.buttonTextColor)
                cell.btnShipPick.setAttributedTitle(text1.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.link).setAlign(align: .left).addUnderline(), for: .normal)
                cell.btnShipPick.tag = 1
                cell.btnShipPick.addTarget(self, action: #selector(self.didTapButton(btn:)), for: .touchUpInside)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now()) {
                cell.missingCartView.roundCorners(corners: [.topRight,.topLeft], radius: 8)
            }
            return cell.contentView
            
        } else {
            return UITableViewCell()
        }
        
    }
    @objc func didTapButton(btn:UIButton){
        if btn.tag == 0{
            NotificationCenter.default.post(name: NSNotification.Name("tap_navigator"), object: nil,userInfo: ["data":DeliveryOptionsType.pickup])
        }else{
            NotificationCenter.default.post(name: NSNotification.Name("tap_navigator"), object: nil,userInfo: ["data":DeliveryOptionsType.shipping])
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableviewCellType == CartListSectionType.nonDeliverable {
            let errorItemsCell = tableView.dequeueReusableCell(withIdentifier: "CartItemIssueTableViewCell", for: indexPath) as! CartItemIssueTableViewCell
            
            errorItemsCell.cancel = { cartModel in
                  self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: cartModel, type: .delete)
            }
            errorItemsCell.saveForLaterCartItem = { saveforLaterItem in
                self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: saveforLaterItem, type: .saveforLater)
            }
            errorItemsCell.moveCartItemToWishList = { movetoWishListItem in
                self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: movetoWishListItem, type: .movetoWishList)
            }
            errorItemsCell.setupView(model: cartItemsCellVM[indexPath.row])
           
            return errorItemsCell
        
        
        } else if (tableviewCellType == CartListSectionType.avilable) {
            let cartItemCell = tableView.dequeueReusableCell(withIdentifier: "CartItemTableViewCell", for: indexPath) as! CartItemTableViewCell
            cartItemCell.messagesDataDict = messagesDataDict
            cartItemCell.setupView(model: cartItemsCellVM[indexPath.row])
            cartItemCell.aviuableData = aviuableData
            cartItemCell.regulerOptionSelected = regulerOptionSelected
            cartItemCell.isAllProductsChecked = isAllDeliveryOptionSelected
            if ((productShipingModelArray?.count ?? 0) > 0 && isAllDeliveryOptionSelected == false) {
                let cost: String
                if let model = productShipingModelArray, indexPath.row < model.count,
                   let rates = model[indexPath.row].rates?.data, selectedShippingIndex < rates.count {
                    cost = rates[selectedShippingIndex].cost ?? "0"
                } else {
                    cost = "0"
                }
                cartItemCell.shippingPriceLbl.attributedText = ("\("app_shipping_charges".localized) " + cost).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 13)!)
            }
            cartItemCell.cancel = { cartModel in
                  self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: cartModel, type:
                    .delete)
            }
            cartItemCell.saveForLaterCartItem = { saveforLaterItem in
                self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: saveforLaterItem, type: .saveforLater)
            }
            
            cartItemCell.moveCartItemToWishList = { cartItem in
                self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: cartItem, type: .movetoWishList)
            }
            if !self.cellRowArr.contains(indexPath){
                self.cellRowArr.append(indexPath)
            }
            cartItemCell.addCommentAct = { selProID in
                self.addCommentAct?(selProID)
            }
            
//           cartItemCell.blurView.isHidden = indexPath.row == 0 ? false : true
//            if indexPath.row == 1 {
//                if let image = cartItemCell.productImage.image,
//                   let ciImage = CIImage(image: image) {
//
//                    let filter = CIFilter(name: "CIPhotoEffectMono") // Grayscale filter
//                    filter?.setValue(ciImage, forKey: kCIInputImageKey)
//
//                    let context = CIContext()
//                    if let output = filter?.outputImage,
//                       let cgImage = context.createCGImage(output, from: output.extent) {
//                        cartItemCell.productImage.image = UIImage(cgImage: cgImage)
//                    }
//                }
//                cartItemCell.productNamelbl.alpha = 0.6
//                cartItemCell.optionsLbl.alpha = 0.6
//                cartItemCell.shopNameLbl.alpha = 0.6
//                cartItemCell.addCommentBtn.isHidden = true
//                cartItemCell.outOfStockView.isHidden = false
//                cartItemCell.outOfStockView.backgroundColor = .systemGray
//                cartItemCell.outOfStockView.layer.cornerRadius = 5
//                cartItemCell.sellProductPriceLbl.alpha = 0.6
//                cartItemCell.outOfStockLbl.attributedText = "APP_LABEL_OUT_OF_STOCK".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12)!).addForgroundColor(.white)
//                cartItemCell.quantityView.isUserInteractionEnabled = false
//                cartItemCell.quantityView.alpha = 0.6
//            }
            
            
            return cartItemCell
       
        
        } else if (tableviewCellType == CartListSectionType.saveforLater) {
            let saveforLaterItems = tableView.dequeueReusableCell(withIdentifier: "SaveLaterItemTableViewCell", for: indexPath) as! SaveLaterItemTableViewCell
            
            saveforLaterItems.cancel = { cartItemCellVM in
                self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: cartItemCellVM, type: .removeItemtoSavefromLater)
            }
            
            saveforLaterItems.movetoCart = { cartItemsCellVM in
                self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: cartItemsCellVM, type: .movetoCart)
            }
            saveforLaterItems.setupView(model: cartItemsCellVM[indexPath.row])
            return saveforLaterItems
        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let productId = cartItemsCellVM[indexPath.row].sellproductId else { return }
        let productTitle = "\(cartItemsCellVM[indexPath.row].productName ?? "".toAttributedString())"
        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productTitle, delegate: nil, homeProductModel: nil)
    }
}
