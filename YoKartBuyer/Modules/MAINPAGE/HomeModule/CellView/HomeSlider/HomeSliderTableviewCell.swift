//
//  HomeSliderTableviewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import JXPageControl
class HomeSliderTableviewCell: UITableViewCell {
    
    
    @IBOutlet  weak var sliderCollectionView: UICollectionView!
    @IBOutlet var pageControlView: JXPageControlLine!
    @IBOutlet private weak var pageControl: UIPageControl!
    @IBOutlet weak var collectionViewHeight: NSLayoutConstraint!
    @IBOutlet weak var pageControlTop: NSLayoutConstraint!
    
    weak var timer : Timer?
    
    var viewModel: CollectionsCellViewModel?
    var isProductType = false
    var banners:[Banners]?
    var section = 0
    
    class var identifier: String {
        return String(describing: self)
    }
    var passColor: ((UIColor) -> ())?
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
  
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        pageControlView.inactiveColor = .sliderInActiveColor
        pageControlView.activeColor = .sliderActiveColor
        contentView.backgroundColor = .clear
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    override func prepareForReuse() {
        if timer != nil {
            timer?.invalidate()
            timer = nil
        }
    }
    
    @objc func disableScroll() {
        if timer != nil {
            timer?.invalidate()
            timer = nil
        }
        sliderCollectionView.isScrollEnabled = false
    }
    
    @objc func enableScroll() {
        sliderCollectionView.isScrollEnabled = true
    }

    
    private func _collectionviewMethods() {
        sliderCollectionView.delegate = self
        sliderCollectionView.dataSource = self
    }
    
    
    func getCurrentVisibleIndex() -> Int {
        let visibleRect = CGRect(origin: sliderCollectionView.contentOffset, size: sliderCollectionView.bounds.size)
        let visiblePoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)
        if let indexPath = sliderCollectionView.indexPathForItem(at: visiblePoint) {
            return indexPath.item
        }
        return 0
    }
    
    
    private func _registerCollectionViewCell() {
        sliderCollectionView.register(UINib.init(nibName: "HomeSliderCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "HomeSliderCollectionViewCell")
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func setupView(model: CollectionsCellViewModel,section: Int) {
        self.section = section
        viewModel = model
        sliderCollectionView.reloadData()
        pageControl.isHidden = false
        setupbannerView(slideList :viewModel?.homeslides ?? [])
        startTimer()
       
//        // UPDATE SLIDES CONTAINER VIEW IF SLIDES COLLECTION NOT CONTAINING DATA
//        if self.viewModel?.homeslides?.count == 0 {
//            self.slidesContainerView.frame = CGRect(x: self.slidesContainerView.frame.origin.x, y: self.slidesContainerView.frame.origin.y, width: self.slidesContainerView.frame.width, height: 0)
//        }else {
//            self.slidesContainerView.frame = CGRect(x: self.slidesContainerView.frame.origin.x, y: self.slidesContainerView.frame.origin.y, width: self.slidesContainerView.frame.width, height: 200)
//        }
    }
    func setupViewForBanners(banners: [Banners]) {
        sliderCollectionView.isPagingEnabled = true
        self.banners = banners
        sliderCollectionView.reloadData()
        pageControl.isHidden = false
        self.setupNewbannerView(slideList: banners)
        startTimer()
       
//        // UPDATE SLIDES CONTAINER VIEW IF SLIDES COLLECTION NOT CONTAINING DATA
//        if self.viewModel?.homeslides?.count == 0 {
//            self.slidesContainerView.frame = CGRect(x: self.slidesContainerView.frame.origin.x, y: self.slidesContainerView.frame.origin.y, width: self.slidesContainerView.frame.width, height: 0)
//        }else {
//            self.slidesContainerView.frame = CGRect(x: self.slidesContainerView.frame.origin.x, y: self.slidesContainerView.frame.origin.y, width: self.slidesContainerView.frame.width, height: 200)
//        }
    }
    
    
    func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(timeInterval: 5.0, target: self, selector: #selector(scrollToNextCell), userInfo: nil, repeats: true)
    }
    
    
//    @objc func scrollToNextCell(){
//        if let _ =  Utils.topViewController() as? HomePageViewController {
//            let width = sliderCollectionView.frame.size.width
//            let cellSize = CGSize(width: width, height: 230)
//            
//            //get current content Offset of the Collection view
//            let contentOffset = sliderCollectionView.contentOffset
//            if sliderCollectionView.contentSize.width <= sliderCollectionView.contentOffset.x + cellSize.width {
//                let r = CGRect(x: 0, y: contentOffset.y, width: cellSize.width, height: cellSize.height)
//                sliderCollectionView.scrollRectToVisible(r, animated: true)
//            } else {
//                let r = CGRect(x: contentOffset.x + cellSize.width, y: contentOffset.y, width: cellSize.width, height: cellSize.height)
//                sliderCollectionView.scrollRectToVisible(r, animated: true)
//            }
//        }
//    }
    
    
    @objc func scrollToNextCell() {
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
    
    
    func setupNewbannerView(slideList : [Banners]){
        sliderCollectionView.reloadData()
        pageControlView.numberOfPages = slideList.count
//            pageControlView.set_view(count, current: 0, current_color: .appThemeNavigationColor, disable_color: .gray)
//        pageControl.numberOfPages = slideList.count
      //   pageControl.hidesForSinglePage = true
       // pageControl.currentPageIndicatorTintColor = .appThemeNavigationColor
    }
    func setupbannerView(slideList : [SliderCellViewModel]){
        sliderCollectionView.reloadData()
        pageControlView.numberOfPages = slideList.count
//            pageControlView.set_view(count, current: 0, current_color: .appThemeNavigationColor, disable_color: .gray)
//        pageControl.numberOfPages = slideList.count
      //   pageControl.hidesForSinglePage = true
       // pageControl.currentPageIndicatorTintColor = .appThemeNavigationColor
    }
//    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        print("scrollViewDidScroll")
//        let visibleRect = CGRect(origin: sliderCollectionView.contentOffset, size: sliderCollectionView.bounds.size)
//        let visiblePoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)
//        if let visibleIndexPath = sliderCollectionView.indexPathForItem(at: visiblePoint){
//            for i in 0...(viewModel?.homeslides?.count ?? 0)-1{
//                let indexPath = IndexPath(item: i, section: 0)
//                if indexPath == visibleIndexPath{
//                    if let cell = sliderCollectionView.cellForItem(at: visibleIndexPath) as?HomeSliderCollectionViewCell{
//                        cell.layoutLeadingImg.constant = 15
//                        cell.layoutTrilingImg.constant = 15
//                    }
//                }else{
//                    if let cell = sliderCollectionView.cellForItem(at: indexPath) as?HomeSliderCollectionViewCell{
//                        cell.layoutLeadingImg.constant = 0
//                        cell.layoutTrilingImg.constant = 0
//                    }
//                }
//
//            }
//
//        }
//
//    }
    
//    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
//        <#code#>
//    }
    
}

extension HomeSliderTableviewCell: UICollectionViewDataSource {
   
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.isProductType ? self.banners?.count ?? 0 : viewModel?.homeslides?.count ?? 0
    }
    
//    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
//        if let homeSliderCollectionViewCell = cell as?HomeSliderCollectionViewCell{
//            if (pageControlView.currentPage-1) == indexPath.row{
//                homeSliderCollectionViewCell.layoutLeadingImg.constant = 15
//                homeSliderCollectionViewCell.layoutTrilingImg.constant = 15
//            }else{
//                homeSliderCollectionViewCell.layoutLeadingImg.constant = 0
//                homeSliderCollectionViewCell.layoutTrilingImg.constant = 0
//            }
//
//        }
//    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomeSliderCollectionViewCell", for: indexPath) as! HomeSliderCollectionViewCell
        cell.contentView.backgroundColor = .clear
        self.isProductType ? cell.setupBannerView(model: self.banners?[indexPath.item]): cell.setupView(model: viewModel?.homeslides?[indexPath.item],index: indexPath.row)
        if (self.isProductType == false && section == 0) || self.isProductType == true{
            cell.bannerImageView.layer.cornerRadius = 0
            cell.layoutLeadingImg.constant = 0
            cell.layoutTrilingImg.constant = 0
            cell.imgViewTop.constant = 0
            cell.imgViewBottom.constant = 0
            pageControlTop.constant = -25
        }
        else {
            cell.bannerImageView.layer.cornerRadius = 15
            cell.layoutLeadingImg.constant = 15
            cell.layoutTrilingImg.constant = 15
            cell.imgViewTop.constant = 8
            cell.imgViewBottom.constant = 8
            pageControlTop.constant = -30
        }
        cell.passColor = { color in
            self.passColor?(color)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let slides = viewModel?.homeslides?[indexPath.item].slidesModel
        self.traceSlideIds(Id: slides?.slide_id ?? "")
        guard let slideUrl = slides?.slide_url else { return }
        
        if slides?.slide_url_type == "1" {
            if let url = URL(string:slideUrl), UIApplication.shared.canOpenURL(url) {
                if  UIApplication.shared.canOpenURL(url) {
                    UIApplication.shared.open(url)
                }
//                let storyboard = AppStoryboard.ShopReview.instance
//                let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
//                socialLinkVC.urlString = url
//                socialLinkVC.hidesBottomBarWhenPushed = true
//                Utils.topViewController()?.self.navigationController?.pushViewController(socialLinkVC, animated: true)
            }
        } else if (slides?.slide_url_type == "2") {
            Utils.topViewController()?.handleShopDetailsPage(shopId: slideUrl, shopName: slides?.slide_url_title)
        } else if (slides?.slide_url_type == "3") {
            Utils.topViewController()?.handleProductDetailPage(productId: slideUrl)

        } else if (slides?.slide_url_type == "4") {
           // gotoCategoryPage(id: slides?.slide_url ?? "", typename: slides?.slide_url_title ?? "")
            Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: slideUrl, title: slides?.slide_url_title ?? "")

        } else if (slides?.slide_url_type == "5") {
            Utils.topViewController()?.openAllProductListPage(type: .brandList, id: slideUrl, title:  slides?.slide_url_title ?? "")
        }
    }
    func traceSlideIds(Id:String) {
        APIManager.trackSlideShopIds(id:Id ,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let message = responseData[APIKeys.kMsg].string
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
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if scrollView == sliderCollectionView {
            let progress = scrollView.contentOffset.x / scrollView.bounds.width
            let currentPage = Int(round(progress))
            if let cell = self.sliderCollectionView.cellForItem(at: IndexPath(item: currentPage, section: 0)) as? HomeSliderCollectionViewCell {
                if let dominant = cell.bannerImageView.image?.extractDominantColor() {
                    passColor?(dominant)
                }
            }
            prepareForReuse()
            startTimer()
        }
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        if scrollView == sliderCollectionView {
            let progress = scrollView.contentOffset.x / scrollView.bounds.width
            let currentPage = Int(round(progress))
            pageControlView.currentPage = currentPage
            if let cell = self.sliderCollectionView.cellForItem(at: IndexPath(item: currentPage, section: 0)) as? HomeSliderCollectionViewCell {
                if let dominant = cell.bannerImageView.image?.extractDominantColor() {
                    passColor?(dominant)
                }
            }
        }
    }
    
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        if scrollView == sliderCollectionView {
            let progress = scrollView.contentOffset.x / scrollView.bounds.width
            let currentPage = Int(round(progress))
            pageControlView.currentPage = currentPage
            if let cell = self.sliderCollectionView.cellForItem(at: IndexPath(item: currentPage, section: 0)) as? HomeSliderCollectionViewCell {
                if let dominant = cell.bannerImageView.image?.extractDominantColor() {
                    passColor?(dominant)
                }
            }
            self.sliderCollectionView.reloadData()
        }
    }
}

extension HomeSliderTableviewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if pageControlView.currentPage == indexPath.item{
            let width = collectionView.frame.size.width
            //if Device.IS_IPHONE {
                return CGSize(width: width, height: collectionView.frame.size.height)
            //}
           // return CGSize(width: width, height: 250)
        }else{
            let width = UIScreen.main.bounds.width
            //if Device.IS_IPHONE {
                return CGSize(width: width, height: collectionView.frame.size.height)
            //}
           // return CGSize(width: width, height: 250)
        }
    }
}


