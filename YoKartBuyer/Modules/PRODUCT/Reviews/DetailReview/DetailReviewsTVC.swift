//
//  DetailReviewsTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 21/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class DetailReviewsTVC: UITableViewCell {

    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var imgCollectionView: UICollectionView!
    @IBOutlet weak var viewCollections: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var lblDislike: UILabel!
    @IBOutlet weak var lblLike: UILabel!
    @IBOutlet weak var imgDislike: UIImageView!
    @IBOutlet weak var imgLike: UIImageView!
    @IBOutlet weak var lblHelpFull: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblDetailMessage: UILabel!
    @IBOutlet weak var lblSummery: UILabel!
    @IBOutlet weak var lblDate: UILabel!
   // @IBOutlet weak var imgStar: UIImageView!
    @IBOutlet weak var lblRating: UILabel!
    
    @IBOutlet weak var layoutHeightMultipleCollection: NSLayoutConstraint!
    var reviewsList :ReviewsList?
    let colorGray = hexStringToUIColor(hex: "#484848")
    var isHiddenImages:Bool?
    var isHelpfulComplitionHandler:((_ isHelpFul:Int,_ reviewId:Int)->Void)?
    private var MAX_ITEM_COUNT_IMAGES = 4
    override func awakeFromNib() {
        super.awakeFromNib()
        self.registerCells()
        // Initialization code
    }

    func setUpView(reviewsList:ReviewsList?,isHiddenImages:Bool){
        self.reviewsList = reviewsList
        self.viewCollections.isHidden = isHiddenImages
        self.isHiddenImages = isHiddenImages
        if (reviewsList?.images?.count ?? 0) < 1{
            self.viewCollections.isHidden = true
        }
        lblRating.attributedText = "\(reviewsList?.user_name ?? "")".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        let dateFormat = dateFormate(date: reviewsList?.spreview_posted_on ?? "")
        lblDate.attributedText = dateFormat.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(colorGray)
        lblSummery.attributedText = (reviewsList?.spreview_title ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblDetailMessage.attributedText = (reviewsList?.spreview_description ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(colorGray)
        //lblName.attributedText = "Pankaj Khanna".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblHelpFull.attributedText = "app_helpful".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        lblLike.attributedText = (reviewsList?.helpful ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        lblDislike.attributedText = (reviewsList?.notHelpful ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor)
        imgLike.image = UIImage(named: "hand-thumbs-up")//?.withRenderingMode(.alwaysTemplate)
        imgDislike.image = UIImage(named: "hand-thumbs-down")//?.withRenderingMode(.alwaysTemplate)
        var collectionHeight:CGFloat = 0
        self.layoutHeightMultipleCollection.constant = 0
        if let count = reviewsList?.ratingAspects?.count{
            if count % 2 == 0{
                collectionHeight = CGFloat((count/2)*30)
            }else{
                let estimateCount = count+1
                collectionHeight = CGFloat((estimateCount/2)*30)
            }
        }
        self.layoutHeightMultipleCollection.constant = collectionHeight
        self.registerCells()
    }
    func registerCells(){
        collectionView.register(MultipleRatingCollectionViewCell.nib, forCellWithReuseIdentifier: MultipleRatingCollectionViewCell.identifier)
        collectionView.dataSource = self
        collectionView.delegate = self
        self.collectionView.reloadData()
        
        imgCollectionView.register(ReviewsWithImageCVC.nib, forCellWithReuseIdentifier: ReviewsWithImageCVC.identifier)
        imgCollectionView.dataSource = self
        imgCollectionView.delegate = self
        imgCollectionView.reloadData()
       
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    func dateFormate(date:String)->String{
        let dateFormater = DateFormatter()
        dateFormater.dateFormat = "yyyy-MM-dd HH:ss:mm"
        let dateWithOrgFormate  = dateFormater.date(from: date)
        dateFormater.dateFormat = "dd MMM yyyy"
        let dateWithNewFormat = dateFormater.string(from: dateWithOrgFormate ?? Date())
        return dateWithNewFormat
    }
    
    @IBAction func actionLike(_ sender: Any) {
        
        self.isHelpfulComplitionHandler?(1, Int(self.reviewsList?.spreview_id ?? "0")!)
    }
    
    @IBAction func actionDislike(_ sender: Any) {
        self.isHelpfulComplitionHandler?(0,Int(self.reviewsList?.spreview_id ?? "0")!)
    }
    
}
extension DetailReviewsTVC:UICollectionViewDelegate{
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView != self.collectionView{
            let storyboard = AppStoryboard.OldProductDetailPage.instance
            let detailVC = storyboard.instantiateViewController(withIdentifier: "SeeProductImagesVC") as! SeeProductImagesVC
            detailVC.reviewImages = reviewsList?.images ?? []
            detailVC.productname = ""
            detailVC.isComingFromReview = true
            detailVC.hidesBottomBarWhenPushed = true
            detailVC.modalTransitionStyle = .crossDissolve
            detailVC.modalPresentationStyle = .overFullScreen
            Utils.topViewController()?.navigationController?.present(detailVC, animated: true, completion: nil)
        }
    }
}
extension DetailReviewsTVC:UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == self.collectionView{
            return reviewsList?.ratingAspects?.count ?? 0
        }else{
            if (reviewsList?.images?.count ?? 0) > MAX_ITEM_COUNT_IMAGES {
                return MAX_ITEM_COUNT_IMAGES
            }
            return reviewsList?.images?.count ?? 0
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == self.collectionView{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: MultipleRatingCollectionViewCell.identifier, for: indexPath)as!MultipleRatingCollectionViewCell
            cell.didSetRatingAspect(ratingAspects: reviewsList?.ratingAspects?[indexPath.item])
            return cell
        }else{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ReviewsWithImageCVC.identifier, for: indexPath) as! ReviewsWithImageCVC
            cell.viewOverlay.isHidden = true
            cell.imgView.layer.cornerRadius = 10
            cell.imgView.clipsToBounds = true
            cell.viewOverlay.layer.cornerRadius = 10
            cell.imgView.layer.borderWidth = 1
            cell.imgView.layer.borderColor = UIColor.gray.cgColor
            if indexPath.item == 3{
                cell.viewOverlay.isHidden = false
            }
            if let imageUrl = URL(string: reviewsList?.images?[indexPath.item].largeImageUrl ?? "") {
                cell.imgView.sd_setImage(with: imageUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
            return cell
        }
    }
    
}
extension DetailReviewsTVC:UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == self.collectionView{
            return CGSize(width: self.collectionView.frame.width/2, height: 30)
        }else{
            return CGSize(width:(self.imgCollectionView.frame.width-40)/4, height: self.imgCollectionView.frame.height)
        }
        
    }
}
