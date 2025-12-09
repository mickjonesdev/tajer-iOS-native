//
//  ProductHeaderTblViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import SDWebImage
import JXPageControl
import CHIPageControl
class ProductHeaderTblViewCell: UITableViewCell {
   
    //MARK:- IBOulets
    @IBOutlet weak var layOutBottomImage: NSLayoutConstraint!
    @IBOutlet weak var layoutHeightPageControl: NSLayoutConstraint!
    @IBOutlet weak var lblNoImageFound: UILabel!
    @IBOutlet weak var productImageCollections: UICollectionView!
    @IBOutlet weak var pageController: UIPageControl!
    @IBOutlet weak var ribbonContainerView: RibbonsContainerView!
    @IBOutlet  var pageControlView: JXPageControlLine!
    @IBOutlet weak var jalapenoPageControll: CHIPageControlJalapeno!
    @IBOutlet weak var favBtn: MSBButton!
    
    var headerImageArray: [ProductImagesArr] = []
    var productName : String?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.lblNoImageFound.attributedText = "app_no_image_found".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 18.0)!).addForgroundColor(.textBlackColor)
        productImageCollections.delegate = self
        productImageCollections.dataSource = self
        pageController.isHidden = false
       // pageControlView.isHidden = true
        //jalapenoPageControll.isHidden = true
        
        //pageControlView.inactiveColor = .lightGray
        //pageControlView.activeColor = .appThemeNavigationColor
        
//        jalapenoPageControll.contentMode = .left
//        jalapenoPageControll.radius = 4
//        jalapenoPageControll.currentPageTintColor = .appThemeNavigationColor
//        jalapenoPageControll.padding = 6
//        jalapenoPageControll.tintColor = .lightGray
        pageController.tintAdjustmentMode = .dimmed
        pageController.pageIndicatorTintColor = .sliderInActiveColor
        pageController.currentPageIndicatorTintColor = .sliderActiveColor
        //contentView.backgroundColor = .appBaggroundColor
//        productImageCollections.reloadData()
        
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}


////MARK:- CollectionView Delegate Method
//
//extension ProductHeaderTblViewCell : UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
//
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        let width = collectionView.frame.size.width
//        return CGSize(width: width, height: 425)
//    }
//
//}
//
////MARK:- CollectionView DataSouce Methods
//
//extension ProductHeaderTblViewCell : UICollectionViewDataSource {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return 5
//    }
//
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductImgCollectionCell", for: indexPath) as! ProductImgCollectionCell
//        return cell
//     }
//
//    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
//       pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
//    }
//
//    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
//       pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
//    }
//
//
//}

//MARK:- CollectionView Delegate Method

extension ProductHeaderTblViewCell : UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: collectionView.frame.size.height)
    }

}

//MARK:- CollectionView DataSouce Methods

extension ProductHeaderTblViewCell : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return headerImageArray.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductImgCollectionCell", for: indexPath) as! ProductImgCollectionCell
        
        if headerImageArray.count > 0 {
            if let url = URL(string: headerImageArray[indexPath.row].product_image_url ?? "") {
                cell.productImages.sd_imageIndicator = SDWebImageActivityIndicator.gray
                cell.productImages.sd_setImage(with: url, placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
            }

            if  headerImageArray[indexPath.row].isYouTubeLinkAvliable {
                cell.youTubeIcon.isHidden = false
            } else {
                cell.youTubeIcon.isHidden = true
            }
        }

       
        return cell
    }

    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        //pageControlView?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
        //jalapenoPageControll.set(progress: Int(scrollView.contentOffset.x) / Int(scrollView.frame.width), animated: true)
        pageController.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
    }

    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
       // pageControlView?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
        //jalapenoPageControll.set(progress: Int(scrollView.contentOffset.x) / Int(scrollView.frame.width), animated: true)
        pageController.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
    }


    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {

        if headerImageArray[indexPath.item].isYouTubeLinkAvliable {
            UIApplication.shared.open(URL(string: headerImageArray[indexPath.item].youTubeLink ?? "")!, options: [:])
        } else {
            let storyboard = AppStoryboard.OldProductDetailPage.instance
            let detailVC = storyboard.instantiateViewController(withIdentifier: "SeeProductImagesVC") as! SeeProductImagesVC
            detailVC.productImgArr = headerImageArray
            detailVC.productname = productName ?? ""
            detailVC.hidesBottomBarWhenPushed = true
            detailVC.modalTransitionStyle = .crossDissolve
            detailVC.modalPresentationStyle = .overFullScreen
            detailVC.selectedIndexPath = indexPath
            Utils.topViewController()?.navigationController?.present(detailVC, animated: true, completion: nil)
        }
    }
}
