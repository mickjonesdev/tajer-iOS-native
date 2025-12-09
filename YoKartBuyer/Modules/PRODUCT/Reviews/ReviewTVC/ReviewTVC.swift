//
//  ReviewTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 22/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ReviewTVC: UITableViewCell {

    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var btnViewAll: UIButton!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var lblReviewWithImage: UILabel!
    @IBOutlet weak var customerReviewView: CustomerReviewsView!
    
    @IBOutlet weak var viewReviewWithImage: UIView!
    @IBOutlet weak var viewDetailedRatings: UIView!
    @IBOutlet weak var layOutHeightBtn: NSLayoutConstraint!
    var reviewDataDict:ReviewData?
    var reviewImagesListArr :[ReviewImages] = []
    var productID:String?
    var isHelpfulComplitionHandler:((_ isHelpFul:Int,_ reviewId:Int)->Void)?
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    private var MAX_ITEM_COUNT = 3
    private var MAX_ITEM_COUNT_IMAGES = 4
    override func awakeFromNib() {
        super.awakeFromNib()
        self.registerCells()
        self.setUpView()
        self.tblView.removeAllSpace()
        // Initialization code
    }
    func setUpView(){
        self.selectionStyle = .none
        self.lblReviewWithImage.attributedText = "app_review_with_image".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        btnViewAll.setAttributedTitle("app_view_all_reviews".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor), for: .normal)
        btnViewAll.layer.cornerRadius = 5
        btnViewAll.layer.borderColor = UIColor.textBlackColor.cgColor
        btnViewAll.layer.borderWidth = 1
        
        
    }
    func registerCells(){
        collectionView.register(ReviewsWithImageCVC.nib, forCellWithReuseIdentifier: ReviewsWithImageCVC.identifier)
        tblView.register(DetailReviewsTVC.nib, forCellReuseIdentifier: DetailReviewsTVC.identifier)
        collectionView.dataSource = self
        collectionView.delegate = self
        tblView.dataSource = self
        tblView.delegate = self
    }
    
    func setupViewForReview(reviewData: ReviewData?,reviewImagesListArr:[ReviewImages]?,productId:String) {
        self.productID = productId
        self.reviewImagesListArr = reviewImagesListArr ?? []
        reviewDataDict = reviewData
        customerReviewView.reviewDataDict = reviewData
        customerReviewView.setUpView(reviewDataDict: reviewData)
        self.viewDetailedRatings.isHidden = (reviewDataDict?.withoutImagesDict?.ReviewsListArr?.count ?? 0) == 0 ? true : false
        btnViewAll.isHidden = (reviewDataDict?.withoutImagesDict?.ReviewsListArr?.count ?? 0) < 3 ? true: false
        layOutHeightBtn.constant = (reviewDataDict?.withoutImagesDict?.ReviewsListArr?.count ?? 0) < 3 ? 0: 45
        
        if (reviewDataDict?.withoutImagesDict?.ReviewsListArr?.count ?? 0) > MAX_ITEM_COUNT {
            self.tableViewHeightAnchor?.constant = CGFloat(3*400)
        }else{
            self.tableViewHeightAnchor?.constant = CGFloat((reviewDataDict?.withoutImagesDict?.ReviewsListArr?.count ?? 0)*400)
        }
        self.viewReviewWithImage.isHidden = false
        if self.reviewImagesListArr.count == 0{
            self.viewReviewWithImage.isHidden = true
        }
        self.collectionView.reloadData()
        tblView.reloadData{
            UIView.setAnimationsEnabled(false)
            self.tblView.beginUpdates()
            self.tblView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tblView.layoutSubviews()
            self.tblView.layoutIfNeeded()
            self.tableViewHeightAnchor?.constant = self.tblView.contentSize.height
            self.layoutIfNeeded()
            self.layoutSubviews()
            var heightCustomerReview = 0.0
            var heightReviewWithImage = 0.0
            var heightBtnViewMore = 0.0
            if !self.customerReviewView.isHidden{
                heightCustomerReview = 230
            }
            if !self.viewReviewWithImage.isHidden{
                heightReviewWithImage = 170
            }
            if !self.btnViewAll.isHidden{
                heightBtnViewMore = 65
            }
            
            self.updateRowHeight?(self.tblView.contentSize.height+heightCustomerReview+heightReviewWithImage+heightBtnViewMore)
        }
    }
    
    
    @IBAction func actionViewAll(_ sender: Any) {
        Utils.topViewController()?.viewReviewsWithAndWithoutImages(currentTabIndex: 1, productID: productID ?? "0")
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
}
extension ReviewTVC:UICollectionViewDelegate{
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        Utils.topViewController()?.viewReviewsWithAndWithoutImages(currentTabIndex: 0, productID: productID ?? "0")
    }
}
extension ReviewTVC:UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if (reviewImagesListArr.count) > MAX_ITEM_COUNT_IMAGES {
            return MAX_ITEM_COUNT_IMAGES
        }
        return reviewImagesListArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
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
        if let imageUrl = URL(string: reviewImagesListArr[indexPath.item].largeImageUrl ?? "") {
            cell.imgView.sd_setImage(with: imageUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
}
extension ReviewTVC:UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width:(self.collectionView.frame.width-40)/4, height: self.collectionView.frame.height)
    }
}
extension ReviewTVC:UITableViewDelegate{
    
}
extension ReviewTVC:UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if (reviewDataDict?.withoutImagesDict?.ReviewsListArr?.count ?? 0) > MAX_ITEM_COUNT {
            return MAX_ITEM_COUNT
        }
        return reviewDataDict?.withoutImagesDict?.ReviewsListArr?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: DetailReviewsTVC.identifier)as!DetailReviewsTVC
        cell.selectionStyle = .none
        cell.setUpView(reviewsList: reviewDataDict?.withoutImagesDict?.ReviewsListArr?[indexPath.row], isHiddenImages: true)
        cell.isHelpfulComplitionHandler = { [unowned self] isHelpFul,reviewId in
            self.isHelpfulComplitionHandler?(isHelpFul,reviewId)
        }
        return cell
    }
    
}
