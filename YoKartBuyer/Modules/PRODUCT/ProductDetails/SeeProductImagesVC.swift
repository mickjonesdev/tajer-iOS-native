//
//  SeeProductImagesVC.swift
//  YoKartBuyer
//
//  Created by Mac on 9/20/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import SDWebImage


class SeeProductImagesVC: UIViewController {
    @IBOutlet weak var imagetableView: UICollectionView!
    @IBOutlet weak var pageController: UIPageControl!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var collectionViewHeight: NSLayoutConstraint!
    @IBOutlet weak var mainView: UIView!
    
    var productImgArr = [ProductImagesArr]()
    var reviewImages = [ReviewImages]()
    var productname = ""
    var isComingFromReview: Bool = false
    var isSizeChartImage = false
    var selectedIndexPath:IndexPath?

    
    override func viewDidLoad() {
        super.viewDidLoad()
      //  cancelBtn.isHidden = true
        if isSizeChartImage {
            imagetableView.showsVerticalScrollIndicator = true
            let layout = UICollectionViewFlowLayout()
            layout.scrollDirection = .vertical
            
            imagetableView?.collectionViewLayout = layout
            collectionViewHeight.constant = mainView.frame.height
            pageController.isHidden = true
        }
        title = productname
        cancelBtn.tintColor = UIColor.appThemeNavigationColor
        imagetableView?.register(UINib(nibName: "bannerViewXib", bundle: nil), forCellWithReuseIdentifier: "bannerViewXib")
        pageController.numberOfPages =  isComingFromReview ? reviewImages.count : productImgArr.count
        pageController.currentPageIndicatorTintColor = .sliderActiveColor
        pageController.hidesForSinglePage = true
        if let indexPath = selectedIndexPath{
            DispatchQueue.main.asyncAfter(deadline: .now()+0.3){
                self.imagetableView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
                self.pageController?.currentPage = indexPath.row
            }
        }
    }
    
    @IBAction func cancelBtn(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
    }
    
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
    }
    
}

//MARK:- Collection View Methods

extension SeeProductImagesVC : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if isComingFromReview {
            return reviewImages.count
        }
        return productImgArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "bannerViewXib", for: indexPath) as! bannerViewXib
        cell.bannerImg.contentMode = .scaleAspectFit
        cell.delegate = self
        if isComingFromReview {
            if let url = URL(string: reviewImages[indexPath.row].largeImageUrl ?? "") {
                cell.bannerImg.sd_imageIndicator = SDWebImageActivityIndicator.gray
                cell.bannerImg.sd_setImage(with: url, placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
            }
            return cell
        }else {
                if let url = URL(string: productImgArr[indexPath.row].product_image_url ?? "") {
                    cell.bannerImg.sd_imageIndicator = SDWebImageActivityIndicator.gray
                    cell.bannerImg.sd_setImage(with: url, placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
                }
                if  productImgArr[indexPath.item].isYouTubeLinkAvliable {
                    cell.youTubeImage.isHidden = false
                } else {
                    cell.youTubeImage.isHidden = true
                }
            }
            return cell
        }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if !isComingFromReview {
            if productImgArr[indexPath.item].isYouTubeLinkAvliable {
                UIApplication.shared.open(URL(string: productImgArr[indexPath.item].youTubeLink ?? "")!, options: [:])
            }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: isSizeChartImage ? mainView.frame.height : 400)
    }
}

//MARK: BannerViewZoomDelegate
extension SeeProductImagesVC: BannerViewZoomDelegate {
    func didZoomStart() {
        if !isSizeChartImage {
            pageController.isHidden = true
        }
        cancelBtn.isHidden = true
    }

    func didZoomEnd() {
        if !isSizeChartImage {
            pageController.isHidden = false
        }
        cancelBtn.isHidden = false
    }
}
