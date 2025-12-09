//
//  MainRewardsOfferVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/22/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import CarbonKit

class MainRewardsOfferVC: UIViewController {
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var rewardsPointView: UIView!
    @IBOutlet weak var rewardsPointviewHeightAnchor: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNavigationUI()
        setLayoutOfTopSegmentBar()
        // Do any additional setup after loading the view.
    }
    
    //MARK:- Naviagtion UI
    private func _setupNavigationUI() {
        
        mainView.backgroundColor = .appBaggroundColor
        mainView.clipsToBounds = true
        mainView.layer.cornerRadius = 32.0
        mainView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]

        view.backgroundColor = .appThemeNavigationColor
        navigationItem.title = "app_rewards_offer".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.navigationController?.navigationBar.setValue(true, forKey: "hidesShadow")
    }
    
    func changeConstraint(constraint: CGFloat) {
        UIView.animate(withDuration: Double(0.5), animations: {
            self.rewardsPointviewHeightAnchor.constant = constraint
            self.view.layoutIfNeeded()
        })
    }
    
    fileprivate func setLayoutOfTopSegmentBar(){
        let items = ["app_coupons_list".localized,"app_reward_point".localized]
        let carbonTabSwipeNavigation = CarbonTabSwipeNavigation(items: items, delegate: self)
     //   carbonTabSwipeNavigation.setCustomSegmentView(items: items, targetView: mainView, rootView: self, delegate: self, txtNormalColor: UIColor.white.withAlphaComponent(0.6))
        carbonTabSwipeNavigation.setIndicatorColor(.appThemeNavigationColor)
        carbonTabSwipeNavigation.setSelectedColor(.appThemeNavigationColor, font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 16)!)
        let colorCode = "#D0E7F2"
        carbonTabSwipeNavigation.toolbar.barTintColor = hexStringToUIColor(hex: colorCode)
        carbonTabSwipeNavigation.toolbar.isTranslucent  = false
        carbonTabSwipeNavigation.setTabBarHeight(CGFloat(60))
        carbonTabSwipeNavigation.setIndicatorHeight(CGFloat(4))
        carbonTabSwipeNavigation.setNormalColor(UIColor.black.withAlphaComponent(0.6), font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 16)!)
        // carbonTabSwipeNavigation.setTabExtraWidth(150)
        let width = UIScreen.main.bounds.size.width/2
        carbonTabSwipeNavigation.carbonSegmentedControl?.setWidth(width, forSegmentAt: 0)
        carbonTabSwipeNavigation.carbonSegmentedControl?.setWidth(width, forSegmentAt: 1)
        carbonTabSwipeNavigation.insert(intoRootViewController: self, andTargetView: mainView)
    }
}

//MARK:- CARBON TABSWIPE NAVIGATION DELEGATE
extension MainRewardsOfferVC:CarbonTabSwipeNavigationDelegate{
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, viewControllerAt index: UInt) -> UIViewController {
        var selectedViewController = UIViewController()
        let storyboard = UIStoryboard(name: "CouponOffers", bundle: nil)
        if index == 0{
           // self.changeConstraint(constraint: 20)
             let vc = storyboard.instantiateViewController(withIdentifier: "CouponsListVC") as!  CouponsListVC
            vc.isHiddenHeader = true
            selectedViewController = vc
           
        }else if index == 1{
           // changeConstraint(constraint: 100)
             let vc = storyboard.instantiateViewController(withIdentifier: "RewardsListVC") as! RewardsListVC
            vc.isHiddenHeader = true
            selectedViewController = vc
        }
        return selectedViewController
    }
    
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, didMoveAt index: UInt) {
        if index == 0 {
            //self.changeConstraint(constraint: 20)
        } else if (index == 1) {
           //changeConstraint(constraint: 100)
        }
    }
}

 

