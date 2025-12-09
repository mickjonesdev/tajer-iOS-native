//
//  UserSaveProductsViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 12/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class UserSaveProductsViewController: UIViewController {
  
    @IBOutlet weak var saveitemsContainerView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
         _setupNavigationView()

        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        updateView()
    }
    
    private func _setupNavigationView() {
        let title = UserDeafultData.isWishlistEnable == "1" ? "app_wishlist".localized : "app_favorite".localized
        navigationItem.title = title
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        // self.navigationController?.navigationBar.setValue(true, forKey: "hidesShadow")
        
    }
    
    
    private lazy var mainWishListVC: MainWishListViewController = {
        // Load Storyboard
        let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        var mainWishListVC = storyboard.instantiateViewController(withIdentifier: "MainWishListViewController") as! MainWishListViewController
        self.add(asChildViewController: mainWishListVC)
        
        return mainWishListVC
    }()
    
    private lazy var favController: WishListViewController = {
        let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        var favViewController = storyboard.instantiateViewController(withIdentifier: "WishListViewController") as! WishListViewController

        self.add(asChildViewController: favViewController)

        return favViewController
    }()
    
    
    private func add(asChildViewController viewController: UIViewController) {
        addChild(viewController)
        view.addSubview(viewController.view)
        viewController.view.frame = view.bounds
        viewController.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        // Notify Child View Controller
        viewController.didMove(toParent: self)
    }

    private func remove(asChildViewController viewController: UIViewController) {
        viewController.willMove(toParent: nil)
        viewController.view.removeFromSuperview()
        viewController.removeFromParent()
    }
    
    
    private func updateView() {
        if UserDeafultData.isWishlistEnable == "1" {
            add(asChildViewController: mainWishListVC)
            remove(asChildViewController: favController)
        } else {
            add(asChildViewController: favController)
            remove(asChildViewController: mainWishListVC)
            
        }
    }


    

}
