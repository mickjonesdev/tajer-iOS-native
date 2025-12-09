//
//  ReviewsWithAndWithoutImagesViewController.swift
//  YoKartBuyer
//
//  Created by iOS on 10/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit
import CarbonKit

class ReviewsWithAndWithoutImagesViewController: BaseVC {
    @IBOutlet weak var headerView: NavigationHeaderView!
    
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewBar: UIView!
    
    @IBOutlet weak var lblViewBar0: UILabel!
    @IBOutlet weak var viewBarBottomView0: UIView!
    
    
    @IBOutlet weak var lblViewBar1: UILabel!
    @IBOutlet weak var viewBarBottomView1: UIView!
    var currentTabIndex = 0
    var productID = ""
    var isHiddenImages:Bool?
    lazy var reviewViewModel = ReviewWithImageViewModel()
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    private var isLoadingList : Bool = false
    var pageCount = 1
    var pageCountWithImage = 1
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupView()
        // Do any additional setup after loading the view.
    }
    func setupView(){
        //self.reviewViewModel.objReviewWithImageViewDelegate = self
        self.view.backgroundColor = .lightGrayColor
        self.setupHeaderView()
        if currentTabIndex == 0{
            self.didTapIndex0()
        }else{
            self.didTapIndex1()
        }
        self.registerCell()
    }
    func registerCell(){
        self.tblView.register(DetailReviewsTVC.nib, forCellReuseIdentifier: DetailReviewsTVC.identifier)
        self.tblView.delegate = self
        self.tblView.dataSource = self
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    @IBAction func actionSwitchTabs(_ sender: Any) {
        if let button = sender as?UIButton{
            if button.tag == 0{
                self.reviewViewModel.baseReviewDataModelWithImage = nil
                self.pageCountWithImage = 1
                self.didTapIndex0()
            }else{
                self.reviewViewModel.baseReviewDataModelWithOutImage = nil
                self.pageCount = 1
                self.didTapIndex1()
            }
        }
    }
    func didGetDataFromReviewsWithImages(){
        Utils.showLoading(forTargetVC: self)
        reviewViewModel.getDetailWithImages(selprod_id: productID, withImage: "1", withoutImage: "0", page: "\(self.pageCountWithImage)") { bool, value, error in
            DispatchQueue.main.async {
                Utils.hideLoading()
                self.tblView.reloadData()
            }
        }
    }
    func didGetDataFromReviewsWithOutImages(){
        Utils.showLoading(forTargetVC: self)
        reviewViewModel.getDetailWithImages(selprod_id: productID, withImage: "0", withoutImage: "1", page: "\(self.pageCount)") { bool, value, error in
            DispatchQueue.main.async {
                Utils.hideLoading()
                self.tblView.reloadData()
            }
        }
    }
    func reviewHelpfulApi(isHelpful : Int,reviewID : Int){
        Utils.showLoading(forTargetVC: self)
        reviewViewModel.isHelpFulReview(reviewId: reviewID, isHelpful: isHelpful) { isTrue, message, error in
            DispatchQueue.main.async {
                Utils.hideLoading()
                self.tblView.reloadData()
            }
        }
    }
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
}
// MARK: - Navigation Header View Delegate
extension ReviewsWithAndWithoutImagesViewController: NavigationHeaderViewDelegate {
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_reviews")
    }
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
// MARK: - Setup Index setting
extension ReviewsWithAndWithoutImagesViewController{
    func didTapIndex0(){
        self.lblViewBar0.attributedText = "app_review_with_images".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        self.viewBarBottomView0.backgroundColor = .textBlackColor
        self.viewBarBottomView0.isHidden = false
        
        self.lblViewBar1.attributedText = "app_reviews".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.lightGray)
        self.viewBarBottomView1.isHidden = true
        self.isHiddenImages = false
        self.didGetDataFromReviewsWithImages()
    }
    func didTapIndex1(){
        self.lblViewBar0.attributedText = "app_review_with_images".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.lightGray)
        self.viewBarBottomView0.isHidden = true
        
        self.lblViewBar1.attributedText = "app_reviews".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        self.viewBarBottomView1.isHidden = false
        self.viewBarBottomView1.backgroundColor = .textBlackColor
        self.isHiddenImages = true
        self.didGetDataFromReviewsWithOutImages()
    }
}
extension ReviewsWithAndWithoutImagesViewController:UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
extension ReviewsWithAndWithoutImagesViewController:UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if self.isHiddenImages ?? true{
            return self.reviewViewModel.baseReviewDataModelWithOutImage?.data?.reviewsList?.count ?? 0
        }else{
            return self.reviewViewModel.baseReviewDataModelWithImage?.data?.reviewsList?.count ?? 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: DetailReviewsTVC.identifier)as!DetailReviewsTVC
        cell.selectionStyle = .none
        cell.contentView.backgroundColor = .clear
        cell.viewBack.backgroundColor = .clear
        if self.isHiddenImages ?? true{
            cell.setUpView(reviewsList: self.reviewViewModel.baseReviewDataModelWithOutImage?.data?.reviewsList?[indexPath.row], isHiddenImages: self.isHiddenImages ?? true)
        }else{
            cell.setUpView(reviewsList: self.reviewViewModel.baseReviewDataModelWithImage?.data?.reviewsList?[indexPath.row], isHiddenImages: self.isHiddenImages ?? false)
        }
        cell.isHelpfulComplitionHandler = { [unowned self] isHelpFul,reviewId in
            if UserDeafultData.loginToken != nil {
                self.reviewHelpfulApi(isHelpful: isHelpFul, reviewID: reviewId)
            }else{
                //openLoginPage()
                currentViewController?.showToast(withMessage: "app_please_signin_for_more_options".localized)
            }
        }
        return cell
    }
    func  openLoginPage() {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        loginVC.hidesBottomBarWhenPushed = true
        loginVC.isComingfromCatPage = true
        let navigationVC = UINavigationController(rootViewController: loginVC)
        navigationVC.navigationBar.isHidden = true
        self.present(navigationVC, animated: true)
    }
//    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
//        isLoadingList = false
//    }
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if self.isHiddenImages ?? true{
            if indexPath.row == (self.reviewViewModel.baseReviewDataModelWithOutImage?.data?.reviewsList?.count ?? 0)-1{
                if let reviewsList = self.reviewViewModel.baseReviewDataModelWithOutImage?.data?.reviewsList{
                    if reviewsList.count <= 1{
                        return
                    }
                    if self.reviewViewModel.baseReviewDataModelWithOutImage?.data?.pageCount?.toInt ?? 0 <= pageCount  {
                        return
                    } else {
                        isLoadingList = true
                        //self.view.isUserInteractionEnabled = false
                        self.pageCount = self.pageCount+1
                        self.didTapIndex1()
                        
                    }
                }
            }
        }else{
            if indexPath.row == (self.reviewViewModel.baseReviewDataModelWithImage?.data?.reviewsList?.count ?? 0)-1{
                if let reviewsList = self.reviewViewModel.baseReviewDataModelWithImage?.data?.reviewsList{
                    if reviewsList.count <= 1{
                        return
                    }
                    if self.reviewViewModel.baseReviewDataModelWithImage?.data?.pageCount?.toInt ?? 0 <= pageCountWithImage  {
                        return
                    } else {
                        isLoadingList = true
                        //self.view.isUserInteractionEnabled = false
                        self.pageCountWithImage = self.pageCountWithImage+1
                        self.didTapIndex0()
                      
                    }
                }
            }
        }
        
    }
//    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        //if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
//            if let reviewsList = self.viewMOdel.baseReviewDataModel?.data?.reviewsList{
//                if reviewsList.count <= 1{
//                    return
//                }
//                if self.viewMOdel.baseReviewDataModel?.data?.pageCount?.toInt ?? 0 <= pageCount  {
//                    return
//                } else {
//                    isLoadingList = true
//                    //self.view.isUserInteractionEnabled = false
//                    self.pageCount = self.pageCount+1
//                    if self.isHiddenImages ?? true{
//                        self.didTapIndex1()
//                    }else{
//                        self.didTapIndex0()
//                    }
//                }
//            }
//
//        //}
//    }
}
extension ReviewsWithAndWithoutImagesViewController:ReviewWithImageViewDelegate{
    func didUpdatTableView() {
        //self.tblView.reloadData()
    }
    
}

