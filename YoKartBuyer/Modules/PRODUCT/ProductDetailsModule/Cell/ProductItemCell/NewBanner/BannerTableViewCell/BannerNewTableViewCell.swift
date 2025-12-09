//
//  BannerNewTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 3/17/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit
import JXPageControl



enum BannerUrlType:String {
    
    case urlType1 = "1",  urlType2 = "2",  urlType3 = "3",  urlType4 = "4",  urlType5 = "5"
    
}

class BannerNewTableViewCell: UITableViewCell {
    
    @IBOutlet weak var layoutHeightBanner: NSLayoutConstraint!
    @IBOutlet private weak var sliderCollectionView: UICollectionView!
    @IBOutlet private var pageControlView: JXPageControlLine!
    @IBOutlet private weak var pageControl: UIPageControl!
    
    weak var timer : Timer?
    
    var banners:[Banners]?
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        // Initialization code
        pageControlView.inactiveColor = .lightGray
        pageControlView.activeColor = .sliderActiveColor
        //contentView.backgroundColor = .appBaggroundColor
        
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    private func _collectionviewMethods() {
        sliderCollectionView.delegate = self
        sliderCollectionView.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        sliderCollectionView.register(BannerNewCollectionViewCell.nib, forCellWithReuseIdentifier: BannerNewCollectionViewCell.identifier)
    }
    
    func setupViewForBanners(banners: [Banners]) {
        sliderCollectionView.isPagingEnabled = true
        self.banners = banners
        sliderCollectionView.reloadData()
        pageControl.isHidden = true
        pageControlView.isHidden = false
        layoutHeightBanner.constant = 20
        if (self.banners?.count ?? 0) < 2{
            pageControlView.isHidden = true
            layoutHeightBanner.constant = 0
        }
        self.setupNewbannerView(slideList: banners)
        startTimer()

    }
    func setupNewbannerView(slideList : [Banners]){
        sliderCollectionView.reloadData()
        pageControlView.numberOfPages = slideList.count
    }
    func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(timeInterval: 5.0, target: self, selector: #selector(scrollToNextCell), userInfo: nil, repeats: true)
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @objc func scrollToNextCell(){
        if let _ =  Utils.topViewController() as? HomePageViewController {
            let width = sliderCollectionView.frame.size.width
            let cellSize = CGSize(width: width, height: 230)
            
            //get current content Offset of the Collection view
            let contentOffset = sliderCollectionView.contentOffset
            
            if sliderCollectionView.contentSize.width <= sliderCollectionView.contentOffset.x + cellSize.width {
                let r = CGRect(x: 0, y: contentOffset.y, width: cellSize.width, height: cellSize.height)
                sliderCollectionView.scrollRectToVisible(r, animated: true)
            } else {
                let r = CGRect(x: contentOffset.x + cellSize.width, y: contentOffset.y, width: cellSize.width, height: cellSize.height)
                sliderCollectionView.scrollRectToVisible(r, animated: true)
            }
        }
    }
    
}
extension BannerNewTableViewCell: UICollectionViewDataSource {
   
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return  self.banners?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: BannerNewCollectionViewCell.identifier, for: indexPath) as! BannerNewCollectionViewCell
        cell.contentView.backgroundColor = .clear
        cell.setupBannerView(model: self.banners?[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let slides = banners?[indexPath.item]
        self.traceBannerIds(Id: slides?.banner_id ?? "")
        guard let slideUrl = slides?.banner_url else { return }

        switch slides?.banner_url_type {
        case BannerUrlType.urlType1.rawValue:
            if let url = URL(string:slideUrl), UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
//                let storyboard = AppStoryboard.ShopReview.instance
//                let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
//                socialLinkVC.urlString = url
//                socialLinkVC.hidesBottomBarWhenPushed = true
//                Utils.topViewController()?.self.navigationController?.pushViewController(socialLinkVC, animated: true)
            }
        case BannerUrlType.urlType2.rawValue:
            Utils.topViewController()?.handleShopDetailsPage(shopId: slideUrl, shopName: slides?.banner_url_title)
        case BannerUrlType.urlType3.rawValue:
            Utils.topViewController()?.handleProductDetailPage(productId: slideUrl)
        case BannerUrlType.urlType4.rawValue:
            gotoCategoryPage(id: slides?.banner_id ?? "", typename: slides?.banner_title ?? "")
        case BannerUrlType.urlType5.rawValue:
            Utils.topViewController()?.openAllProductListPage(type: .brandList, id: slideUrl, title:  slides?.banner_url_title ?? "")
        default:
            break
        }
        
        
//
//        if slides?.banner_url_type == "1" {
//            if let url = URL(string:slideUrl), UIApplication.shared.canOpenURL(url) {
//                let storyboard = AppStoryboard.ShopReview.instance
//                let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
//                socialLinkVC.urlString = url
//                socialLinkVC.hidesBottomBarWhenPushed = true
//                Utils.topViewController()?.self.navigationController?.pushViewController(socialLinkVC, animated: true)
//            }
//        } else if (slides?.banner_url_type == "2") {
//            Utils.topViewController()?.handleShopDetailsPage(shopId: slideUrl, shopName: slides?.banner_url_title)
//        } else if (slides?.banner_url_type == "3") {
//            Utils.topViewController()?.handleProductDetailPage(productId: slideUrl)
//
//        } else if (slides?.banner_url_type == "4") {
//            gotoCategoryPage(id: slides?.banner_id ?? "", typename: slides?.banner_title ?? "")
//
//        } else if (slides?.banner_url_type == "5") {
//            Utils.topViewController()?.openAllProductListPage(type: .brandList, id: slideUrl, title:  slides?.banner_url_title ?? "")
//        }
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
    func gotoCategoryPage(id : String , typename : String) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let categoryVC = storyboard.instantiateViewController(withIdentifier: "PopularCategoriesVC") as! PopularCategoriesVC
        categoryVC.hidesBottomBarWhenPushed = true
        categoryVC.categoryname =  typename
        categoryVC.categoryId = id
        Utils.topViewController()?.self.navigationController?.pushViewController(categoryVC, animated: true)
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        if scrollView == sliderCollectionView {
            let progress = scrollView.contentOffset.x / scrollView.bounds.width
            let currentPage = Int(round(progress))
            pageControlView.currentPage = currentPage
        }
    }
    
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        if scrollView == sliderCollectionView {
            let progress = scrollView.contentOffset.x / scrollView.bounds.width
            let currentPage = Int(round(progress))
            pageControlView.currentPage = currentPage
        }
    }
}

extension BannerNewTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width-40
        
        if Device.IS_IPHONE {
            return CGSize(width: width, height: collectionView.frame.size.height)
        }
        return CGSize(width: width, height: 250)
    }
}
