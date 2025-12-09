//
//  HomePageBannerTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class HomePageBannerTableViewCell: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    //MARK:- Variables
    var bannerCollection: CollectionsCellViewModel?
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "HomePageBannerCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "HomePageBannerCollectionViewCell")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        bannerCollection = model
        collectionView.reloadData()
    }
    
    
}

extension HomePageBannerTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: collectionView.frame.size.height)
    }
    
}

//MARK:- Collection View DataSource Method

extension HomePageBannerTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return bannerCollection?.homebanner?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomePageBannerCollectionViewCell", for: indexPath) as! HomePageBannerCollectionViewCell
        cell.setupView(model: bannerCollection?.homebanner?[indexPath.item])
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let banner =  bannerCollection?.homebanner?[indexPath.item].banner else { return }
        self.traceBannerIds(Id: banner.banner_id ?? "")
        if banner.banner_url_type == "1" {
            if let url = URL(string:banner.banner_url ?? ""), UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
                //Utils.topViewController()?.openWebPage(url: url)
            }
        } else if (banner.banner_url_type == "2") {
            Utils.topViewController()?.handleShopDetailsPage(shopId: banner.banner_url ?? "", shopName: banner.banner_title ?? "")
        } else if ( banner.banner_url_type == "3") {
            Utils.topViewController()?.openProductDetailPage(productId: banner.banner_url ?? "", productName: banner.banner_title ?? "", delegate: nil, homeProductModel: nil)
        } else if (banner.banner_url_type == "4") {
            Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: banner.banner_url ?? "", title: banner.banner_title ?? "")
            //Utils.topViewController()?.gotoPoplualrCategoryPage(id: banner.banner_url ?? "", typename: banner.banner_title ?? "")
        } else if (banner.banner_url_type == "5") {
            Utils.topViewController()?.openAllProductListPage(type: .brandList, id: banner.banner_url ?? "", title: banner.banner_title ?? "")
        }
    }
    func traceBannerIds(Id:String) {
        APIManager.trackBannerIds(id:Id ,successCallback: { (responseDict) in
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

