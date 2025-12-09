//
//  SponsProductListViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 11/24/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class SponsProductListViewController: UIViewController {
    
     @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- Variables
    private lazy var viewModel: ProductLayoutCollectionViewModel = { [unowned self] in
        return ProductLayoutCollectionViewModel(withDelegate: self)
        }()
    var collectionName = ""

    var isFromSponseredProduct = false
    override func viewDidLoad() {
        super.viewDidLoad()
        //_setupNavigationUI()
        self.setupHeaderView()
        collectionView.backgroundColor = .appBaggroundColor
        view.backgroundColor = .appBaggroundColor
        _registerCollectionViewCell()
         _apiCalls()

        // Do any additional setup after loading the view.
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
    
    
    private func _setupNavigationUI() {
        navigationItem.title = collectionName
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    
    private func _apiCalls() {
        Utils.showLoading(forTargetVC: self)
        viewModel.fetchSponsProducts()
       
    }
    
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "TrendingProductItemCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "TrendingProductItemCollectionViewCell")
    }
}


extension SponsProductListViewController: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let screenWidth = collectionView.frame.size.width
        let miniumWidth = CGFloat(180)
        let createMiniumCell = screenWidth / miniumWidth
        let createMiniumCellCount = Int(createMiniumCell)
        let widthAfterpadding = (screenWidth - CGFloat(15 * createMiniumCellCount))
        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
        return CGSize(width: cellWidth, height: 285)
       // let width = (collectionView.frame.size.width - 30) / 2
       // return CGSize(width: width, height: 280)
    }
    
}

//MARK:- Collection View DataSource Method

extension SponsProductListViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.sponsProductCellVm?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TrendingProductItemCollectionViewCell", for: indexPath) as! TrendingProductItemCollectionViewCell
        cell.contentView.layer.cornerRadius = 8
        cell.contentView.layer.masksToBounds = true
        cell.setupView(model:  viewModel.sponsProductCellVm?[indexPath.item], _cartItemCount: viewModel.sponsProductDetailsVm?.cartItemsCount ?? "0")
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productId =  viewModel.sponsProductCellVm?[indexPath.item].productModel?.selprod_id else { return }
        if isFromSponseredProduct{
            self.traceProductIds(Id: productId)
        }
        let productName = viewModel.sponsProductCellVm?[indexPath.item].sellproductTitle?.string ?? ""
        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productName, delegate: nil, homeProductModel: nil)
    }
    func traceProductIds(Id:String) {
        APIManager.trackProductsIds(id:Id ,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
            }else{
            }
        }) { (errorReason, error) in
            //response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
}


//MARK:- View Model Delegate Methods


extension SponsProductListViewController: ProductLayoutCollectionViewModelDelegate {
    func fetchProductCollction(_viewModel: ProductLayoutCollectionViewModel, didfetchProductCollectionSucessfully message: String) {
        print("")
    
    }
    
    func fetchProductListError(_viewModel: ProductLayoutCollectionViewModel, didGetError error: YKApiError) {
         Utils.hideLoading(forTargetVC: self)
        self.showToast(withMessage: error.localizedDescription)
    }
    
    func fetchSponsoredProduct(_viewModel: ProductLayoutCollectionViewModel, didFetchSponsoredproductSucessfully message: String) {
        Utils.hideLoading(forTargetVC: self)
        collectionView.reloadData()
    }
    
    func didFetchCollectionproductList() {
         Utils.hideLoading(forTargetVC: self)
        collectionView.reloadData()
    }
    
    
}
extension SponsProductListViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
