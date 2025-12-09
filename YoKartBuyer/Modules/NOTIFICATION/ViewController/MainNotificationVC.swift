//
//  MainNotificationVC.swift
//  YoKartBuyer
//
//  Created by Mac on 5/20/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import CarbonKit


protocol MainNotificationVCDelegate {
    func refreshNotificationView()
}


class MainNotificationVC: UIViewController {
    
    @IBOutlet weak var containerView: UIView!
    var delegate: MainNotificationVCDelegate?
    
    @IBOutlet weak var tapNavigationView: TapNavigationView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    
    @IBOutlet weak var layoutHeightTapNav: NSLayoutConstraint!
    //Private Method
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
        tabBarController?.tabBar.isHidden = false
        layoutHeightTapNav.constant = 35
        self.tapNavigationView.isHidden = false
        if UserDeafultData.loginToken == nil{
            layoutHeightTapNav.constant = 0
            self.tapNavigationView.isHidden = true
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
        delegate?.refreshNotificationView()
        
        
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.setupHeaderView()
        self.setupTapNavigator()
        self.didAddNotification()
        self.view.backgroundColor = .lightGrayColor
        self.containerView.backgroundColor = .clear
        containerView.layer.cornerRadius = 10
        containerView.layer.masksToBounds = true
        //containerView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
//        navigationItem.title = "app_notification".localized
//        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
//        setLayoutOfTopSegmentBar()

        // Do any additional setup after loading the view.
        
        NotificationCenter.default.addObserver(self, selector: #selector(refershReadAllCount), name: Notification.Name("RefershReadAllCount"), object: nil)
       
    }
    @objc func refershReadAllCount(notification : Notification) {
        headerView.btnReadAll.isHidden = READALLCOUNT.toInt == 0 ? true : false
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_notification".localized)
        headerView.viewBackButton.isHidden = true
       // headerView.btnReadAll.isHidden = readAllCount == 0 ? true : false
        headerView.btnReadAll.tintColor = UIColor.readAllColor
        headerView.btnReadAll.setTitle("app_read_notification".localized, for: .normal)
        headerView.btnReadAll.titleLabel?.font = UIFont.appFont(.NunitoSansMedium, size: 14.0)
        headerView.btnBackWidth.constant = 5.0
       
        }
    
    //MARK:- Setup TapNavigator
    private func setupTapNavigator(){
        tapNavigationView.delegate = self
        self.tapNavigationView.tapType = "Notification"
        self.tapNavigationView.delegate?.didTapOnNavigation(orderType: .shipping, isloading: true)
        self.tapNavigationView.lblFirstTab.attributedText = "app_alerts".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right).addUnderline()
        self.tapNavigationView.lblSecondTab.attributedText = "app_offers".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(self.tapNavigationView.customColor).setAlign(align: .left)
    }
    
    
    //MARK:- Add Notification
    private func didAddNotification(){
        NotificationCenter.default.addObserver(self, selector: #selector(self.didObserveTapNavigation(notification:)), name: NSNotification.Name("tap_navigator"), object: nil)
        
    }
    //MARK:- Observe TapNavigation
    @objc func didObserveTapNavigation(notification:Notification){
        if let deliveryOptionsType = notification.userInfo?["data"]as?DeliveryOptionsType{
            tapNavigationView.delegate?.didTapOnNavigation(orderType: deliveryOptionsType, isloading: true)
            if deliveryOptionsType == .shipping{
                tapNavigationView.setupViewForEnableSecondindex()
            }else{
                tapNavigationView.setupViewForEnableFirstindex()
            }
        }
    }
//    override func viewWillDisappear(_ animated: Bool) {
//        super.viewWillDisappear(animated)
//        delegate?.refreshNotificationView()
//    }
//
    fileprivate func setLayoutOfTopSegmentBar() {
        
        var items: [String] = []
        if UserDeafultData.loginToken == nil {
            items.append("app_offers".localized)
        }else {
            items = ["app_alerts".localized,"app_offers".localized]
        }
        let carbonTabSwipeNavigation = CarbonTabSwipeNavigation(items: items, delegate: self)
        carbonTabSwipeNavigation.setCustomSegmentView(items: items, targetView: containerView, rootView: self, delegate: self,textEmpty: "")
        _setNavigationbarButton(isCustomNotificationTab: false)
    }
    
    private  func _setNavigationbarButton(isCustomNotificationTab : Bool) {
        let button = UIButton(type: .custom)
        button.frame = CGRect(x: 0.0, y: 0.0, width: 55.0, height: 35.0)
        button.tintColor = UIColor.headerTextColor
        button.setTitle("app_read_notification".localized, for: .normal)
        button.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        if isCustomNotificationTab == true {
            button.isHidden = true
        } else {
            button.isHidden = false
        }
        let barButtonItem = UIBarButtonItem(customView: button)
        button.addTarget(self, action: #selector(self.readAllBtnPress(_:)), for: .touchUpInside)
        self.navigationItem.rightBarButtonItems = [barButtonItem]
    }
    
    @objc func readAllBtnPress(_ sender: Any) {
       readAllNoficationAPI()
    }
}



//MARK:- Tap Navigation View Delegate

extension MainNotificationVC:TapNavigationViewDelegate{
    func didTapOnNavigation(orderType: DeliveryOptionsType?,isloading:Bool = true) {
       
        let storyboard = UIStoryboard(name: "Notification", bundle: nil)
        guard let vcPickupOrdercartListVC = storyboard.instantiateViewController(withIdentifier: "NotificationVC") as? NotificationVC else { return }
        vcPickupOrdercartListVC.showHideLoaderDelegate = self
        guard let vcShippingOrdeCartListVC = storyboard.instantiateViewController(withIdentifier: "CustomNotificationVC") as?  CustomNotificationVC else { return}
        vcShippingOrdeCartListVC.showHideLoaderDelegate = self
        self.children.forEach {
            $0.willMove(toParent: nil)
            $0.view.removeFromSuperview()
            $0.removeFromParent()
        }
        if orderType == .pickup{
            headerView.btnReadAll.isHidden = true
            ViewEmbedder.embed(parent: self, container: self.containerView, child: vcShippingOrdeCartListVC, previous: vcPickupOrdercartListVC)
        }else{
            headerView.btnReadAll.isHidden = READALLCOUNT.toInt == 0 ? true : false
            ViewEmbedder.embed(parent: self, container: self.containerView, child:vcPickupOrdercartListVC , previous: vcShippingOrdeCartListVC)
        }
    }
}

//MARK:- CARBON TABSWIPE NAVIGATION DELEGATE
extension MainNotificationVC:CarbonTabSwipeNavigationDelegate{
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, viewControllerAt index: UInt) -> UIViewController {
        var selectedViewController = UIViewController()
        let storyboard = UIStoryboard(name: "Notification", bundle: nil)
        if UserDeafultData.loginToken == nil {
             let vc = storyboard.instantiateViewController(withIdentifier: "CustomNotificationVC") as! CustomNotificationVC
            vc.showHideLoaderDelegate = self
            selectedViewController = vc
            
        }else {
            if index == 0{
                let vc = storyboard.instantiateViewController(withIdentifier: "NotificationVC") as!  NotificationVC
                vc.showHideLoaderDelegate = self
                selectedViewController = vc
            }else if index == 1{
                let vc = storyboard.instantiateViewController(withIdentifier: "CustomNotificationVC") as! CustomNotificationVC
                vc.showHideLoaderDelegate = self
                selectedViewController = vc
            }
        }
               
        return selectedViewController
    }
    
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, didMoveAt index: UInt) {
        if index == 0 {
            _setNavigationbarButton(isCustomNotificationTab: false)
        } else if (index == 1) {
           _setNavigationbarButton(isCustomNotificationTab: true)
        }
    }
    
    
}

//MARK:- API Method

extension MainNotificationVC {
    
    func readAllNoficationAPI() {
        Utils.showLoading(forTargetVC: self)
        viewModel.readAllNotifcations { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                 NotificationCenter.default.post(name: .YKReadAllNotifications, object: nil)
                } else {
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
}
extension MainNotificationVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        readAllNoficationAPI()
    }
}

extension MainNotificationVC: ShowHideLoaderDelegate {
    func showHideReadAllNotification(isHidden: Bool) {
        self.headerView.btnReadAll.isHidden = isHidden
    }
    
    func showHideLoader(isloading: Bool, message: String?) {
        if isloading{
            Utils.showLoading(forTargetVC: self)
        }else{
            if let msg = message{
                Utils.addEmptyIndicationView(inView: self.containerView,emptyMsgText: msg)
            }else{
                Utils.hideLoading(forTargetVC: self)
                Utils.removeEmptyIndicationView(inView: self.containerView)
            }
        }
    }
}
