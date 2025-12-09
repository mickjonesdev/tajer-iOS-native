//
//  OrderPlacedViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 9/13/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class OrderPlacedViewController: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    //MARK:- Private Outlets
    @IBOutlet fileprivate weak var orderItemsLbl: UILabel!
    @IBOutlet fileprivate weak var orderConfirmTableview: UITableView!
    @IBOutlet fileprivate weak var thankuLblTxt: MSBLabel!
    @IBOutlet fileprivate weak var orderPlaceTxt: UILabel!
    @IBOutlet fileprivate weak var confirmationlblTxt: UILabel!
    @IBOutlet fileprivate weak var expandContinoueImg: UIImageView!
    @IBOutlet fileprivate weak var continueLblTxt: UILabel!
    @IBOutlet fileprivate weak var continoueShoppingView: UIView!
    @IBOutlet fileprivate weak var orLbl: UILabel!
    @IBOutlet fileprivate weak var reviewExplandImg: UIImageView!
    @IBOutlet fileprivate weak var reviewOrderTxt: UILabel!
    @IBOutlet fileprivate weak var reviewOrderView: UIView!
    @IBOutlet fileprivate weak var amountView: UIView!
    @IBOutlet fileprivate weak var amountValueLbl: UILabel!
    @IBOutlet fileprivate weak var amountKeyLbl: UILabel!
    @IBOutlet weak var arrowImage: UIImageView!
    
    var orderId = ""
    var isPaymentFailure = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewOrderItems()
        // Do any additional setup after loading the view.
    }
    @IBAction func reviewOrderBtn(_ sender: Any) {
        if isPaymentFailure == true {
            self.navigationController?.popToRootViewController(animated: true)
        } else {
            removeCartApi()
        }
   }
    
    @IBAction func continoueBtnActn(_ sender: Any) {
        
    }
    private func _setupUI() {
        arrowImage.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
        title = "app_order_confirmation".localized
        navigationItem.hidesBackButton = true
        thankuLblTxt.backgroundColor = UIColor.greemTranstationColor.withAlphaComponent(0.4)
        thankuLblTxt.textColor = UIColor.greemTranstationColor
        thankuLblTxt.text = "app_thank_you".localized
        thankuLblTxt.font = UIFont.appFont(.NunitoSansRegular, size: 16.0)
        orderPlaceTxt.textColor = UIColor.userAunteticationPageColor
        orderPlaceTxt.attributedText = "app_your_order_has_been_placed".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 19.0)!)
        confirmationlblTxt.textColor = UIColor.userAunteticationPageColor
        confirmationlblTxt.attributedText = "app_we_have_sent_you_email_confirmation".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        amountView.backgroundColor = UIColor.greemTranstationColor.withAlphaComponent(0.2)
        amountKeyLbl.textColor = UIColor.greemTranstationColor
        amountKeyLbl.attributedText = "app_total".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!)
        amountValueLbl.textColor = UIColor.greemTranstationColor
        reviewOrderTxt.textColor = UIColor.appThemeNavigationColor
        reviewOrderTxt.attributedText = "app_continue_shopping".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 19.0)!)
        reviewExplandImg.tintColor = UIColor.appThemeNavigationColor
    }
    
    private func _setupCancelOrderUI() {
        title = "app_order_confirmation".localized
        navigationItem.hidesBackButton = true
        thankuLblTxt.backgroundColor = UIColor.redThemeColor.withAlphaComponent(0.4)
        thankuLblTxt.textColor = UIColor.red
        thankuLblTxt.text = "app_sorry".localized + "!"
        orderPlaceTxt.textColor = UIColor.userAunteticationPageColor
        orderPlaceTxt.text = "app_something_went_wrong".localized
        confirmationlblTxt.textColor = UIColor.userAunteticationPageColor
        confirmationlblTxt.text = "app_try_differnt_payment_method".localized
        amountView.backgroundColor = UIColor.redThemeColor.withAlphaComponent(0.2)
        amountKeyLbl.textColor = UIColor.redThemeColor
        amountKeyLbl.text = "app_total".localized
        amountValueLbl.textColor = UIColor.redThemeColor
        reviewOrderTxt.textColor = UIColor.appThemeNavigationColor
        reviewOrderTxt.text = "app_back_to_cart".localized
        reviewExplandImg.tintColor = UIColor.appThemeNavigationColor
        
    }
    
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationItem.hidesBackButton = true
    }
    
    private func _setupCartDataItems() {
        if isPaymentFailure == true {
            _setupCancelOrderUI()
        } else {
            _setupUI()
        }
        let currency = viewModel.orderViewResponse?.currencySymbol ?? ""
        amountValueLbl.text = "\(currency)\(viewModel.orderViewResponse?.orderDetail?.order_net_amount ?? "")"
        let orderCount = (viewModel.orderViewResponse?.childOrderDetail?.count ?? 0).toString
        orderItemsLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        if orderCount == "1" {
            orderItemsLbl.text = "app_order_contains".localized + " " + orderCount  + " " +  "app_item".localized
        } else {
           orderItemsLbl.text = "app_order_contains".localized + " " + orderCount  + " " +  "app_items".localized
        }
        orderConfirmTableview.reloadData()
    }
 }

//MARK:- Tableview Methods

extension OrderPlacedViewController : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.orderViewResponse?.childOrderDetail?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView.register(UINib.init(nibName: "shippingCellXib", bundle: nil), forCellReuseIdentifier: "shippingCellXib")
        let cell = tableView.dequeueReusableCell(withIdentifier: "shippingCellXib") as! shippingCellXib
        let childOrder = viewModel.orderViewResponse?.childOrderDetail?[indexPath.row]
       // let currency = viewModel.orderViewResponse?.currencySymbol ?? ""
        cell.productNameLbl.text = childOrder?.selprod_title
        //cell.priceLbl.text = "\(currency)\(childOrder?.selprod_price ?? "")"
        cell.priceLbl.isHidden = true
        cell.shopNameLbl.text = childOrder?.op_selprod_options
        let quantity = childOrder?.op_qty ?? ""
        cell.quantityLbl.text = "app_quantity".localized + " " + quantity
        //  cell.quantityLbl.text = "Quantity:\(":") \(childOrder?.op_qty ?? "")"
        if let url = URL(string: childOrder?.product_image_url ?? "") {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        cell.shippingFreeLbl.isHidden = true
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
    }
    
}


//Mark:- Api Method

extension OrderPlacedViewController {
    func viewOrderItems(){
        Utils.showLoading(forTargetVC: self)
        viewModel.viewOrder(orderId: orderId, productId: "0"){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self._setupCartDataItems()
                }else{
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func removeCartApi(){
        viewModel.removeCartItem(key: "all") { (success, message, error) in
            if error == nil{
                if success{
                    self.tabBarController?.selectedIndex = 0
                    self.navigationController?.popToRootViewController(animated: true)
                } else {
                }
            } else {
                if error?.code == -1009{
                } }
        }
    }
}


