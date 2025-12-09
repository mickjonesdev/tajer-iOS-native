import Foundation
import UIKit
import Cosmos

enum ReviewType: Int {
    case product = 1
    case seller
    case shipping
    case other 
}

class ProductReviewsViewController : BaseVC {
    
    // Mark:- IBOutlet's
    @IBOutlet private weak var tableView: UITableView?
    @IBOutlet private weak var lblName: UILabel?
    @IBOutlet private weak var lblUnderLine: UILabel?
    @IBOutlet private weak var productImag: MSBImageView?
    @IBOutlet private weak var ratingView: CosmosView?
    @IBOutlet private weak var containerView: UIView?
    @IBOutlet weak var applyResetContainerView: ApplyResetButtonView!
    
    // HeaderView
    @IBOutlet private weak var lblProductName: UILabel?
    @IBOutlet private weak var lblShopName: UILabel?
    @IBOutlet private weak var productImagView: MSBImageView?
    @IBOutlet private weak var prodcuctRating: CosmosView?
    @IBOutlet weak var headerView: NavigationHeaderView!

    var reviewType:ReviewType? = .product
    var orderId: String = ""
    var productImageUrl : String?
    var productName: String?
    var shopName: String?
    var reviewReqModel = WriteReviewReqModel()
    var reviewRatingModel :ReviewRatingModel?
    var otherRatingIdsArray = [String]()
    var selectedIdsArray = [String]()
    var subCategoryModel: [SubCategoryCellVM]? = []
    var productType:String?
    // Mark:- Variable's
    lazy var viewModel : ProductReviewsViewModel = {
        return ProductReviewsViewModel(withDelegate: self)
    }()
    
    // Mark:- View_Life_Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        for i in 1...5 {
            subCategoryModel?.append(SubCategoryCellVM(title: i.toString, isSelected: false))
        }
        setupUI()
        if reviewType == .product {
            self.viewModel.getReviewDetails(opId: orderId)
        }else {
            viewModel.manager.reviewRatingModel = reviewRatingModel // Get all data in model again
            
        }
    }
    
    //MARK:- General_Method's
    private func setupUI() {
        self.viewModel.manager.writeReviewReqModel = self.reviewReqModel
        setupView()
        self.setupHeaderView()
        lblUnderLine?.backgroundColor = .appThemeNavigationColor
        if self.reviewType == ReviewType.product {
            applyResetContainerView.btnApply.setTitle("app_next".localized, for: .normal)
        } else if reviewType == ReviewType.seller {
            applyResetContainerView.btnApply.setTitle("app_next".localized, for: .normal)
            if self.productType != "1"{
                applyResetContainerView.btnApply.setTitle("app_submit".localized, for: .normal)
            }
            
        }else if reviewType == ReviewType.shipping {
            applyResetContainerView.btnApply.setTitle("app_submit".localized, for: .normal)
        }
        
        applyResetContainerView.btnReset.setTitle("app_cancel".localized, for: .normal)
        applyResetContainerView.btnApply.addTarget(self, action: #selector(btnApplyAction), for: .touchUpInside)
        applyResetContainerView.btnReset.addTarget(self, action: #selector(btnResetAction), for: .touchUpInside)
        tableView?.delegate = self
        tableView?.dataSource = self
        tableView?.register(SubCategoriesRatingCell.nib, forCellReuseIdentifier: SubCategoriesRatingCell.identifier)
        self.tableView?.isHidden = true
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
    }
    func setupView() {
        switch reviewType {
        case .product:
            
            ratingView?.rating = 0.0
            productImagView?.sd_setImage(with: URL(string: productImageUrl ?? ""), completed: nil)
            lblProductName?.attributedText = productName?.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!)
            lblShopName?.attributedText = shopName?.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!)
            applyResetContainerView.isHidden = false
            applyResetContainerView.btnReset.isHidden = false
            applyResetContainerView.btnApply.isHidden = true
            //navigationItem.title = "app_rate_your_product".localized
            headerView.setTitleHeader(title: "app_rate_your_product")
            lblName?.attributedText = productName?.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!)
            productImag?.sd_setImage(with: URL(string: productImageUrl ?? ""), completed: nil)
            ratingView?.didFinishTouchingCosmos = { rating in
                self.viewModel.manager.writeReviewReqModel.productRating = RatingReqModel(id: self.viewModel.manager.reviewRatingModel?.selProdRating?.id?.toString ?? "", rating: Int(self.ratingView?.rating ?? 0.0))
                self.applyResetContainerView.isHidden = false
                self.applyResetContainerView.btnApply.isHidden = true
                if isOtherRatingEnabled {
                    if (self.viewModel.manager.reviewRatingModel?.otherRating?.count ?? 0) > 0{
                        self.prodcuctRating?.isUserInteractionEnabled = false
                        self.prodcuctRating?.rating = self.ratingView?.rating ?? 0.0
                        self.tableView?.bringSubviewToFront(self.containerView!)
                        self.tableView?.isHidden = false
                        self.containerView?.layoutIfNeeded()
                        self.view?.layoutIfNeeded()
                    }else{
                        self.applyResetContainerView.btnApply.isHidden = false
                    }
                    
                } else {
                    self.applyResetContainerView.btnApply.isHidden = false
                }
            }
            
        case .seller:
            if isSellerRatingEnabled {
                ratingView?.rating = 0
                applyResetContainerView.isHidden = true
                 productImag?.image = UIImage.init(named: "ic_shop_graphics")
                //navigationItem.title = "app_rate_your_seller".localized
                headerView.setTitleHeader(title: "app_rate_your_seller")
                lblName?.attributedText = "app_rate_your_experience".localized.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!)
                ratingView?.didFinishTouchingCosmos = { [self] rating in
                    self.viewModel.manager.writeReviewReqModel.sellerRating = RatingReqModel(id: self.viewModel.manager.reviewRatingModel?.shopRating?.id?.toString ?? "", rating: Int(self.ratingView?.rating ?? 0.0))
                    self.applyResetContainerView.isHidden = false
                }
            }
        
        case .shipping:
            if isShippingRatingEnabled {
                ratingView?.rating = 0
                applyResetContainerView.isHidden = true
                 productImag?.image = UIImage.init(named: "ic_delivery_truck")
                //navigationItem.title = "app_rate_your_delivery".localized
                headerView.setTitleHeader(title: "app_rate_your_delivery")
                lblName?.attributedText = "app_rate_your_delivery_by".localized.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!)
                ratingView?.didFinishTouchingCosmos = { rating in
                    self.viewModel.manager.writeReviewReqModel.shippingRating = RatingReqModel(id: self.viewModel.manager.reviewRatingModel?.deliveryRating?.id?.toString ?? "", rating: Int(self.ratingView?.rating ?? 0.0))
                    self.applyResetContainerView.isHidden = false
                }
            }
        
        default:
            break
        }
    }
    
    func refreshView() {
        self.setupView()
        self.tableView?.reloadData()
    }
    
    private func openShippingRatingView() {
        let storyboard = AppStoryboard.OrderDetails.instance
        let reviewVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: ProductReviewsViewController.self)) as!  ProductReviewsViewController
        reviewVC.reviewRatingModel =  viewModel.manager.reviewRatingModel
        reviewVC.reviewReqModel =  self.viewModel.manager.writeReviewReqModel
        reviewVC.reviewType = .shipping
        reviewVC.productType = self.productType
        reviewVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(reviewVC, animated: true)
    }
    
    private func openRatingView() {
        if self.reviewType == ReviewType.product {
            let storyboard = AppStoryboard.OrderDetails.instance
            let reviewVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: WriteReviewViewController.self)) as!  WriteReviewViewController
            reviewVC.reviewReqModel =  self.viewModel.manager.writeReviewReqModel
            reviewVC.reviewRatingModel = viewModel.manager.reviewRatingModel
            reviewVC.productRating = self.ratingView?.rating.toString
            reviewVC.orderId = self.orderId
            self.navigationController?.pushViewController(reviewVC, animated: true)
        } else if reviewType == ReviewType.seller {
            if self.productType != "1"{
                self.viewModel.submitReviewForm()
            }else{
                openShippingRatingView()
            }
        }else if reviewType == ReviewType.shipping {
            self.viewModel.submitReviewForm()
        }
    }
    
    //MARK:- IBAction's
    @objc func btnApplyAction(_ sender: Any) {
        openRatingView()
     }
    
    @objc func btnResetAction(_ sender: Any) {
        //if self.reviewType == ReviewType.product {
            self.navigationController?.popViewController(animated: true)
       // } else {
       //     openRatingView()
        //}
     }
}

// Mark:- UITableViewDelegate's
extension ProductReviewsViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

// Mark:- UITableViewDataSource's
extension ProductReviewsViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.subCategoryModel?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: SubCategoriesRatingCell.identifier, for: indexPath) as? SubCategoriesRatingCell else { return UITableViewCell()}
        cell.delegate = self
        //cell.subCategoryModel = self.subCategoryModel
        cell.rateSubCategoryVM = viewModel.subCategoryModel?[indexPath.row]
        otherRatingIdsArray.append(viewModel.subCategoryModel?[indexPath.row].id?.toString ?? "")
        print(otherRatingIdsArray)
        return cell
    }
}

// Mark:- ProductReviewsViewModelDelegate's
extension ProductReviewsViewController: ProductReviewsViewModelDelegate {
    func getReviewDetails(_ viewModel: ProductReviewsViewModel, didRequestSuccessfully message: String) {
        Utils.hideLoading()
        self.refreshView()
    }
    
    func getReviewDetails(_ viewModel: ProductReviewsViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
    
    func submitReview(_manager: ProductReviewsViewModel, didSentRequestSuccessfully message: String) {
        Utils.hideLoading()
        self.showAlert(message: message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
            self.navigationController?.popToRootViewController(animated: true)
        })
    }
    
    func submitReview(_manager: ProductReviewsViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
}

extension ProductReviewsViewController: SubCategoriesRatingCellDelegate {
    
    func updateOtherRatings(id: String, Rating: Int, subCategoryModel: [SubCategoryCellVM]?) {
        if  !selectedIdsArray.contains(id){
            selectedIdsArray.append(id)
            
        }
        if selectedIdsArray.count == (self.viewModel.manager.reviewRatingModel?.otherRating?.count ?? 0){
            self.applyResetContainerView.btnApply.isHidden = false
        }else{
            self.applyResetContainerView.btnApply.isHidden = true
        }
        
//        for user in otherRatingIdsArray {
//            if selectedIdsArray.contains(where: { $0 == user } ) {
//
//            } else {
//                self.applyResetContainerView.btnApply.isHidden = true
//            }
//        }
        if let indexId = viewModel.subCategoryModel?.firstIndex(where: {$0.id == id }){
            viewModel.subCategoryModel?[indexId].isSelected = true
        }
        if viewModel.manager.writeReviewReqModel.otherRatings.contains(where: { $0.id == id }){
            if let indexId = viewModel.manager.writeReviewReqModel.otherRatings.firstIndex(where: {$0.id == id }){
                viewModel.manager.writeReviewReqModel.otherRatings[indexId].rating = Rating
            }
        }else{
            viewModel.manager.writeReviewReqModel.otherRatings.append(RatingReqModel.init(id: id, rating: Rating))
        }
        self.subCategoryModel = subCategoryModel
        
        //self.tableView?.reloadData()
    }
}
extension ProductReviewsViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
