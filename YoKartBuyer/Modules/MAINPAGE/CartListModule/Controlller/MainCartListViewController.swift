//
//  MainCartListViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 7/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import CarbonKit

class ViewEmbedder {

class func embed(
    parent:UIViewController,
    container:UIView,
    child:UIViewController,
    previous:UIViewController?){

//    if let previous = previous {
//        removeFromParent(vc: previous)
//    }
    child.willMove(toParent: parent)
    parent.addChild(child)
    container.addSubview(child.view)
    child.didMove(toParent: parent)
    let w = container.frame.size.width;
    let h = container.frame.size.height;
    child.view.frame = CGRect(x: 0, y: 0, width: w, height: h)
}

class func removeFromParent(vc:UIViewController){
    vc.willMove(toParent: nil)
    vc.view.removeFromSuperview()
    vc.removeFromParent()
}

class func embed(withIdentifier id:String, parent:UIViewController, container:UIView, completion:((UIViewController)->Void)? = nil){
    let vc = parent.storyboard!.instantiateViewController(withIdentifier: id)
    embed(
        parent: parent,
        container: container,
        child: vc,
        previous: parent.children.first
    )
    completion?(vc)
}

}
enum CartItemsModel {
    case saveForLaterHeader
    case cartItemsError
    case cartItemsList
    case saveforLaterItems
    case address
}


class MainCartListViewController: UIViewController {
    //MARK:- IBOulets
    @IBOutlet weak var deliveryAllProducrLayoutHeight: NSLayoutConstraint!
    @IBOutlet weak var deliverAllProductView: UIView!
    @IBOutlet weak var checkBtn: UIButton!
    @IBOutlet weak var checkImg: UIImageView!
    @IBOutlet weak var viewCommingSoon: UIView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var viewNavHeader: UIView!
    @IBOutlet weak var tapNavigationView: TapNavigationView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var TapCommingSoonView: TapCommingSoonView!
    @IBOutlet weak var deliverLbl: UILabel!
    @IBOutlet weak var freeDeliveryLbl: UILabel!
    @IBOutlet weak var freeDeliveryImg: UIImageView!
    @IBOutlet weak var deliveryImgHeight: NSLayoutConstraint!
    @IBOutlet weak var deliveryVanImg: UIImageView!
    
    var currentDeliveryType: DeliveryOptionsType = .shipping
    var lastSelectedPreOrderType: SelectOptionsType? = .CommingSoonProduct
    var isAllProductsChecked = false
    var isFirstTime:Bool = true
    var isEmptyIscomming = false
    var isEmptyGeneral = false
    var bottomConstant = 0.0

//    private lazy var viewModel: CartListViewModel = { [unowned self] in
//        return CartListViewModel(withDelegate: self)
//        }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
       // self.viewCommingSoon.isHidden = true
        self.view.backgroundColor = .lightGrayColor
        freeDeliveryImg.isHidden = true
        freeDeliveryLbl.isHidden = true
        deliveryVanImg.isHidden = true
        deliveryImgHeight.constant = 0
//        self.viewNavHeader.view3dEffect()
//        self.viewCommingSoon.view3dEffect()
        //self.deliverAllProductView.view3dEffect()
        self.containerView.backgroundColor = .clear
        //_setupNavigationUI()
        self.setupHeaderView(bagItem: "")
        self.setupTapNavigator()
        self.didAddNotification()
        self.preAddNotification()
        deliverLbl.attributedText = "app_deliver_all_products_together".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14)!)
        self.deliverAllProductView.isHidden = true
        self.deliveryAllProducrLayoutHeight.constant = 0
        //NotificationCenter.default.addObserver(self, selector: #selector(CartCountState), name: Notification.Name("AvailableAndNotAvailableEmpty"), object: nil)
        //NotificationCenter.default.addObserver(self, selector: #selector(refershCartCount), name: Notification.Name("RefershcartCount"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.didChangeCheckUncheckStatus(notification:)), name: NSNotification.Name("allProduct"), object: nil)
        //_setLayoutOfTopSegmentBar()
    }
    
    func CartCountState() {
        if isFirstTime{
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3){
               // self.isFirstTime = false
                self.currentDeliveryType = .shipping
                self.lastSelectedPreOrderType = .GeneralProduct
                self.TapCommingSoonView.setupViewForEnableSecondindex()
                self.TapCommingSoonView.orderType = .General
                self.didTapOnNavigation(orderType: .shipping,isloading: false)
                self.deliverAllProductView.isHidden = true
                self.deliveryAllProducrLayoutHeight.constant = 0
            }
        }
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        isAllProductsChecked = false
        didChengeUIForStatus()
      //  apiCalls()
        
    }
    func apiCalls() {
        
       // viewModel.fetchCartListing(type: 2, product: 4)
      //  viewModel.fetchCartListing(type: 2, product: 5)
        
    }
 
        // You can also check selected items here if needed
       // let selectedItems = mainCartVC.getSelectedCartItems()
      //  print("Selected items count: \(selectedItems.count)")
  
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name("allProduct"), object: nil)
        isAllProductsChecked = false
        didChengeUIForStatus()
    }
    @IBAction func didPressCheckBtn(_ sender: Any) {
        isAllProductsChecked.toggle()
        //isAllProductsChecked = false
        
        self.didChengeUIForStatus()
        
        
        deliverAllProduct()
   
    }
    func didChengeUIForStatus(){
        let imageName = isAllProductsChecked ? "checkbox" : "uncheck_box"
        checkImg.image = UIImage(named: imageName)?.withRenderingMode(.alwaysTemplate)
        checkImg.tintColor = .black
    }
    @objc func didChangeCheckUncheckStatus(notification:Notification){
        if let isSelected = notification.userInfo?["is_selected"] as?Bool{
            isAllProductsChecked = isSelected
            self.didChengeUIForStatus()
        }
    }
    func setupHeaderView(bagItem:String){
        headerView.delegate = self
        headerView.setTitleHeaderWithoutLocalization(title: "app_my_bag".localized)
        if bagItem.trimmingCharacters(in: .whitespacesAndNewlines) != ""{
            let myBagTitle = "app_my_bag".localized
            let combine  = "\(myBagTitle)(\(bagItem))"
            headerView.setTitleHeaderWithoutLocalization(title: combine)
        }
        if let navController = self.navigationController,
           navController.viewControllers.first == self {
            bottomConstant = 80
            headerView.viewBackButton.isHidden = true
        } else {
            bottomConstant = 0
            headerView.viewBackButton.isHidden = false
        }
    }

    
    //MARK:- Add Notification
    private func didAddNotification(){
        NotificationCenter.default.addObserver(self, selector: #selector(self.didObserveTapNavigation(notification:)), name: NSNotification.Name("tap_navigator"), object: nil)
        
    }
    private func preAddNotification(){
        NotificationCenter.default.addObserver(self, selector: #selector(self.didObservePreTapNavigation(notification:)), name: NSNotification.Name("tap_preOrder"), object: nil)
        
    }
    //MARK:- Observe TapNavigation
    @objc func didObserveTapNavigation(notification:Notification){
        if let deliveryOptionsType = notification.userInfo?["data"]as?DeliveryOptionsType{
            self.didTapOnNavigation(orderType: deliveryOptionsType)
            if deliveryOptionsType == .pickup{
                tapNavigationView.setupViewForEnableSecondindex()
                deliverAllProductView.isHidden = true
                deliveryAllProducrLayoutHeight.constant = 0
            }else{
                tapNavigationView.setupViewForEnableFirstindex()
                //deliverAllProductView.isHidden = false
               // deliveryAllProducrLayoutHeight.constant = 40
                
            }
        }
    }
    //MARK:- Observe TapNavigation
    @objc func didObservePreTapNavigation(notification:Notification){
        if let preOptionsType = notification.userInfo?["data"]as?SelectOptionsType{
            TapCommingSoonView.delegate?.didTapOnPreOrder(orderType: preOptionsType)
            if preOptionsType == .CommingSoonProduct{
                TapCommingSoonView.setupViewForEnableSecondindex()
                //deliverAllProductView.isHidden = false
                //deliveryAllProducrLayoutHeight.constant = 40
                
            }else{
                TapCommingSoonView.setupViewForEnableFirstindex()
                deliverAllProductView.isHidden = true
                deliveryAllProducrLayoutHeight.constant = 0
                
            }
        }
    }
    //MARK:- Naviagtion UI
    private func _setupNavigationUI() {
        navigationItem.title = "app_cart".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.navigationController?.navigationBar.setValue(true, forKey: "hidesShadow")
    }
    
    //MARK:- Setup Carbon Kit
    fileprivate func _setLayoutOfTopSegmentBar(){
        let items = ["app_ship_my_order".localized,"app_pickup_my_order".localized]
        let carbonTabSwipeNavigation = CarbonTabSwipeNavigation(items: items, delegate: self)
        carbonTabSwipeNavigation.setCustomSegmentView(items: items, targetView: containerView, rootView: self, delegate: self, txtNormalColor: UIColor.white.withAlphaComponent(0.6),textEmpty: "")
    }
    //MARK:- Setup TapNavigator
    private func setupTapNavigator(){
        tapNavigationView.delegate = self
        TapCommingSoonView.delegate = self
        self.didTapOnNavigation(orderType: .shipping)
        self.TapCommingSoonView.delegate?.didTapOnPreOrder(orderType: .CommingSoonProduct)
        
    }
}
//MARK:- Tap Navigation View Delegate

extension MainCartListViewController:TapNavigationViewDelegate{
    func deliverAllProduct() {
        for item in self.children {
            if let vc = item as? ShippingOrdeCartListVC {
                vc.isSelectAll(isSelected: isAllProductsChecked)
                
            }
        }
    }

    func didTapOnNavigation(orderType: DeliveryOptionsType?,isloading:Bool = true) {
        guard let orderType = orderType else { return }
           self.currentDeliveryType = orderType
        let storyboard = UIStoryboard(name: "Cart", bundle: nil)
       
        guard let vcPickupOrdercartListVC = storyboard.instantiateViewController(withIdentifier: "PickupOrdercartListVC") as? PickupOrdercartListVC else { return }
        guard let vcShippingOrdeCartListVC = storyboard.instantiateViewController(withIdentifier: "ShippingOrdeCartListVC") as?  ShippingOrdeCartListVC else { return}
        vcPickupOrdercartListVC.updateBagItemCount = self
        vcShippingOrdeCartListVC.updateBagItemCount = self
        vcShippingOrdeCartListVC.updateMainCartUIDelegate = self
        vcPickupOrdercartListVC.updateMainCartUIDelegate = self
        vcShippingOrdeCartListVC.viewModel.isLoading = isloading
        vcShippingOrdeCartListVC.selectedPreOrder = lastSelectedPreOrderType
        vcPickupOrdercartListVC.selectedPreOrder = lastSelectedPreOrderType
        vcPickupOrdercartListVC.bottomConstant = bottomConstant
        vcShippingOrdeCartListVC.bottomConstant = bottomConstant
        self.children.forEach {
            $0.willMove(toParent: nil)
            $0.view.removeFromSuperview()
            $0.removeFromParent()
        }
        if orderType == .shipping{
            ViewEmbedder.embed(parent: self, container: self.containerView, child: vcShippingOrdeCartListVC, previous: vcPickupOrdercartListVC)
           //deliverAllProductView.isHidden = false
           // deliveryAllProducrLayoutHeight.constant = 40
        }else{
            ViewEmbedder.embed(parent: self, container: self.containerView, child:vcPickupOrdercartListVC , previous: vcShippingOrdeCartListVC)
            deliverAllProductView.isHidden = true
            deliveryAllProducrLayoutHeight.constant = 0
        }
    }
    
}
extension MainCartListViewController:TapCommingSoonViewDelegate{
    func didTapOnPreOrder(orderType: SelectOptionsType?) {
        guard let orderType = orderType else { return }
        self.manageProductTypeSelection(orderType: orderType)
  
    }
    private func manageProductTypeSelection(orderType: SelectOptionsType){
        
         self.lastSelectedPreOrderType = orderType
         
         let storyboard = UIStoryboard(name: "Cart", bundle: nil)
         guard let vcPickupOrdercartListVC = storyboard.instantiateViewController(withIdentifier: "PickupOrdercartListVC") as? PickupOrdercartListVC else { return }
         guard let vcShippingOrdeCartListVC = storyboard.instantiateViewController(withIdentifier: "ShippingOrdeCartListVC") as?  ShippingOrdeCartListVC else { return}
         vcPickupOrdercartListVC.updateBagItemCount = self
         vcShippingOrdeCartListVC.updateBagItemCount = self
         vcPickupOrdercartListVC.bottomConstant = bottomConstant
         vcShippingOrdeCartListVC.bottomConstant = bottomConstant
         // vcShippingOrdeCartListVC.selectedPreOrder = orderType
         
         vcShippingOrdeCartListVC.updateMainCartUIDelegate = self
         vcPickupOrdercartListVC.updateMainCartUIDelegate = self
         if currentDeliveryType == .shipping {
             vcShippingOrdeCartListVC.selectedPreOrder = lastSelectedPreOrderType
         } else {
             vcPickupOrdercartListVC.selectedPreOrder = lastSelectedPreOrderType
         }
         
         // Remove all existing child view controllers
         self.children.forEach {
             $0.willMove(toParent: nil)
             $0.view.removeFromSuperview()
             $0.removeFromParent()
         }
         
         // Embed the correct view controller based on the order type
         if orderType == .CommingSoonProduct {
             if currentDeliveryType == .shipping {
                 ViewEmbedder.embed(parent: self, container: self.containerView, child: vcShippingOrdeCartListVC, previous: vcPickupOrdercartListVC)
               //  deliverAllProductView.isHidden = false
                // deliveryAllProducrLayoutHeight.constant = 40
             } else if  currentDeliveryType == .pickup {
                 ViewEmbedder.embed(parent: self, container: self.containerView, child: vcPickupOrdercartListVC, previous: vcShippingOrdeCartListVC)
                 deliverAllProductView.isHidden = true
                 deliveryAllProducrLayoutHeight.constant = 0
             }
         } else if orderType == .GeneralProduct {
             if currentDeliveryType == .shipping {
                 deliverAllProductView.isHidden = true
                 deliveryAllProducrLayoutHeight.constant = 0
                 ViewEmbedder.embed(parent: self, container: self.containerView, child: vcShippingOrdeCartListVC, previous: vcPickupOrdercartListVC)
             } else {
                 ViewEmbedder.embed(parent: self, container: self.containerView, child: vcPickupOrdercartListVC, previous: vcShippingOrdeCartListVC)
                 
             }
         }
    }
}
//MARK:- CARBON TABSWIPE NAVIGATION DELEGATE
extension MainCartListViewController:CarbonTabSwipeNavigationDelegate{
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, viewControllerAt index: UInt) -> UIViewController {
        let storyboard = UIStoryboard(name: "Cart", bundle: nil)
        if index == 0{
            guard let vc = storyboard.instantiateViewController(withIdentifier: "ShippingOrdeCartListVC") as?  ShippingOrdeCartListVC else { return UIViewController() }
            vc.carbonTabSwipeNavigation = carbonTabSwipeNavigation
            return vc
        } else if index == 1{
            guard let vc = storyboard.instantiateViewController(withIdentifier: "PickupOrdercartListVC") as? PickupOrdercartListVC else { return UIViewController()}
            vc.carbonTabSwipeNavigation = carbonTabSwipeNavigation
            return vc
        }
        return UIViewController()
    }
}
extension MainCartListViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
extension MainCartListViewController: UpdateBagItemCount {
    func didUpdateBagItem(bagItem: String) {
        self.setupHeaderView(bagItem: bagItem)
    }
}
extension MainCartListViewController: UpdateMainCartUIDelegate {
    func didHideHeader(isHidden: Bool) {
        viewNavHeader.isHidden = false//isHidden
        //viewCommingSoon.isHidden = false//isHidden
     //   viewCommingSoon.isHidden = isHidden
        viewCommingSoon.isHidden = false
        
    
        isAllProductsChecked = isHidden
        self.didChengeUIForStatus()
    }
}
