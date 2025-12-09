//
//  PopularCategoriesVC.swift
//  YoKartBuyer
//
//  Created by Mac on 9/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PopularCategoriesVC: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    private lazy var featureCategoryManger: YKFeatureCategoryManager = {
        return YKFeatureCategoryManager()
    }()
    
    let POPULAR_CAT_CEll = "PopularProductCell"
    
    //MARK:- Variables
    var categoryId = ""
    var categoryname = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //_setupNavigationView()
        self.setupHeaderView()
        _registerCollectionViewCells()
        featureCategoryListApi()
        
    }
    
    private func _registerCollectionViewCells() {
        collectionView.register(UINib.init(nibName: POPULAR_CAT_CEll, bundle: nil), forCellWithReuseIdentifier: POPULAR_CAT_CEll)
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
            headerView.delegate = self
            headerView.setTitleHeader(title: categoryname)
        }

    
    private func _setupNavigationView() {
        navigationItem.title = categoryname
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        
    }
    
    
}

//MARK:- Collection View Delgate Methods

extension PopularCategoriesVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let screenWidth = collectionView.frame.size.width
        let miniumWidth = CGFloat(150)
        let createMiniumCell = screenWidth / miniumWidth
        let createMiniumCellCount = Int(createMiniumCell)
        let widthAfterpadding = (screenWidth - CGFloat(20 * createMiniumCellCount))
        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
        return CGSize(width: self.collectionView.frame.width-40, height: cellWidth)
       // return CGSize(width: cellWidth, height: cellWidth)
        
        //let width = collectionView.frame.size.width/2 - 20
       //a return CGSize(width: width, height: collectionView.frame.size.height)
        //    return CGSize(width: width, height: frame.size.height)
    }
    
}

//MARK:- Collection View DataSource Method

extension PopularCategoriesVC : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return featureCategoryManger.featureCategoryListVM?.collectionItems?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: POPULAR_CAT_CEll, for: indexPath) as! PopularProductCell
        let polularProduct = featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row]
        cell.lblProductName.text = polularProduct?.prodcat_name
        cell.contentView.layer.cornerRadius = 8
        cell.contentView.layer.masksToBounds = true
        if let url = URL(string: polularProduct?.image ?? "") {
            cell.productImgView.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let polularProduct = featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row]
        openAllProductListPage(type: .categoryList, id: featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row].prodcat_id ?? "", title: polularProduct?.prodcat_name ?? "")
    }
    
}




//MARK:- APIs Integration

extension PopularCategoriesVC {
    func featureCategoryListApi(){
        Utils.showLoading(forTargetVC: self)
        featureCategoryManger.featureCategory(collection_id: categoryId){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.collectionView.reloadData()
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                if error?.code == -1009{
                }
             }
        }
    }
}
extension PopularCategoriesVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
