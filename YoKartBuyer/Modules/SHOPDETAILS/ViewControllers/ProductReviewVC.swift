import UIKit
import Cosmos

enum ReviewSectionnType: Int, CaseIterable {
    case overallRating
    case userRating
}

class ProductReviewVC: BaseVC {

     weak var scrolDelegate: ContainerScrollingDelegate?
     var previousContantOffset = CGPoint()
    
    @IBOutlet weak var headerContaierView: MSBView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblOriginalPrice: UILabel!
    @IBOutlet weak var lblDiscount: UILabel!
    @IBOutlet weak var lblCurrentPrice: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var ratingView: CosmosView!
    @IBOutlet weak var priceStackView: UIStackView!
    @IBOutlet weak var priceStackViewHeight: NSLayoutConstraint!
    @IBOutlet weak var headerContaierViewHeightAnchor: NSLayoutConstraint!
    
    @IBOutlet weak var reviewTblView: UITableView!
    var shopId = Int()
    var productId = Int()
    var isSeeProductReview = false
    var dataModel: WishListProductsModel?
    var currency = ""
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        if isSeeProductReview == true {
            title = "app_review".localized
            productReviewAPI()
        } else {
             reviewShopApi()
         }
    }
    
    private func setupUI() {
        view.backgroundColor = .emptyViewBgColor
        self.ratingView.isHidden = true
        imgView?.sd_setImage(with: URL(string: dataModel?.product_image_url ?? ""), placeholderImage: UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
        lblTitle.attributedText = dataModel?.product_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        let discountPrice = getFormattedPrice(cost: dataModel?.theprice ?? "")
        lblCurrentPrice.attributedText = (discountPrice).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        if let discount = dataModel?.discount?.emptyIsNIL {
            lblDiscount.attributedText = discount.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
            let finalPrice = getFormattedPrice(cost: "\(dataModel?.selprod_price ?? "")" )
            lblOriginalPrice.attributedText = "\(currency)\(finalPrice)".toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.lightGray)
        } else {
            lblDiscount.text = ""
            lblOriginalPrice.text = ""
        }
        ratingView.rating = Double(dataModel?.prod_rating?.toFloat ?? 0.0)
        headerContaierView.addBorder(side: .bottom, color: .gray, width: 0.5)
        self.reviewTblView.register(ReviewHeaderView.nib, forCellReuseIdentifier: ReviewHeaderView.identifier)
        self.reviewTblView.register(ProductReviewCell.nib, forCellReuseIdentifier: ProductReviewCell.identifier)
        self.reviewTblView.register(SubCategoryRatingTableCell.nib, forCellReuseIdentifier: SubCategoryRatingTableCell.identifier)
        
        if dataModel?.totReviews == "0" {
            self.headerContaierView.isHidden = true
            self.headerContaierViewHeightAnchor.constant = 0
            Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: -150)
        }
     }
}

//MARK:- Tableview Methods

extension ProductReviewVC : UITableViewDelegate,UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return ReviewSectionnType.allCases.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let section = ReviewSectionnType.init(rawValue: section)
        switch section {
        case .overallRating:
            return dataModel?.reviews?.ratingAspects?.count ?? 0
        case .userRating:
            return viewModel.shopReviewList?.reviewsList?.count ?? 0
        default:
            return 0
        }
    }
        
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let sectionType = ReviewSectionnType.init(rawValue: indexPath.section)
        switch sectionType {
        case .overallRating:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: SubCategoryRatingTableCell.identifier, for: indexPath) as? SubCategoryRatingTableCell else {return UITableViewCell() }
            let model = dataModel?.reviews?.ratingAspects?.map({RatingAspectsCellVM(model: $0)}) ?? []
            cell.setModelData = model[indexPath.row]
            cell.ratingView.addDashedBorder(color: .gray)
            return cell
            
        default:
            let cell = tableView.dequeueReusableCell(withIdentifier: ProductReviewCell.identifier, for: indexPath) as! ProductReviewCell
            cell.selectionStyle = .none
            cell.frame = tableView.bounds
            cell.layoutIfNeeded()
            if let model = viewModel.shopReviewList?.reviewsList?[indexPath.row] {
                cell.setCellData(reviewData: model)
            }
            cell.helpfulbtn.tag = indexPath.row + 5000
            cell.helpfulbtn.addTarget(self, action: #selector(self.helpfulButtonAction(_:)), for: .touchUpInside)
            cell.nothelpfulBtn.tag = indexPath.row + 6000
            cell.nothelpfulBtn.addTarget(self, action: #selector(self.nothelpfulButtonAction(_:)), for: .touchUpInside)
            cell.collectionViewHeightAnchor.constant = cell.ratingCollectionView.collectionViewLayout.collectionViewContentSize.height
            
            return cell
        }
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let section = ReviewSectionnType.init(rawValue: section)
        switch section {
        case .overallRating:
            guard let headerCell = tableView.dequeueReusableCell(withIdentifier: ReviewHeaderView.identifier) as? ReviewHeaderView else { return UIView()}
            let attributedText = NSMutableAttributedString(string: dataModel?.prod_rating ?? "", attributes: [NSAttributedString.Key.font: UIFont.appFont(.NunitoSansExtraBold, size: 48.0)!, NSAttributedString.Key.foregroundColor: UIColor.orangeRatingColor])
            attributedText.append(NSAttributedString(string: "/5", attributes: [NSAttributedString.Key.font: UIFont.appFont(.NunitoSansBold, size: 20)!, NSAttributedString.Key.foregroundColor: UIColor.black.withAlphaComponent(0.5)]))
            headerCell.lblOverAllRating.attributedText = attributedText
            headerCell.lblTotalRatings.attributedText = "\(dataModel?.totReviews ?? "") \("app_review".localized)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(UIColor.black.withAlphaComponent(0.5))
            headerCell.ratingView.rating = Double(dataModel?.prod_rating?.toFloat ?? 0.0)
            return headerCell
            
        default:
            return UIView()
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        let sectionType = ReviewSectionnType.init(rawValue: section)
        switch sectionType {
        case .overallRating:
            return 80
        default:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        let height: CGFloat = section == 0 ? 10 : 0
        return height
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let footerView = UIView(frame: CGRect(x: 0, y: 0, width: tableView.frame.size.width, height: 10))
          footerView.backgroundColor = UIColor.systemGroupedBackground
          return footerView
    }
    
    
    //pushing up
    func tableView(_ tableView: UITableView, didEndDisplayingHeaderView view: UIView, forSection section: Int) {
        if section == 0 {
            self.priceStackView.isHidden = true
            self.ratingView.isHidden = false
            self.priceStackViewHeight.constant = 0
        }
    }
    
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        if section == 0 {
            self.priceStackView.isHidden = false
            self.ratingView.isHidden = true
            self.priceStackViewHeight.constant = 25
        }
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        let isScrollingDown = scrollView.panGestureRecognizer.translation(in: scrollView.superview).y > 0
        if previousContantOffset.y <= 0 && isScrollingDown {
            scrolDelegate?.containerStartBouncingOnTop(scrollView: scrollView)
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let diff = scrollView.contentOffset.y - previousContantOffset.y
        previousContantOffset.y = scrollView.contentOffset.y
        self.scrolDelegate?.containerScrollViewDidScroll(withHorizontalDifference: diff, scrollView: scrollView)
    }
    
    //MARK- Tableview Button Actions
    @objc func helpfulButtonAction(_ sender : UIButton){
        if UserDeafultData.loginToken == nil {
           currentViewController?.showToast(withMessage: "app_please_signin_for_more_options".localized)
            return
        }
        let index = sender.tag - 5000
        let reviewData = viewModel.shopReviewList?.reviewsList?[index]
        reviewHelpfulApi(isHelpful : 1,reviewID : (reviewData?.spreview_id?.toInt)!)
       
    }
    
    @objc func nothelpfulButtonAction(_ sender : UIButton){
        if UserDeafultData.loginToken == nil {
            currentViewController?.showToast(withMessage: "app_please_signin_for_more_options".localized)
            return
        }
        let index = sender.tag - 6000
         let reviewData = viewModel.shopReviewList?.reviewsList?[index]
        reviewHelpfulApi(isHelpful : 0,reviewID : (reviewData?.spreview_id?.toInt)!)
    }
  
}



//MARK:- API MEthods

extension ProductReviewVC {
    func reviewShopApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.shopReviewList(shop_user_id : 4,shop_id : shopId,page : 1,orderBy : "most_recent",pageSize : 10){  [weak self] (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            guard let `self` = self else { return }
            if error == nil{
                if success{
                    self.reviewTblView.reloadData()
                    if self.viewModel.shopReviewList?.reviewsList?.count == 0 {
                        //Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "no_data_found".localized)
                        Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "no_data_found".localized, middleConstant: 0)
                        //constant = -150
                     } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                   // Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "no_data_found".localized)
                    Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: -150)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func reviewHelpfulApi(isHelpful : Int,reviewID : Int){
        Utils.showLoading(forTargetVC: self)
        viewModel.reviewHelpful(reviewId : reviewID,isHelpful : isHelpful){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    if self.isSeeProductReview == true {
                        self.productReviewAPI()
                    } else {
                       self.reviewShopApi()
                    }
                } else {
                    self.showAlert(message: message)
                } 
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func productReviewAPI() {
        Utils.showLoading(forTargetVC: self)
        viewModel.productReview(selprod_id: productId, page: 0) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.headerContaierView.isHidden = false
                    self.headerContaierViewHeightAnchor.constant = 120
                   Utils.removeEmptyIndicationView(inView: self.view)
                     self.reviewTblView.reloadData()
                } else {
                    self.headerContaierView.isHidden = true
                    self.headerContaierViewHeightAnchor.constant = 0
                    Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: -50)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    
}
