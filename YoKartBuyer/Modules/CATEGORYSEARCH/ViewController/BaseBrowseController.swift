//
//  BaseBrowseController.swift
//  YoKartBuyer
//
//  Created by Mac on 12/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import CarbonKit
import DropDown
class BaseBrowseController: UIViewController {
   
    //MARK: IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var vwHeader1: UIView!
    @IBOutlet weak var vwHeader2: UIView!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var categoriesBtn: MSBButton!
    @IBOutlet weak var brandBtn: MSBButton!
    @IBOutlet weak var shopBtn: MSBButton!
    @IBOutlet weak var searchTF: UITextField!
    
    //MARK: Variables
    var valuesArr = ["app_categories".localized,"app_brands".localized,"app_shops".localized ]
    var selectedIxdex = Int()
    var categoryID = String()
    var categoryName = String()
    var carbonTabSwipeNavigation: CarbonTabSwipeNavigation = CarbonTabSwipeNavigation()
   
    let documentTypeDropDown = DropDown()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.categoriesBtn.configuration?.baseForegroundColor = .white
        self.brandBtn.configuration?.baseForegroundColor = .black
        self.shopBtn.configuration?.baseForegroundColor = .black
        self.categoriesBtn.backgroundColor = UIColor.redThemeColor
        self.brandBtn.backgroundColor = UIColor.white
        self.shopBtn.backgroundColor = UIColor.white
        categoriesBtn.setAttributedTitle("app_categories".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14)!), for: .normal)
        brandBtn.setAttributedTitle("app_brands".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14)!), for: .normal)
        shopBtn.setAttributedTitle("app_shops".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14)!), for: .normal)
        lblHeaderTitle.attributedText =  "app_categories".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 22.0)!)
        //Search for brands & Products
        searchTF.attributedPlaceholder = NSAttributedString(
            string: "app_search_for_brands_products".localized,
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.black]
        )
        vwHeader1.backgroundColor = .white
        vwHeader2.ticketView()
        containerView.backgroundColor = .white
        view.backgroundColor = hexStringToUIColor(hex: "EEEEEE")
        containerView.clipsToBounds = true
        containerView.layer.masksToBounds = true
        setLayoutOfTopSegmentBar()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
//        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
//            lblSelctedController.textAlignment = .left
//        }else {
//            lblSelctedController.textAlignment = .right
//        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(true)
    }
    
    private func _setupNaviagtionView() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .appThemeNavigationColor
        appearance.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.headerTextColor]
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.tintColor = .headerTextColor
        navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
    }
    
    fileprivate func setLayoutOfTopSegmentBar(){
        let items = ["".localized]
        let carbonTabSwipeNavigation = CarbonTabSwipeNavigation(items: items, delegate: self)
        carbonTabSwipeNavigation.setCustomSegmentView(items: items, targetView: containerView, rootView: self, delegate: self,textEmpty: "true")
    }
    
    @IBAction func actionSearch(_ sender: UITextField) {
        let storyboard = AppStoryboard.CategorySearch.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCategoryListVC") as! MainCategoryListVC
        mainCategoryVC.isComingFromMenuScreen = false
        mainCategoryVC.isComingFromSearchScreen = true
        mainCategoryVC.isComingFromHomeScreen = false
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
    }

    @IBAction func micBtnAct(_ sender: UIButton) {
        let storyboard = AppStoryboard.CategorySearch.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCategoryListVC") as! MainCategoryListVC
        mainCategoryVC.isComingFromMenuScreen = false
        mainCategoryVC.isComingFromSearchScreen = true
        mainCategoryVC.isComingFromHomeScreen = true
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
    }
    
    @IBAction func categoriesBtnAct(_ sender: UIButton) {
        lblHeaderTitle.attributedText =  "app_categories".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 22.0)!)
        self.selectedIxdex = 0
        self.setLayoutOfTopSegmentBar()
        self.categoriesBtn.setTitleColor(.white, for: .normal)
        self.categoriesBtn.configuration?.baseForegroundColor = .white
        self.brandBtn.configuration?.baseForegroundColor = .black
        self.shopBtn.configuration?.baseForegroundColor = .black
        
        self.categoriesBtn.backgroundColor = UIColor.redThemeColor
        self.brandBtn.backgroundColor = UIColor.white
        self.shopBtn.backgroundColor = UIColor.white
    }
    
    @IBAction func brandBtnAct(_ sender: UIButton) {
        lblHeaderTitle.attributedText =  "app_brands".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 22.0)!)
        self.selectedIxdex = 1
        self.setLayoutOfTopSegmentBar()
        self.categoriesBtn.configuration?.baseForegroundColor = .black
        self.brandBtn.configuration?.baseForegroundColor = .white
        self.shopBtn.configuration?.baseForegroundColor = .black

        self.categoriesBtn.backgroundColor = UIColor.white
        self.brandBtn.backgroundColor = UIColor.redThemeColor
        self.shopBtn.backgroundColor = UIColor.white
    }
    
    @IBAction func shopBtnAct(_ sender: UIButton) {
        lblHeaderTitle.attributedText =  "app_shops".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 22.0)!)
        self.selectedIxdex = 2
        self.setLayoutOfTopSegmentBar()
        self.categoriesBtn.configuration?.baseForegroundColor = .black
        self.brandBtn.configuration?.baseForegroundColor = .black
        self.shopBtn.configuration?.baseForegroundColor = .white

        self.categoriesBtn.backgroundColor = UIColor.white
        self.brandBtn.backgroundColor = UIColor.white
        self.shopBtn.backgroundColor = UIColor.redThemeColor
    }
}

//MARK: CARBON TABSWIPE NAVIGATION DELEGATE
extension BaseBrowseController:CarbonTabSwipeNavigationDelegate{
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, viewControllerAt index: UInt) -> UIViewController {
        self.children.forEach {
            $0.willMove(toParent: nil)
            $0.view.removeFromSuperview()
            $0.removeFromParent()
        }
        let storyboard = UIStoryboard(name: "Category", bundle: nil)
        let storyboardCategorySearch = UIStoryboard(name: "CategorySearch", bundle: nil)
        if selectedIxdex == 0{
            let productDescVC = storyboard.instantiateViewController(withIdentifier: "CategoriesVC") as!  CategoriesVC
            productDescVC.showHideLoaderDelegate = self
            return productDescVC
            
        }else if selectedIxdex == 1{
            let mainStoryBoard = AppStoryboard.Main.instance
            let selectedViewController = mainStoryBoard.instantiateViewController(withIdentifier: "BrandListVC") as! BrandListVC
            selectedViewController.showHideLoaderDelegate = self
            return selectedViewController
        } else if selectedIxdex == 2 {
            let selectedViewController = storyboardCategorySearch.instantiateViewController(withIdentifier: "ShopCollectionVC") as! ShopCollectionVC
            selectedViewController.showHideLoaderDelegate = self
            return selectedViewController
        } else {
            let storyboard = AppStoryboard.ShowCategory.instance
            let subCatVc = storyboard.instantiateViewController(withIdentifier: "SubCategoryVC") as! SubCategoryVC
            subCatVc.showHideLoaderDelegate = self
            subCatVc.categoryID = categoryID.toInt ?? 0
            subCatVc.categoryName = categoryName
            subCatVc.hidesBottomBarWhenPushed = true
            return subCatVc
        }
    }
}


extension BaseBrowseController:ShowHideLoaderDelegate{
    func showHideReadAllNotification(isHidden: Bool) {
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
