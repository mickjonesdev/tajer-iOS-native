//
//  ShippingSummeryVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Alamofire

class ShippingSummeryVC: BaseVC {
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    @IBOutlet weak var shippingAdressLblTxt: UILabel!
    @IBOutlet weak var nextBtn: MSBButton!
    @IBOutlet weak var summeryTbView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupMainUI()
        summmeryPageApi()
     }
   
    
    override func viewWillAppear(_ animated: Bool) {
        removeRewardsPoint(odrId: "")
    }
    
    //MARK:- SetUP UI
    
    private func _setupMainUI(){
        nextBtn.backgroundColor = UIColor.buttonbagroundColor
        navigationItem.title = "app_shipping_summery".localized
        nextBtn.setTitle("app_next".localized, for: .normal)
        nextBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        nextBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    @IBAction func nextBtnActn(_ sender: Any) {
        guard let products = viewModel.shippingResopnse?.products else {
            return
        }
        var dict: [String: Any?] = [:]
        products.forEach { (product) in
            let shipingDict = product.shipping_model?.toDict
            dict[product.productKey] = shipingDict
        }
        let postDataDict: [String: String] = ["data": dict.prettyPrintedJSON ?? ""]
        print(postDataDict.prettyPrintedJSON ?? "")
        //saveCarrierData(parameterdata: postDataDict.prettyPrintedJSON ?? "")
        submitCarrierServicesApi(parameterdata : postDataDict)
    }
    
}

//MARK:- Tableview Methods

extension ShippingSummeryVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  viewModel.shippingResopnse?.products?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView.register(UINib.init(nibName: "shippingCellXib", bundle: nil), forCellReuseIdentifier: "shippingCellXib")
        let cell = tableView.dequeueReusableCell(withIdentifier: "shippingCellXib") as! shippingCellXib
        let shippingData = viewModel.shippingResopnse?.products?[indexPath.row]
        cell.shippingFreeLbl.isHidden = false
        if shippingData?.shop_eligible_for_free_shipping?.toInt ?? 0 > 0 {
            cell.shippingFreeLbl.text = "app_free_shipping_available_for_this_shop".localized
            
        } else if (shippingData?.shop_free_ship_upto?.toInt ?? 0 > 0 && shippingData?.shop_free_ship_upto?.toInt ?? 0 > shippingData?.totalPrice?.toInt ?? 0){
            let shippingRate = shippingData?.shop_free_ship_upto ?? ""
            cell.shippingFreeLbl.text = "app_free_shipping_available".localized + " " + shippingRate + " " + "app_from_this_shop".localized
        }
        cell.productNameLbl.text = shippingData?.selprod_title
        if let url = URL(string: shippingData?.product_image_url ?? "") {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        cell.optionLabel.text = shippingData?.optionsTitle
        
        cell.priceLbl.text = shippingData?.netTotal
        let shopStaticText = "app_Shop".localized + ": "
        cell.shopNameLbl.text = "\(shopStaticText)\(shippingData?.shop_name ?? "")"
        let quantityStaticTxt = "app_quantity".localized 
        cell.quantityLbl.text = "\(quantityStaticTxt)\(shippingData?.quantity ?? ""), "
        
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    @available(iOS 11.0, *)
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        
        if self.viewModel.shippingResopnse?.products?[indexPath.row].product_type == "2" {
            let deleteAction = UIContextualAction(style: .destructive, title: "app_delete".localized) { (_, _, _) in
                let key =  self.viewModel.shippingResopnse?.products?[indexPath.row].key
                self.removeCartApi(key: key ?? "", cartIndex: indexPath.row)
            }
            deleteAction.accessibilityFrame = CGRect(x: 100, y: 120, width: 140, height: 90)
            deleteAction.image = UIImage(named: "grey_del")
            if #available(iOS 13.0, *) {
                deleteAction.image?.withTintColor(UIColor.white)
            } else {
                // Fallback on earlier versions
            }
            deleteAction.backgroundColor = UIColor(red: 51.0/255.0, green: 51.0/255.0, blue: 51.0/255.0, alpha: 1)
            return UISwipeActionsConfiguration(actions: [deleteAction])
       
        } else {
            let deleteAction = UIContextualAction(style: .destructive, title: "app_delete".localized) { (_, _, _) in
                let key =  self.viewModel.shippingResopnse?.products?[indexPath.row].key
                self.removeCartApi(key: key ?? "", cartIndex: indexPath.row)

            }
            let shippingAction = UIContextualAction(style: .destructive, title: "app_shipping".localized) { (_, _, _) in
                let storyboard = AppStoryboard.ShippingSummery.instance
                let popVc = storyboard.instantiateViewController(withIdentifier: "ShippingPopUp") as! ShippingPopUp
                popVc.ShippingMethodArr = self.viewModel.shippingResopnse?.products?[indexPath.row].shippingMethods ?? []
                popVc.productKey = self.viewModel.shippingResopnse?.products?[indexPath.row].productKey ?? ""
                popVc.index = indexPath.row
                popVc.shippingDelegate = self
                popVc.modalPresentationStyle = .overCurrentContext
                self.navigationController?.present(popVc, animated: true, completion: nil)
            }
            
            shippingAction.accessibilityFrame = CGRect(x: 100, y: 120, width: 140, height: 90)
            shippingAction.image = UIImage(named: "shipping")
            if #available(iOS 13.0, *) {
                shippingAction.image?.withTintColor(UIColor.white)
            } else {
                // Fallback on earlier versions
            }
            shippingAction.backgroundColor = UIColor(red: 51.0/255.0, green: 51.0/255.0, blue: 51.0/255.0, alpha: 1)
            
            deleteAction.accessibilityFrame = CGRect(x: 100, y: 120, width: 140, height: 90)
            deleteAction.image = UIImage(named: "grey_del")
            if #available(iOS 13.0, *) {
                deleteAction.image?.withTintColor(UIColor.white)
            } else {
                // Fallback on earlier versions
            }
            deleteAction.backgroundColor = UIColor(red: 51.0/255.0, green: 51.0/255.0, blue: 51.0/255.0, alpha: 1)
            
            return UISwipeActionsConfiguration(actions: [deleteAction,shippingAction])
            
        }
    }
    
}

//MARK:- Set Shipping Method

//Using Protocol Delegate Method

extension ShippingSummeryVC : selectShippingTypeDelegate {
    func selectshipping(shipping: ShippingMethodModel, forProductIndex index: Int) {
        summeryTbView.reloadData()
        self.viewModel.shippingResopnse?.products?[index].shipping_model = shipping
        let cell = summeryTbView.cellForRow(at: IndexPath(row: index, section: 0)) as! shippingCellXib
        let shippingType = shipping.shippingType.title
        let sellerrate =  shipping.selectedShippingRate.title ?? ""
        let carrierRate = shipping.selectedcarrier?.title
        if carrierRate != nil {
            cell.shippingLbl.text = shippingType! + "," + sellerrate + ","  + carrierRate!
        }
        else{
            cell.shippingLbl.text = shippingType! + "," + sellerrate
        }
        cell.shippingLbl.backgroundColor = UIColor.appThemeNavigationColor.withAlphaComponent(0.2)
        cell.shippingLbl.textColor = UIColor.appThemeNavigationColor
        
    }
}





//MARK:- API Method

extension ShippingSummeryVC {
    func summmeryPageApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.shippingSummery{ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    if self.viewModel.shippingResopnse?.products?.count == 0 {
                        Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: 0)
                    } else {
                        if UserDeafultData.isSeeShippingOverlayTutorial == false || UserDeafultData.isSeeShippingOverlayTutorial == nil {
                            Utils.addOverLayView(inView: self.view, overlayType: "4")
                        }
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                    self.summeryTbView.reloadData()
                }else{
                    Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: 0)
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    @available(iOS 11.0, *)
    func removeCartApi(key : String,cartIndex : Int){
        viewModel.removeCartItem(key: key) { (success, message, error) in
            if error == nil{
                if success{
                    let myIndexPath = IndexPath(row: cartIndex , section: 0)
                    self.viewModel.shippingResopnse?.products?.remove(at: cartIndex)
                    self.summeryTbView.performBatchUpdates({
                        self.summeryTbView.deleteRows(at: [myIndexPath], with: .none)
                    }, completion: {finished in
                        self.summeryTbView.reloadData()
                    })
                    if self.viewModel.shippingResopnse?.products?.count == 0 {
                        Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: 0)
                    } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                }
            } else {
                if error?.code == -1009{
                }
            }
        }
    }
    
    
    
    func removeRewardsPoint(odrId: String){
        viewModel.removeRewardsPoint(orderId: odrId) { (success, message, error) in
            if error == nil{
                if success{
                    
                } else {
                    //self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            } }
    }
    
    func saveCarrierData(parameterdata : String){
        viewModel.sumbitCarrierdata(data: parameterdata){ (success, message, error) in
            if error == nil{
                if success{
                    let storyboard = AppStoryboard.PaymentDetails.instance
                    let cardListVC = storyboard.instantiateViewController(withIdentifier: "PaymentMethodVC") as!  PaymentMethodVC
                    self.navigationController?.pushViewController(cardListVC, animated: true)
                }else{
                    self.showAlert(message: message)
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    //Save Carrier Service
    func submitCarrierServicesApi(parameterdata : Dictionary<String, Any>){
        Utils.showLoading(forTargetVC: self)
        var headerDict: HTTPHeaders = []
        headerDict =  ["X-USER-TYPE" : "1","X-TOKEN": UserDeafultData.loginToken ?? "","X-LANGUAGE-ID" : UserDeafultData.languageId ?? "","X-CURRENCY-ID" : UserDeafultData.currencyCode ?? "","X-TEMP-USER-ID" : UserDeafultData.tempUserId ?? ""]
        let url = BASE_API_URL.appending("checkout/set-up-shipping-method")
        AF.request(url, method: .post, parameters: parameterdata, encoding: URLEncoding.default, headers : headerDict)
            .responseJSON { response in
                Utils.hideLoading(forTargetVC: self)
                
                switch response.result {
                case .success(let value):
                    if let userData = value as? NSDictionary {
                        if let status = userData["status"] as? String {
                            let message = userData["msg"] as? String
                            if status == "1"{
                                let storyboard = AppStoryboard.PaymentDetails.instance
                                let cardListVC = storyboard.instantiateViewController(withIdentifier: "PaymentMethodVC") as!  PaymentMethodVC
                                self.navigationController?.pushViewController(cardListVC, animated: true)
                            }
                            else{
                                self.showAlert(message: message)
                            }
                        }
                    }
                case .failure(let error):
                    print(error)
                    self.showAlert(message: error.localizedDescription)
                }
            }
    }
}








