import UIKit
import Cosmos

class ProductReviewCell: UITableViewCell {
    
    // Mark: IBOutlet's
    @IBOutlet weak var usernameTxt: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var messageTxt: UILabel!
    @IBOutlet weak var helpfulbtn: UIButton!
    @IBOutlet weak var nothelpfulBtn: UIButton!
 
    @IBOutlet weak var likeImg: UIImageView!
    @IBOutlet weak var helpfulLbl: UILabel!
    @IBOutlet weak var unlikeImg: UIImageView!
    @IBOutlet weak var nothelpfulLbl: UILabel!
    
    @IBOutlet weak var vwProdRatingHeight: NSLayoutConstraint!
    @IBOutlet weak var userImage: UIImageView!
    @IBOutlet weak var reviewImg1: MSBImageView!
    @IBOutlet weak var reviewImg2: MSBImageView!
    @IBOutlet weak var ratingCollectionView: UICollectionView!
    @IBOutlet weak var collectionViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var btnShowReviewImages: UIButton!
    @IBOutlet weak var footerView: UIView!
    
    @IBOutlet weak var vwRatingPost: CosmosView!
    @IBOutlet weak var lblReviewPosted: UILabel!
    var ratingModel: [RatingAspectsCellVM]?
    var reviewData: ReviewsList?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setUpCell()
    }
    
    func setUpCell() {
        btnShowReviewImages.layer.cornerRadius = 10.0
        btnShowReviewImages.clipsToBounds = true
        footerView.backgroundColor = UIColor.systemGroupedBackground
        ratingCollectionView.delegate = self
        ratingCollectionView.dataSource = self
        ratingCollectionView.register(SubCategoryRatingCollectionCell.nib, forCellWithReuseIdentifier: SubCategoryRatingCollectionCell.identifier)
    }
    
    func setCellData(reviewData: ReviewsList) {
        self.reviewData = reviewData
        userImage.sd_setImage(with: URL(string: reviewData.user_image ?? ""), placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
        let postedDate = reviewData.spreview_posted_on?.components(separatedBy: " ")
        lblDate.attributedText = postedDate?[0].toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!)
        usernameTxt.text = reviewData.user_name
        lblReviewPosted.text = reviewData.spreview_title
        
        let rating = String(format:"%.1f", Double(reviewData.prod_rating ?? "0.0")!)
        if rating == "0.0"{
            vwRatingPost.isHidden = true
            vwProdRatingHeight.constant = 0
        } else {
            vwRatingPost.isHidden = false
            vwProdRatingHeight.constant = 16
            vwRatingPost.rating = Double(rating.toFloat ?? 0.0)
        }
        
        
        messageTxt.text = reviewData.spreview_description
        helpfulLbl.text = reviewData.helpful ?? "0"
        nothelpfulLbl.text = reviewData.notHelpful ?? "0"
        
        
//        if reviewData.sprh_helpful?.toInt == 1 {
//
//            likeImg.image = UIImage(named: "like_icon")
//            unlikeImg.image = UIImage(named: "unlike_icon")
//        } else if reviewData.sprh_helpful?.toInt == 0 {
//            likeImg.image = UIImage(named: "like_Light")
//            unlikeImg.image = UIImage(named: "un_Like_Color")
//
//        } else {
//            likeImg.image = UIImage(named: "like_Light")
//            unlikeImg.image = UIImage(named: "unlike_icon")
//        }
        
        likeImg.image = UIImage(named: "like_icon")?.withRenderingMode(.alwaysTemplate)
        likeImg.tintColor = .greemTranstationColor
        unlikeImg.image = UIImage(named: "un_Like_Color")?.withRenderingMode(.alwaysTemplate)
        unlikeImg.tintColor = .greemTranstationColor
        if reviewData.helpful?.toInt == 0{
            likeImg.image = UIImage(named: "like_icon")?.withRenderingMode(.alwaysTemplate)
            likeImg.tintColor = .lightGray
        }
        if reviewData.notHelpful?.toInt == 0{
            unlikeImg.image = UIImage(named: "un_Like_Color")?.withRenderingMode(.alwaysTemplate)
            unlikeImg.tintColor = .lightGray
        }
        
        
        self.btnShowReviewImages.backgroundColor = UIColor.black.withAlphaComponent(0.95)
        
        // Set subcategory data 
        let model = reviewData.ratingAspects?.map({RatingAspectsCellVM(model: $0)}) ?? []
        ratingModel = model
        ratingCollectionView.reloadData()
        
        if (reviewData.images?.count ?? 0) > 0 {
            self.btnShowReviewImages.isHidden = false
            self.reviewImg1.isHidden = false
            if (reviewData.images?.count ?? 0) == 1 {
                self.reviewImg1.sd_setImage(with: URL(string: reviewData.images?.first?.imageUrl ?? ""), placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
                self.reviewImg2.isHidden = true
            }else if (reviewData.images?.count ?? 0) > 1 {
                self.reviewImg1.sd_setImage(with: URL(string: reviewData.images?[0].imageUrl ?? ""), placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
                self.reviewImg2.sd_setImage(with: URL(string: reviewData.images?[1].imageUrl ?? ""), placeholderImage:  UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
                self.reviewImg2.isHidden = false
            }
            self.btnShowReviewImages.setAttributedTitle("+\(reviewData.images?.count ?? 0)".toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansBold, size: 20.0)!), for: .normal)
        }else {
            self.reviewImg1.isHidden = true
            self.reviewImg2.isHidden = true
            self.btnShowReviewImages.isHidden = true
        }
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    // Mark: - IBAction
    @IBAction func btnShowImagesAction(_ sender: UIButton) {
        let storyboard = AppStoryboard.OldProductDetailPage.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: String(describing: SeeProductImagesVC.self)) as! SeeProductImagesVC
        detailVC.isComingFromReview = true
        detailVC.reviewImages = reviewData?.images ?? []
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.modalTransitionStyle = .crossDissolve
        detailVC.modalPresentationStyle = .overFullScreen
        Utils.topViewController()?.present(detailVC, animated: true, completion: nil)
    }
}

extension ProductReviewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cell = Bundle.main.loadNibNamed(SubCategoryRatingCollectionCell.identifier, owner: self, options: nil)?.first as! SubCategoryRatingCollectionCell
        return size(for: indexPath, cell: cell)
    }
    
    private func size(for indexPath: IndexPath, cell: SubCategoryRatingCollectionCell) -> CGSize {
        cell.setModelData = ratingModel?[indexPath.item]
        cell.setNeedsLayout()
        cell.layoutIfNeeded()
        let height =  (cell.ratingView.lblReviewTitle.text?.toAttributedString().height(withConstrainedWidth: self.ratingCollectionView.frame.width))! + 20
        let width =  (cell.ratingView.lblReviewTitle.text?.toAttributedString().width(withConstrainedHeight: self.ratingCollectionView.frame.height))! + 70.0
        let targetSize = CGSize(width: width, height: height)
        let size = cell.contentView.systemLayoutSizeFitting(targetSize, withHorizontalFittingPriority: .defaultHigh, verticalFittingPriority: .fittingSizeLevel)
        return size
    }
}

//MARK:- Collection View DataSource Method

extension ProductReviewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ratingModel?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: SubCategoryRatingCollectionCell.identifier, for: indexPath) as! SubCategoryRatingCollectionCell
        cell.setModelData = ratingModel?[indexPath.item]
        cell.ratingView.clipsToBounds = true
        cell.ratingView.layer.borderWidth = 0.5
        cell.ratingView.layer.borderColor = UIColor.gray.cgColor
        cell.ratingView.layer.cornerRadius = 10.0
        cell.ratingView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner, .layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        return cell
    }
}
