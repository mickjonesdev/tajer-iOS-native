//
//  NewBannerTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 20/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class NewBannerTVC: UITableViewCell {

    @IBOutlet weak var collectionView: UICollectionView!
    //MARK:- Variables
    var bannerCollection: CollectionsCellViewModel?
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
     func _collectionviewMethods() {
         collectionView.showsHorizontalScrollIndicator = false
         collectionView.showsVerticalScrollIndicator = false
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    func _registerCollectionViewCell() {
      //  self.collectionView.register(UINib(nibName: "AddBannerCVC", bundle: Bundle(for: AddBannerCVC.self)), forCellWithReuseIdentifier: "AddBannerCVC")
        collectionView.register(UINib.init(nibName: "ParentCategoryCVC", bundle: nil), forCellWithReuseIdentifier: "ParentCategoryCVC")
        //collectionView.register(UINib(nibName: "NewBannercvc", bundle: .nil), forCellWithReuseIdentifier: "NewBannercvc")
    }

    func setupView(model: CollectionsCellViewModel) {
        bannerCollection = model
        collectionView.reloadData()
    }

}

extension NewBannerTVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        //        let width = (collectionView.frame.size.width - 40) / 4
        //      return CGSize(width: width, height: collectionView.frame.height)
        
        //        return CGSize(width: collectionView.frame.width/4.5 , height: 100)
        //    }
        //}
        let totalItems = collectionView.numberOfItems(inSection: indexPath.section)
        
        if totalItems > 4 {
            // If more than 4 items, make them slightly smaller to fit
            return CGSize(width: collectionView.frame.width / 4.8, height: 100)
        } else {
            // Default width when items are 4 or less
            return CGSize(width: collectionView.frame.width / 4.5, height: 100)
        }
    }
}

//MARK:- Collection View DataSource Method

extension NewBannerTVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return bannerCollection?.homebanner?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ParentCategoryCVC", for: indexPath) as! ParentCategoryCVC
       // cell.imgView.roundedImage()
    
        cell.categoryName.text = bannerCollection?.homebanner?[indexPath.row].bannerTitle ?? ""
        cell.imageBackView.backgroundColor = UIColor.clear
        if let url = URL(string: bannerCollection?.homebanner?[indexPath.row].bannerImage ?? "") {
            cell.categoryImage.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
        }
        
        if (bannerCollection?.homebanner?.count ?? 0) > 4{
            cell.imageHeight.constant = 74
//            cell.layOutWidthImage.constant = 74
            cell.categoryImage.layer.cornerRadius = 37
            
        }else{
            cell.imageHeight.constant = 80
//            cell.layOutWidthImage.constant = 80
            cell.categoryImage.layer.cornerRadius = 40
        }
        DispatchQueue.main.async {
            cell.layoutIfNeeded()
            cell.layoutSubviews()
        }
        return cell // Return statement को अंत में रखा गया है
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let banner =  bannerCollection?.homebanner?[indexPath.item].banner else { return }
        self.traceBannerIds(Id: banner.banner_id ?? "")
        if banner.banner_url_type == "1" {
            if let url = URL(string:banner.banner_url ?? ""), UIApplication.shared.canOpenURL(url) {
                //Utils.topViewController()?.openWebPage(url: url)
                UIApplication.shared.open(url)
            }
            else {
                let input = banner.banner_url ?? ""
                let replaced = input.replacingOccurrences(of: "{siteurl}", with: "/\(UserDeafultData.currentLanguage?.language_code ?? "en")/")
                   if let url = URL(string:BASE_URL + replaced) ,
                   UIApplication.shared.canOpenURL(url) {
                       UIApplication.shared.open(url)
                }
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

extension UIImageView {
    func roundedImage() {
        self.layer.cornerRadius = (self.frame.size.width) / 2;
        self.clipsToBounds = true
        self.layer.borderWidth = 3.0
        self.layer.borderColor = UIColor.white.cgColor
    }
}
