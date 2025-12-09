//
//  ProductOtherInfoVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import CarbonKit

class ProductOtherInfoVC: UIViewController {
    
    //MARK:- Variables
    var productDetailsInfo: SingleProductModel?
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNavigationView()
        _setLayoutOfTopSegmentBar()
        
        // Do any additional setup after loading the view.
    }
    
    
    
    private func _setupNavigationView() {
        navigationItem.title = productDetailsInfo?.product?.data?.selprod_title
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.navigationController?.navigationBar.setValue(true, forKey: "hidesShadow")
        
    }
    
    //MARK:- Setup Carbon Kit
    
    fileprivate func _setLayoutOfTopSegmentBar(){
        var items = [String]()
        
        
        if (productDetailsInfo?.product?.data?.product_description) != ""  && (productDetailsInfo?.product?.data?.product_description) != "\r\n" {
             items.append("app_description".localized)
         }
         if (productDetailsInfo?.productSpecifications?.data?.count ?? 0) != 0  {
             items.append("app_specification".localized)
         }
         if (productDetailsInfo?.shop?.policies?.count ?? 0) != 0  {
            items.append("app_shop_policies".localized)
         }

        
       
        let carbonTabSwipeNavigation = CarbonTabSwipeNavigation(items: items, delegate: self)
        carbonTabSwipeNavigation.setCustomSegmentView(items: items, targetView: nil, rootView: self, delegate: self, txtNormalColor: UIColor.white.withAlphaComponent(0.6),textEmpty: "")
        var width: CGFloat  = 0.0
        if items.count == 1 {
            width = UIScreen.main.bounds.size.width
            carbonTabSwipeNavigation.carbonSegmentedControl?.setWidth(width, forSegmentAt: 0)

        } else  if items.count == 2 {
            width = UIScreen.main.bounds.size.width/2
            carbonTabSwipeNavigation.carbonSegmentedControl?.setWidth(width, forSegmentAt: 0)
            carbonTabSwipeNavigation.carbonSegmentedControl?.setWidth(width, forSegmentAt: 1)
        } else {
            width = UIScreen.main.bounds.size.width/3
            carbonTabSwipeNavigation.carbonSegmentedControl?.setWidth(width, forSegmentAt: 0)
            carbonTabSwipeNavigation.carbonSegmentedControl?.setWidth(width, forSegmentAt: 1)
            carbonTabSwipeNavigation.carbonSegmentedControl?.setWidth(width, forSegmentAt: 2)
        }
        carbonTabSwipeNavigation.insert(intoRootViewController: self)
    }
}


//MARK:- CARBON TABSWIPE NAVIGATION DELEGATE
extension ProductOtherInfoVC:CarbonTabSwipeNavigationDelegate{
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, viewControllerAt index: UInt) -> UIViewController {
        let storyboard = AppStoryboard.Product.instance
        
        if index == 0 {
             
            if (productDetailsInfo?.product?.data?.product_description) != ""  && (productDetailsInfo?.product?.data?.product_description) != "\r\n"  {
                let productDescVC = storyboard.instantiateViewController(withIdentifier: "ProductDescriptionVC") as!  ProductDescriptionVC
                productDescVC.productInfo =  productDetailsInfo?.product?.data
                return productDescVC
             } else if (productDetailsInfo?.productSpecifications?.data?.count ?? 0) != 0  {
                 let productSpecificationVC = storyboard.instantiateViewController(withIdentifier: "ProductSpecificationVC") as!  ProductSpecificationVC
                 productSpecificationVC.specifications = productDetailsInfo?.productSpecifications
                 return productSpecificationVC
                
             } else if (productDetailsInfo?.shop?.policies?.count ?? 0) != 0  {
                 let productShopPolicyVC = storyboard.instantiateViewController(withIdentifier: "ProductShopPolicyVC") as!  ProductShopPolicyVC
                 productShopPolicyVC.policies = productDetailsInfo?.shop?.policies
                 return productShopPolicyVC
               
             }
           
        
        } else if (index == 1) {
            
            if (productDetailsInfo?.product?.data?.product_description) != ""  && (productDetailsInfo?.product?.data?.product_description) != "\r\n"  {
                
                if (productDetailsInfo?.productSpecifications?.data?.count ?? 0) != 0   {
                     let productSpecificationVC = storyboard.instantiateViewController(withIdentifier: "ProductSpecificationVC") as!  ProductSpecificationVC
                     productSpecificationVC.specifications = productDetailsInfo?.productSpecifications
                     return productSpecificationVC
                    
                 } else if (productDetailsInfo?.shop?.policies?.count ?? 0) != 0  {
                     let productShopPolicyVC = storyboard.instantiateViewController(withIdentifier: "ProductShopPolicyVC") as!  ProductShopPolicyVC
                     productShopPolicyVC.policies = productDetailsInfo?.shop?.policies
                     return productShopPolicyVC
                   
                 }
            
            } else {
                if (productDetailsInfo?.shop?.policies?.count ?? 0) != 0  {
                    let productShopPolicyVC = storyboard.instantiateViewController(withIdentifier: "ProductShopPolicyVC") as!  ProductShopPolicyVC
                    productShopPolicyVC.policies = productDetailsInfo?.shop?.policies
                    return productShopPolicyVC
                  
                }
            }
            
       
        } else if (index == 2) {
            let productShopPolicyVC = storyboard.instantiateViewController(withIdentifier: "ProductShopPolicyVC") as!  ProductShopPolicyVC
            productShopPolicyVC.policies = productDetailsInfo?.shop?.policies
            return productShopPolicyVC
        }
        return UIViewController()
    }
    
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, didMoveAt index: UInt) {
        if index == 0 {
            
            if (productDetailsInfo?.product?.data?.product_description) != ""  && (productDetailsInfo?.product?.data?.product_description) != "\r\n"  {
                let storyboard = AppStoryboard.Product.instance
                let productDescVC = storyboard.instantiateViewController(withIdentifier: "ProductDescriptionVC") as! ProductDescriptionVC
                productDescVC.productInfo = productDetailsInfo?.product?.data
             } else if (productDetailsInfo?.productSpecifications?.data?.count ?? 0) != 0  {
                 let storyboard = AppStoryboard.Product.instance
                 let productDescVC = storyboard.instantiateViewController(withIdentifier: "ProductSpecificationVC") as! ProductSpecificationVC
                 productDescVC.specifications = productDetailsInfo?.productSpecifications
                
             } else if (productDetailsInfo?.shop?.policies?.count ?? 0) != 0  {
                 let storyboard = AppStoryboard.Product.instance
                 let productShopPolicyVC = storyboard.instantiateViewController(withIdentifier: "ProductShopPolicyVC") as!  ProductShopPolicyVC
                 productShopPolicyVC.policies = productDetailsInfo?.shop?.policies
             }
            
        } else if (index == 1) {
             if (productDetailsInfo?.productSpecifications?.data?.count ?? 0) != 0  {
                 let storyboard = AppStoryboard.Product.instance
                 let productDescVC = storyboard.instantiateViewController(withIdentifier: "ProductSpecificationVC") as! ProductSpecificationVC
                 productDescVC.specifications = productDetailsInfo?.productSpecifications
                
             } else if (productDetailsInfo?.shop?.policies?.count ?? 0) != 0  {
                 let storyboard = AppStoryboard.Product.instance
                 let productShopPolicyVC = storyboard.instantiateViewController(withIdentifier: "ProductShopPolicyVC") as!  ProductShopPolicyVC
                 productShopPolicyVC.policies = productDetailsInfo?.shop?.policies
               
             }
        } else if (index == 2) {
            let storyboard = AppStoryboard.Product.instance
            let productShopPolicyVC = storyboard.instantiateViewController(withIdentifier: "ProductShopPolicyVC") as!  ProductShopPolicyVC
            productShopPolicyVC.policies = productDetailsInfo?.shop?.policies
        }
    }
}

