//
//  MiddleBannerTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 07/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class MiddleBannerTVC: UITableViewCell {
    
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    //MARK:- Variables
    var bannerCollection: CollectionsCellViewModel?
    var aspectFill = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "MiddleBannerCVC", bundle: nil), forCellWithReuseIdentifier: "MiddleBannerCVC")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        bannerCollection = model
        collectionView.reloadData()
    }
    
    
}

extension MiddleBannerTVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
          let width = (collectionView.frame.size.width - 40) / 2
        return CGSize(width: width, height: collectionView.frame.height)
    }
}

//MARK:- Collection View DataSource Method

extension MiddleBannerTVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return bannerCollection?.homebanner?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MiddleBannerCVC", for: indexPath) as! MiddleBannerCVC
        cell.setupView(model: bannerCollection?.homebanner?[indexPath.item])
        cell.bannerImage.contentMode = aspectFill ? .scaleAspectFill : .scaleAspectFit
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let banner =  bannerCollection?.homebanner?[indexPath.item].banner else { return }
        self.traceBannerIds(Id: banner.banner_id ?? "")
        if banner.banner_url_type == "1" {
            if let url = URL(string:banner.banner_url ?? ""), UIApplication.shared.canOpenURL(url) {
                //Utils.topViewController()?.openWebPage(url: url)
                UIApplication.shared.open(url)
            }
        } else if (banner.banner_url_type == "2") {
            Utils.topViewController()?.handleShopDetailsPage(shopId: banner.banner_url ?? "", shopName: banner.banner_title ?? "")
        } else if ( banner.banner_url_type == "3") {
            Utils.topViewController()?.openProductDetailPage(productId: banner.banner_url ?? "", productName: banner.banner_title ?? "", delegate: nil, homeProductModel: nil)
        } else if (banner.banner_url_type == "4") {
            //Utils.topViewController()?.gotoPoplualrCategoryPage(id: banner.banner_url ?? "", typename: banner.banner_title ?? "")
            Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: banner.banner_url ?? "", title: banner.banner_title ?? "")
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


//class MiddleBannerTVC: UITableViewCell {
//    @IBOutlet weak var collectionView: UICollectionView!
//    
//    //MARK:- Variables
//    var bannerCollection: CollectionsCellViewModel?
//    var centerFlowLayout: YZCenterFlowLayout {
//        return collectionView.collectionViewLayout as! YZCenterFlowLayout
//    }
//
//    override func awakeFromNib() {
//        super.awakeFromNib()
//        contentView.backgroundColor = .appBaggroundColor
//        // Configure the required item size (REQURED)
//        centerFlowLayout.itemSize = CGSize(
//            width: collectionView.bounds.width * 0.7,
//            height:  collectionView.bounds.height * 0.3
//        )
//        centerFlowLayout.animationMode = YZCenterFlowLayoutAnimation.scale(sideItemScale: 0.6, sideItemAlpha: 0.6, sideItemShift: 0.0)
//        _collectionviewMethods()
//    }
//    
//    private func _collectionviewMethods() {
//        collectionView.showsHorizontalScrollIndicator = false
//        collectionView.showsVerticalScrollIndicator = false
//        collectionView.delegate = self
//        collectionView.dataSource = self
//    }
//    
//    private func _registerCollectionViewCell() {
//        collectionView.register(UINib.init(nibName: "MiddleBannerCVC", bundle: nil), forCellWithReuseIdentifier: "MiddleBannerCVC")
//    }
//    
//    override func setSelected(_ selected: Bool, animated: Bool) {
//        super.setSelected(selected, animated: animated)
//        
//    }
//    
//}
//
////MARK:- Collection View DataSource Method
//
//extension MiddleBannerTVC: UICollectionViewDataSource {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return bannerCollection?.homebanner?.count ?? 0
//    }
//
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MiddleBannerCVC", for: indexPath) as! MiddleBannerCVC
//        cell.setupView(model: bannerCollection?.homebanner?[indexPath.item])
//        return cell
//
//    }
//
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        guard let banner =  bannerCollection?.homebanner?[indexPath.item].banner else { return }
//        self.traceBannerIds(Id: banner.banner_id ?? "")
//        if banner.banner_url_type == "1" {
//            if let url = URL(string:banner.banner_url ?? ""), UIApplication.shared.canOpenURL(url) {
//                //Utils.topViewController()?.openWebPage(url: url)
//                UIApplication.shared.open(url)
//            }
//        } else if (banner.banner_url_type == "2") {
//            Utils.topViewController()?.handleShopDetailsPage(shopId: banner.banner_url ?? "", shopName: banner.banner_title ?? "")
//        } else if ( banner.banner_url_type == "3") {
//            Utils.topViewController()?.openProductDetailPage(productId: banner.banner_url ?? "", productName: banner.banner_title ?? "", delegate: nil, homeProductModel: nil)
//        } else if (banner.banner_url_type == "4") {
//            //Utils.topViewController()?.gotoPoplualrCategoryPage(id: banner.banner_url ?? "", typename: banner.banner_title ?? "")
//            Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: banner.banner_url ?? "", title: banner.banner_title ?? "")
//        } else if (banner.banner_url_type == "5") {
//            Utils.topViewController()?.openAllProductListPage(type: .brandList, id: banner.banner_url ?? "", title: banner.banner_title ?? "")
//        }
//    }
//    func traceBannerIds(Id:String) {
//        APIManager.trackBannerIds(id:Id ,successCallback: { (responseDict) in
//            guard let responseData = responseDict else {
//                return
//            }
//            let success = responseData[APIKeys.kStatus].string
//            let message = responseData[APIKeys.kMsg].string
//            if success == "1"{
//            }else{
//            }
//        }) { (errorReason, error) in
//            //response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
//        }
//    }
//}
//
//extension MiddleBannerTVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
//
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//          let width = (collectionView.frame.size.width - 40) / 2
//        return CGSize(width: width, height: collectionView.frame.height)
//    }
//}
//
//// MARK: - UICollectionView DataSource & Delegate
//extension MiddleBannerTVC: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return bannerCollection?.homebanner?.count ?? 0
//    }
//    
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//       let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CategoryColCell
//        cell.imgv.image = UIImage(named: "\(indexPath.row + 1)")
//        return cell
//    }
//    
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        if self.scrollToEdgeEnabled, let cIndexPath = centerFlowLayout.currentCenteredIndexPath,
//            cIndexPath != indexPath {
//            centerFlowLayout.scrollToPage(atIndex: indexPath.row)
//        }
//    }
//   
// 
//}
//
