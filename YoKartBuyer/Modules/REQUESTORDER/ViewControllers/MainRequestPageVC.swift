//
//  MainRequestPageVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/17/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import CarbonKit

class MainRequestPageVC: UIViewController {

    @IBOutlet weak var containerView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        containerView.backgroundColor = .appBaggroundColor
        view.backgroundColor = .appThemeNavigationColor
        navigationItem.title = "app_order_requests".localized
        containerView.layer.cornerRadius = 32
        containerView.layer.masksToBounds = true
        containerView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        setLayoutOfTopSegmentBar()
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        // Do any additional setup after loading the view.
    }
 
    fileprivate func setLayoutOfTopSegmentBar(){
        let items = ["app_cancel".localized,"app_return_".localized]
        let carbonTabSwipeNavigation = CarbonTabSwipeNavigation(items: items, delegate: self)
        carbonTabSwipeNavigation.setCustomSegmentView(items: items, targetView: containerView, rootView: self, delegate: self,textEmpty: "")
    }
}

//MARK:- CARBON TABSWIPE NAVIGATION DELEGATE
extension MainRequestPageVC:CarbonTabSwipeNavigationDelegate{
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, viewControllerAt index: UInt) -> UIViewController {
        var selectedViewController = UIViewController()
        let storyboard = UIStoryboard(name: "requestOrder", bundle: nil)
        if index == 0{
            selectedViewController = storyboard.instantiateViewController(withIdentifier: "CancelRequestVC") as!  CancelRequestVC
        }else if index == 1{
            selectedViewController = storyboard.instantiateViewController(withIdentifier: "ReturnRequestVC") as! ReturnRequestVC
        }
        return selectedViewController
    }
}
