//
//  BrandListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 1/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class BrandListVC: BaseVC {
    
    @IBOutlet weak var brandsCollectionView: UICollectionView!
    
    @IBOutlet weak var layoutHeightHeader: NSLayoutConstraint!
    //MARK:- Variables
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    private lazy var featureCategoryManger: YKFeatureCategoryManager = {
        return YKFeatureCategoryManager()
    }()
    weak var showHideLoaderDelegate:ShowHideLoaderDelegate?
    var comeTohomeBrandList = false
    var collectionID = ""
    var isCollectionTypeBrands = false
    @IBOutlet weak var headerView: NavigationHeaderView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        brandsCollectionView.backgroundColor = .white
        view.backgroundColor = .white
        
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        //_setupNaviagtionView()
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
        featureCategoryManger.featureCategoryListVM?.collectionItems = []
        viewModel.brandListing?.allBrands = []
        
        if isCollectionTypeBrands == true {
            collectionbrandList()
        } else {
           brandListAPI()
            //_setupNavigationView(itemName: "app_brand_list".localized)
            self.setupHeaderView(itemName: "app_brand_list")
        }
    }
    
        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
            
        }

    func setupHeaderView(itemName : String){
        if comeTohomeBrandList == true {
            layoutHeightHeader.constant = 100
            self.headerView.isHidden = false
            headerView.delegate = self
            headerView.setTitleHeader(title: itemName)
        } else {
            layoutHeightHeader.constant = 0
            self.headerView.isHidden = true
        }
        
    }

    
    
    private func _setupNavigationView(itemName : String) {
        
        if comeTohomeBrandList == true {
            self.navigationController?.navigationBar.isHidden = false
        } else {
            self.navigationController?.navigationBar.isHidden = true
        }
       
        self.navigationItem.backBarButtonItem?.title = ""
        self.navigationItem.title = itemName
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        
        
    }
    
//    private func _setupNaviagtionView() {
//        let appearance = UINavigationBarAppearance()
//        appearance.configureWithOpaqueBackground()
//        appearance.backgroundColor = .appThemeNavigationColor
//        appearance.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.headerTextColor]
//        navigationController?.navigationBar.standardAppearance = appearance
//        navigationController?.navigationBar.tintColor = .headerTextColor
//        navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
//    }
//
    
    func openBrandProductListing(brandName : String,brandID : String) {
        openAllProductListPage(type: .brandList, id: brandID, title: brandName)

    }
}


//MARK:- Collection View Delegate Methods

extension BrandListVC : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if isCollectionTypeBrands == true {
            return featureCategoryManger.featureCategoryListVM?.collectionItems?.count ?? 0
        } else {
            return viewModel.brandListing?.allBrands?.count ?? 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        collectionView.register(UINib.init(nibName: "brandsCellxib", bundle: nil), forCellWithReuseIdentifier: "brand")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "brand", for: indexPath) as! brandsCellxib
        if isCollectionTypeBrands == true {
            if let url = URL(string: featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row].brand_image ?? "") {
                cell.brandogoImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
                cell.lblTitle.text = featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row].brand_name ?? ""
            }
        } else {
            if let url = URL(string: viewModel.brandListing?.allBrands?[indexPath.row].brand_image ?? "") {
                cell.brandogoImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
                cell.lblTitle.text = viewModel.brandListing?.allBrands?[indexPath.row].brand_name ?? ""
            }
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if isCollectionTypeBrands == true {
            let brandData = featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row]
            openBrandProductListing(brandName: brandData?.brand_name ?? "", brandID: brandData?.brand_id ?? "")
        } else {
            guard let brandId = viewModel.brandListing?.allBrands?[indexPath.item].brand_id else { return }
            let titleStr = viewModel.brandListing?.allBrands?[indexPath.item].brand_name ?? ""
            Utils.topViewController()?.openAllProductListPage(type: .brandList, id: brandId, title: titleStr,comeTo: "BrandList")
        }
    }
    //
    //    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
    ////        let screenWidth = collectionView.frame.size.width
    ////        let miniumWidth = CGFloat(120)
    ////        let createMiniumCell = screenWidth / miniumWidth
    ////        let createMiniumCellCount = Int(createMiniumCell)
    ////        let widthAfterpadding = (screenWidth - CGFloat(10 * createMiniumCellCount))
    ////        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
    ////        return CGSize(width: cellWidth, height: cellWidth)
    //
    //        let spacing: CGFloat = 10    // Spacing between items
    //        let numberOfColumns: CGFloat = 3  // Always 3 columns
    //
    //        // Calculate total spacing
    //        let totalSpacing = spacing * (numberOfColumns - 1)
    //
    //        // Calculate final width dynamically
    //        let cellWidth = (collectionView.frame.size.width - totalSpacing) / numberOfColumns
    //
    //        // Return final cell size
    //        return CGSize(width: cellWidth, height: cellWidth + 30)
    //
    //
    //
    //      //  let width = (collectionView.frame.size.width - 40 ) / 3
    //        //return CGSize(width: width, height: width+30)
    //    }
    //
    //}
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let numberOfColumns: CGFloat = 3  // 3 columns
        let spacing: CGFloat = 10         // Gap between items
        let sidePadding: CGFloat = 15     // Extra padding on left & right
        
        // Total spacing between cells
        let totalSpacing = (numberOfColumns - 1) * spacing + (2 * sidePadding)
        
        // Available width after spacing
        let availableWidth = collectionView.frame.width - totalSpacing
        
        // Calculate cell width
        let cellWidth = floor(availableWidth / numberOfColumns)
        
        return CGSize(width: cellWidth, height: cellWidth + 30) // Square cells
    }
    
    // Add padding on top, left, and right
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 15, left: 15, bottom: 0, right: 15) // Add top, left, and right padding
    }
    
    // Proper spacing between columns
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10 // Space between items
    }
    
    // Proper spacing between rows
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10 // Space between rows
    }
}

//MARK:- API Method

extension BrandListVC {
    func brandListAPI() {
        //Utils.showLoading(forTargetVC: self)
        self.showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        viewModel.brandListing { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    //Utils.removeEmptyIndicationView(inView: self.view)
                    self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
                    self.brandsCollectionView.reloadData()
                }else {
                    //Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized)
                    self.showHideLoaderDelegate?.showHideLoader(isloading: true, message: "app_no_data_found".localized)
                }
            }else{
               
                
                if error?.code == -1009{
                }
            }
        }
    }
    
    func collectionbrandList(){
       // Utils.showLoading(forTargetVC: self)
        self.showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        featureCategoryManger.featureCategory(collection_id: collectionID){ (success, message, error) in
            //Utils.hideLoading(forTargetVC: self)
            self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
            if error == nil{
                if success{
                    //self._setupNavigationView(itemName: self.featureCategoryManger.featureCategoryListVM?.collection?.collection_identifier ?? "")
                    self.setupHeaderView(itemName: self.featureCategoryManger.featureCategoryListVM?.collection?.collection_identifier ?? "")
                    self.brandsCollectionView.reloadData()
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}
extension BrandListVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
