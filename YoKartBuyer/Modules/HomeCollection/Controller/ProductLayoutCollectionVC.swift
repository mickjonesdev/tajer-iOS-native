//
//  ProductLayoutCollectionVC.swift
//  YoKartBuyer
//
//  Created by Mac on 11/21/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

protocol ProductLayoutCollectionVCDelegate {
    func refreshHomeView(sectionType: CollectionType, selectedSection:Int, productId: String, isAddedInWishlist: String, favId: String?)
}

class ProductLayoutCollectionVC: UIViewController {
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var collectionView: UICollectionView!
    var homeCollectionModel: [HomeProductCellViewModel]?
    var delegate: ProductLayoutCollectionVCDelegate?
    var homeSectionType: CollectionType = .productLayout1
    var homeSelectedSection :Int?
    
    //MARK:- Variables
    private lazy var viewModel: ProductLayoutCollectionViewModel = { [unowned self] in
        return ProductLayoutCollectionViewModel(withDelegate: self)
    }()
    
    var collectionId = ""
    var collectionName = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //_setupNavigationUI()
        self.setupHeaderView()
        _apiCalls()
        _registerCollectionViewCell()
    }
    
    private func _setupNavigationUI() {
        navigationItem.title = collectionName
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        collectionView.backgroundColor = .lightGray
       // collectionView.backgroundColor = .appBaggroundColor
        view.backgroundColor = .lightGray
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: collectionName)
    }
    
    private func _apiCalls() {
        Utils.showLoading(forTargetVC: self)
        viewModel.fetchCollectionProductListing(collectionId: collectionId)
    }
    
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "HomeProductCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "HomeProductCollectionViewCell")
    }
    
    
}

extension ProductLayoutCollectionVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let screenWidth = collectionView.frame.size.width
        let miniumWidth = CGFloat(180)
        let createMiniumCell = screenWidth / miniumWidth
        let createMiniumCellCount = Int(createMiniumCell)
        let widthAfterpadding = (screenWidth - CGFloat(15 * createMiniumCellCount))
        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
        return CGSize(width: cellWidth, height: 290)
    }
    
}

//MARK:- Collection View DataSource Method

extension ProductLayoutCollectionVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.productitemCellVm?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomeProductCollectionViewCell", for: indexPath) as! HomeProductCollectionViewCell
     //   cell.contentView.layer.cornerRadius = 8
        //cell.contentView.layer.masksToBounds = true
        cell.deelgate = self
        cell.setupcollectionCell(model: viewModel.productitemCellVm?[indexPath.item], currency: viewModel.collectionDetailsVm?.currencySymbol ?? "$")
        cell.ribbonContainerView.layoutSubviews()
        
        cell.notAvliableView.isHidden = true
        cell.soldOutContainerView.isHidden = true
        cell.btnSoldOut.isHidden = true
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productId = viewModel.productitemCellVm?[indexPath.item].productModel?.selprod_id else { return }
        let productName = viewModel.productitemCellVm?[indexPath.item].sellproductTitle ?? ""
        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productName, delegate: self, homeProductModel: nil)
    }
}


//MARK:- View Model Delegate Methods


extension ProductLayoutCollectionVC: ProductLayoutCollectionViewModelDelegate {
    func fetchProductCollction(_viewModel: ProductLayoutCollectionViewModel, didfetchProductCollectionSucessfully message: String) {
        Utils.hideLoading(forTargetVC: self)
        collectionView.reloadData()
        
    }
    
    func fetchProductListError(_viewModel: ProductLayoutCollectionViewModel, didGetError error: YKApiError) {
        Utils.hideLoading(forTargetVC: self)
        self.showToast(withMessage: error.localizedDescription)
    }
    
    func fetchSponsoredProduct(_viewModel: ProductLayoutCollectionViewModel, didFetchSponsoredproductSucessfully message: String) {
        print("")
    }
    
    func didFetchCollectionproductList() {
        Utils.hideLoading(forTargetVC: self)
        collectionView.reloadData()
    }
}

extension ProductLayoutCollectionVC: NewProductDetailPageVCDelegate {
    func refreshWishlistView() {
        _apiCalls()
    }
}

extension ProductLayoutCollectionVC: HomeProductCollectionViewCellDelegate {
    
    func updateWishlist(productId: String, isAddedInWishlist: String, favId: String?) {
        self.delegate?.refreshHomeView(sectionType: self.homeSectionType, selectedSection: homeSelectedSection ?? 0, productId: productId, isAddedInWishlist: isAddedInWishlist, favId: favId)
    }
    
}

extension ProductLayoutCollectionVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
