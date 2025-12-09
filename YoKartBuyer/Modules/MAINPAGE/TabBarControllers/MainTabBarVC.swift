//
//  MainTabBarVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/6/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class MainTabBarVC: UITabBarController,UITabBarControllerDelegate {
    
    var isCartPage = false
    var isGoingtoHomePage = false
    var isGoingNotification = false
    var isHomePageAlreadySeleted = true
   

    override func viewDidLoad() {
        super.viewDidLoad()
        setTabtitle()
      //  createCustomTabbarItems()
        self.delegate = self
        NotificationCenter.default.addObserver(self, selector: #selector(selectedcartVC), name: Notification.Name("mainVC"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(refershCartCount), name: Notification.Name("RefershcartCount"), object: nil)
        if isGoingNotification == true {
            NotificationCenter.default.post(name: Notification.Name("notification"), object: nil)
        }
       
    }
    //APP_FAVORITE //app_favorite
    
    func setTabtitle() {
        tabBar.items?[0].title = "app_home".localized
        
        tabBar.items?[1].title = "app_categories".localized
        
        if UserDeafultData.isWishlistEnable == "1" {
            tabBar.items?[2].title = "app_wishlist".localized
        } else {
           tabBar.items?[2].title = "app_favorite".localized
        }
        
        tabBar.items?[3].title = "app_cart".localized
        tabBar.items?[4].title = "app_account".localized
        
        UITabBar.appearance().tintColor = UIColor.redThemeColor
        UITabBar.appearance().unselectedItemTintColor = UIColor.black
//

        
    }
    
    
    @objc func refershCartCount(notification : Notification) {
//        if CARTITEMCOUNT != "0" {
//           tabBar.items?[3].badgeValue = CARTITEMCOUNT
//        } else {
//           tabBar.items?[3].badgeValue = nil
//        }
        DispatchQueue.main.async {
            if #available(iOS 10, *) {
               UITabBarItem.appearance().badgeColor = .appThemeNavigationColor
               
            }
        }
    }
        
    override func viewWillAppear(_ animated: Bool) {
       
//
//        if #available(iOS 15.0, *) {
//            let appearance = UITabBarAppearance()
//            setTabBarItemBadgeAppearance(appearance.stackedLayoutAppearance)
//            appearance.configureWithOpaqueBackground()
//            appearance.backgroundColor = .white
//            appearance.backgroundImage = UIImage()
//            tabBar.standardAppearance = appearance
//            tabBar.scrollEdgeAppearance = tabBar.standardAppearance
//            appearance.stackedLayoutAppearance.normal.iconColor = .black
//            appearance.stackedLayoutAppearance.normal.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.black]
//
//            appearance.stackedLayoutAppearance.selected.iconColor = .redThemeColor
//            appearance.stackedLayoutAppearance.selected.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.redThemeColor]
//        } else {
//
//            self.tabBarController?.tabBar.barTintColor = .redThemeColor
//            self.tabBarController?.tabBar.unselectedItemTintColor = .black
//            self.tabBarController?.tabBar.tintColor = .redThemeColor
//        }
//
        if #available(iOS 15, *) {
            let tabBarAppearance = UITabBarAppearance()
            setTabBarItemBadgeAppearance(tabBarAppearance.stackedLayoutAppearance)
            tabBarAppearance.backgroundColor = .white
            tabBarAppearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.appThemeNavigationColor]
            tabBarAppearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.black]
            tabBarAppearance.stackedLayoutAppearance.normal.iconColor = UIColor.black
            tabBarAppearance.stackedLayoutAppearance.selected.iconColor = UIColor.appThemeNavigationColor
            tabBar.standardAppearance = tabBarAppearance
            tabBar.scrollEdgeAppearance = tabBarAppearance
        } else {
            
            // UITabBar.appearance().barTintColor = UIColor.redThemeColor
            UITabBar.appearance().tintColor = UIColor.appThemeNavigationColor
            UITabBar.appearance().unselectedItemTintColor = .black
            
        }
        
        if isCartPage == true {
//            self.selectedIndex = 3
//            navigationController?.navigationBar.isHidden = true
            let storyboard = AppStoryboard.Main.instance
                    let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
                    mainCategoryVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(mainCategoryVC, animated: true)
        }

    }
    
    private func setTabBarItemBadgeAppearance(_ itemAppearance: UITabBarItemAppearance) {
        itemAppearance.normal.badgeBackgroundColor = UIColor.appThemeNavigationColor
    }
    
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
       
        if tabBarController.selectedIndex == 0 {
            if isHomePageAlreadySeleted {
                 NotificationCenter.default.post(name: NSNotification.Name(rawValue: "ScrolltoTop"), object: nil)
            }
            isHomePageAlreadySeleted = true
        }
        
        
        if tabBarController.selectedIndex == 0 {
         NotificationCenter.default.post(name: NSNotification.Name(rawValue: "HomeButtonSelected"), object: nil)
        }
        
        if tabBarController.selectedIndex == 2 {
            NotificationCenter.default.post(name: .wishListTabBarSeleted, object: nil)
        }
        
        if tabBarController.selectedIndex == 3 {
            NotificationCenter.default.post(name: .cartTabBarSeleted, object: nil)
        }
        
        if tabBarController.selectedIndex == 4 {
            NotificationCenter.default.post(name: .profileTabBarSeleted, object: nil)
          //  self.selectedIndex = 4
      //  }
        }
    }
    
    
    
    @objc func selectedcartVC(notification : Notification){
        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now()+0.1) {
          //  self.selectedIndex = 3
            let storyboard = AppStoryboard.Main.instance
                    let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
                    mainCategoryVC.hidesBottomBarWhenPushed = true
                    self.navigationController?.pushViewController(mainCategoryVC, animated: true)
        }
    }
 }
