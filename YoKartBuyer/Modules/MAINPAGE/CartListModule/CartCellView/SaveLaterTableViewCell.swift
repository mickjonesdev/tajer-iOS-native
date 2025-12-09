//
//  SaveLaterTableViewCell.swift
//  YoKartBuyer
//
//  Created by iOS on 27/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//
import UIKit
struct CellHeight{
    var indexPath:IndexPath?
    var height:CGFloat?
}
class SaveLaterTableViewCell: UITableViewCell {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    
    //MARK:- Variables
    var indexpath = 0
    var cartCellType: CartItemsModel?
    var tableviewCellType: CartListSectionType?
    var cartItemsCellVM: [CartProductCellVM] = []
    var optionsType: ProductDeliveryOption?
    var deliveryOption: DeliveryOptionsType?
    
    
    weak var avliableItemDelegate:AvilableCartItemDelegate?
    weak var notAvliableItemDelegate:NotAvliableItemonCartDelegate?
    weak var saveforLaterItemDelegate:SaveForLaterItemDelegate?
    weak var objTapNavigationViewDelegate:TapNavigationViewDelegate?
    weak var deleteProductsCartDelegate:DeleteProductsCartDelegate?
    
    var cellRowArr:[Int] = []
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        tableView.backgroundColor = .clear
        tableView.reloadData()
        tableView.dataSource = self
        tableView.delegate = self
        tableView.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
        tableView.layer.cornerRadius = 10
       _registertableViewCells()
        tableView.isScrollEnabled = false
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0
        }
    
        // Initialization code
    }
    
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
    func findViewController() -> UIViewController? {
        var responder: UIResponder? = self
        while let next = responder?.next {
            responder = next
            if let viewController = responder as? UIViewController {
                return viewController
            }
        }
        return nil
    }
    
    func setupTableviewData(cellType: CartListSectionType,cartItemCellVM: [CartProductCellVM], type: DeliveryOptionsType,prodct:Int) {
        tableviewCellType = cellType
        deliveryOption = type
        
        if tableviewCellType == CartListSectionType.nonDeliverable {
            tableView.layer.borderWidth = 1.5
            tableView.layer.borderColor = UIColor.black.cgColor
        } else {
           tableView.layer.borderWidth = 0
            tableView.layer.borderColor = UIColor.white.cgColor
        }
        cartItemsCellVM = cartItemCellVM
        self.tableViewHeightAnchor?.constant = CGFloat(self.cartItemsCellVM.count*150)
//        self.tableView.layoutIfNeeded()
//        self.tableView.reloadData()
//        tableView.reloadData{
//            UIView.setAnimationsEnabled(false)
//            self.tableView.beginUpdates()
//            self.tableView.endUpdates()
//            UIView.setAnimationsEnabled(true)
//            self.tableView.layoutSubviews()
//            self.tableView.layoutIfNeeded()
////            self.tableViewHeightAnchor?.constant = self.tableView.contentSize.height
////            self.updateRowHeight?(self.tableView.contentSize.height)
//            self.tableViewHeightAnchor?.constant = CGFloat(self.cartItemsCellVM.count*154)
//            self.updateRowHeight?(CGFloat(self.cartItemsCellVM.count*154))
//        }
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
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
}
//MARK:- TableView Delegate Methods

extension SaveLaterTableViewCell: UITableViewDelegate {
    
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

extension SaveLaterTableViewCell: UITableViewDataSource {
    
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
                cell.carterrorIssueLbl.attributedText = "\(text) \(text1)".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.buttonTextColor)
                cell.lblShipAndPickEntireOrder.attributedText = text1.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.buttonbagroundColor).setAlign(align: .left).addUnderline()
                cell.btnShipPick.setAttributedTitle(text1.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.buttonbagroundColor).setAlign(align: .left).addUnderline(), for: .normal)
                cell.btnShipPick.tag = 0
                cell.btnShipPick.addTarget(self, action: #selector(self.didTapButton(btn:)), for: .touchUpInside)
            } else {
                cell.btnCross.tag = section
                cell.btnCross.addTarget(self,action:#selector(buttonClicked),for:.touchUpInside)
                cell.missingCartView.backgroundColor = .black
                let text = "app_cart_pickup_error_msg".localized
                let text1 = "app_cart_ship_order".localized
                cell.carterrorIssueLbl.attributedText = "\(text) \(text1)".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.buttonTextColor)
                cell.btnShipPick.setAttributedTitle(text1.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.buttonbagroundColor).setAlign(align: .left).addUnderline(), for: .normal)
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
                  //self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: cartModel, type: .delete)
            }
            errorItemsCell.saveForLaterCartItem = { saveforLaterItem in
                self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: saveforLaterItem, type: .saveforLater)
                if let navController = Utils.topViewController()?.navigationController {
                       for controller in navController.viewControllers {
                           if let mainCartVC = controller as? MainCartListViewController {
                               navController.popToViewController(mainCartVC, animated: true)
                               break
                           }
                       }
                   }
               }
             errorItemsCell.moveCartItemToWishList = { movetoWishListItem in
                self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: movetoWishListItem, type: .movetoWishList)
            }
            return errorItemsCell
        
        
        } else if (tableviewCellType == CartListSectionType.avilable) {
            let cartItemCell = tableView.dequeueReusableCell(withIdentifier: "CartItemTableViewCell", for: indexPath) as! CartItemTableViewCell
            cartItemCell.setupView(model: cartItemsCellVM[indexPath.row])
            cartItemCell.cancel = { cartModel in
                  self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: cartModel, type:
                    .delete)
            }
            cartItemCell.saveForLaterCartItem = { saveforLaterItem in
                self.avliableItemDelegate?.removeCartItemCell(_class: self, didSelectItemCellVM: saveforLaterItem, type: .saveforLater)
            }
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
            if !self.cellRowArr.contains(indexPath.row){
                self.cellRowArr.append(indexPath.row)
            }
            saveforLaterItems.clipsToBounds = true
            if indexPath.row == 0 && indexPath.row == cartItemsCellVM.count-1{
                saveforLaterItems.layer.cornerRadius = 10
            }
            else if indexPath.row == 0{
                saveforLaterItems.layer.maskedCorners = [.layerMaxXMinYCorner,.layerMinXMinYCorner]
                saveforLaterItems.layer.cornerRadius = 10
            }
            else if indexPath.row == cartItemsCellVM.count-1{
                saveforLaterItems.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
                saveforLaterItems.layer.cornerRadius = 10
            }
            else {
                saveforLaterItems.layer.cornerRadius = 0
            }

            //self.updateheight()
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
