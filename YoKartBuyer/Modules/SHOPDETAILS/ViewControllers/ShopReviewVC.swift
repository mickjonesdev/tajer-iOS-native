
import UIKit

class ShopReviewVC: BaseVC {

     weak var scrolDelegate: ContainerScrollingDelegate?
     var previousContantOffset = CGPoint()
    
    @IBOutlet weak var reviewTblView: UITableView!
    var shopId = Int()
    var productId = Int()
    var isSeeProductReview = false
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.reviewTblView.register(ProductReviewCell.nib, forCellReuseIdentifier: ProductReviewCell.identifier)
        if isSeeProductReview == true {
            title = "app_review".localized
            productReviewAPI()
        } else {
             reviewShopApi()
         }
    }
}

//MARK:- Tableview Methods
extension ShopReviewVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.shopReviewList?.reviewsList?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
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
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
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

extension ShopReviewVC {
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
                       // Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "no_data_found".localized, middleConstant: 0)
                        
                        Utils.addEmptyWithImageIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized,emptyImageView:  UIImage(named: "ic_review_empty")!, middleConstant: -150 )
                        
                        
                        //constant = -150
                     } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                   // Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "no_data_found".localized)
                   // Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: -150)
                    
                    Utils.addEmptyWithImageIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized,emptyImageView:  UIImage(named: "ic_review_empty")!, middleConstant: -150 )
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
                   Utils.removeEmptyIndicationView(inView: self.view)
                     self.reviewTblView.reloadData()
                } else {
                    Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: 0)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    
}

