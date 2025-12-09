//
//  TopBrandsTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 09/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit
import JXPageControl

class TopBrandsTVC: UITableViewCell {
    
    
    @IBOutlet private weak var sliderCollectionView: UICollectionView!
    @IBOutlet private var pageControlView: JXPageControlLine!
    @IBOutlet private weak var pageControl: UIPageControl!
    
    //MARK:- Variables
    var categoryCollection: CollectionsCellViewModel?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        pageControlView.inactiveColor = .sliderInActiveColor
        pageControlView.activeColor = .sliderActiveColor//.appThemeNavigationColor
        contentView.backgroundColor = .homePageBackgroundColor//.appBaggroundColor
        sliderCollectionView.backgroundColor = .homePageBackgroundColor//.appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        sliderCollectionView.showsHorizontalScrollIndicator = false
        sliderCollectionView.showsVerticalScrollIndicator = false
        sliderCollectionView.delegate = self
        sliderCollectionView.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        sliderCollectionView.showsHorizontalScrollIndicator = false
        sliderCollectionView.showsVerticalScrollIndicator = false
        sliderCollectionView.register(UINib.init(nibName: "TopBrandsCVC", bundle: nil), forCellWithReuseIdentifier: "TopBrandsCVC")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        categoryCollection = model
        sliderCollectionView.reloadData()
        pageControl.isHidden = false
        setupbannerView(slideList :model.brand ?? [])
       // scrollToNextCell()
    }
    
     func scrollToNextCell(){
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
    
    func setupbannerView(slideList : [HomeBrandCellViewModel]){
        sliderCollectionView.reloadData()
        var slideCount = Int()
        
        if(slideList.count%4==0){
            slideCount = slideList.count/4
        }
        else{
          let count = slideList.count/4
            slideCount = count+1
        }
        
        
        pageControlView.numberOfPages = slideCount
//            pageControlView.set_view(count, current: 0, current_color: .appThemeNavigationColor, disable_color: .gray)
//        pageControl.numberOfPages = slideList.count
      //   pageControl.hidesForSinglePage = true
       // pageControl.currentPageIndicatorTintColor = .appThemeNavigationColor
    }
    
    
}

extension TopBrandsTVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 125, height: 260)
    }
}

//MARK:- Collection View DataSource Method

extension TopBrandsTVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return categoryCollection?.brand?.count ?? 0
        if categoryCollection?.brand?.count ?? 0 > 8 {
            return 4
        }
        else {
            let data = categoryCollection?.brand ?? []
            return (data.count + 1) / 2
        }

    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TopBrandsCVC", for: indexPath) as! TopBrandsCVC

        let topIndex = indexPath.item * 2
        let bottomIndex = topIndex + 1

        let topItem = categoryCollection?.brand?[topIndex]
        var bottomItem: HomeBrandCellViewModel? = nil

        if bottomIndex < (categoryCollection?.brand?.count ?? 0) {
            bottomItem = categoryCollection?.brand?[bottomIndex]
        }
        cell.imageBackView.tag = indexPath.item * 2
        cell.bottomImageBackView.tag = indexPath.item * 2 + 1

        cell.imageBackView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleBrandDetails)))
        cell.bottomImageBackView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleBrandDetails)))

        cell.imageBackView.tag = indexPath.item * 2
        cell.bottomImageBackView.tag = indexPath.item * 2 + 1

        cell.setupViews(topModel: topItem, bottomModel: bottomItem)


        return cell
        
    }
    
    @objc func handleBrandDetails(sender: UITapGestureRecognizer) {
        guard let index = sender.view?.tag else { return }
        guard let categoryId = categoryCollection?.brand?[index].brandId else { return }
        let categoryName =  categoryCollection?.brand?[index].brandName ?? ""
        Utils.topViewController()?.openAllProductListPage(type: .brandList, id: categoryId, title: categoryName)
    }

    
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        guard let categoryId = categoryCollection?.brand?[indexPath.item].brandId else { return }
//        let categoryName =  categoryCollection?.brand?[indexPath.item].brandName ?? ""
//        Utils.topViewController()?.openAllProductListPage(type: .brandList, id: categoryId, title: categoryName)
//    }
    
    
//    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
//        if scrollView == sliderCollectionView {
//            let progress = scrollView.contentOffset.x / scrollView.bounds.width
//            let currentPage = Int(round(progress))
//            pageControlView.currentPage = currentPage
//        }
//    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if scrollView == sliderCollectionView {
            let progress = scrollView.contentOffset.x / scrollView.bounds.width
            let currentPage = Int(round(progress))
            pageControlView.currentPage = currentPage
        }
    }
    

}
