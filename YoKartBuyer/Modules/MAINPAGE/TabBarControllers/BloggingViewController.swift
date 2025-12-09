//
//  BloggingViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 1/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import WebKit

class BloggingViewController: UIViewController {
   
    @IBOutlet weak var postHeaderLabel: UILabel!
    @IBOutlet weak var addingDate: UILabel!
    @IBOutlet weak var blogTypeLabel: MSBLabel!
    @IBOutlet weak var sliderCollectionView: UICollectionView!
    @IBOutlet weak var pageController: UIPageControl!
    @IBOutlet weak var postDetailsTxtView: UITextView!
    @IBOutlet weak var blogDetailsWebView: WKWebView!
    
    //MARK:- Variables
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    private lazy var blogManager  = { return UserVM() }()
    var blogID = ""
    let infiniteSize = 1000
    
 
    
    override func viewDidLoad() {
        super.viewDidLoad()
        postHeaderLabel.font = UIFont.appFont(.NunitoSansSemiBold, size: 19.0)
        addingDate.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        blogTypeLabel.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        postDetailsTxtView.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        blogDetailsAPI()
    }
    
    private func _setupViewData() {
        let blogData = viewModel.blogDetils?.blogPostData
         postHeaderLabel.text = blogData?.post_title
        addingDate.text = "\("app_by".localized) \(blogData?.post_author_name ?? "") \("app_on".localized) \(blogData?.post_updated_on ?? "")"
        blogTypeLabel.text = " \(String(describing: blogData?.CategoryNAMES ?? "")) "
      //  postDetailsTxtView.attributedText = blogData?.post_description?.htmlStringToAttributedString().setFont(font: .systemFont(ofSize: 14.0))
     //   postDetailsTxtView.attributedText = blogData?.post_description
        pageController.numberOfPages = viewModel.blogDetils?.post_images?.count ?? 0
        pageController.hidesForSinglePage = true
        pageController.currentPageIndicatorTintColor = UIColor.appThemeNavigationColor
        self.navigationItem.title = blogData?.post_title
        guard viewModel.blogDetils?.post_images?.count != 0 else {
            return
        }
        let remainder =   (infiniteSize/2) % (viewModel.blogDetils?.post_images?.count ?? 0)
        let midIndexPath = IndexPath(item: infiniteSize/2 - remainder, section: 0)
        sliderCollectionView.scrollToItem(at: midIndexPath,
                                               at: .centeredHorizontally,
                                               animated: false)
        
    }
    
    
    private func _loadWebView(tempToken: String) {
        guard let blogLink = viewModel.blogDetils?.socialShareContent?.blogLink else { return }
           //blogDetailsWebView.navigationDelegate = self
          let params = [
              "_token": UserDeafultData.loginToken ?? "",
              "ttk" : tempToken,
              "appUser": 1
              
            ] as [String : Any]
          var request = URLRequest(url: URL(string: blogLink)!)
          request.httpMethod = "POST"
          request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
          let postString = self.getPostString(params: params)
           request.httpBody = postString.data(using: .utf8)
          self.blogDetailsWebView?.load(request)
          
      }
    
    func loadDataWithoutToken () {
        guard let blogLink = viewModel.blogDetils?.socialShareContent?.blogLink else { return }
        let request = URLRequest(url: URL(string: blogLink)!)
//        request.httpMethod = "POST"
//        request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
//        let postString = self.getPostString(params: params)
//         request.httpBody = postString.data(using: .utf8)
        self.blogDetailsWebView?.load(request)
        
    }
    
    
    
    
    
    private func getPostString(params: [String:Any]) -> String {
        var data = [String]()
        for(key, value) in params {
            data.append(key + "=\(value)")
        }
        return data.map { String($0) }.joined(separator: "&")
    }
    
   
    @IBAction func shareBlogBtnPress(_ sender: Any) {
        let productImg = viewModel.blogDetils?.socialShareContent?.image ?? ""
         Utils.showLoading(forTargetVC: self)
         let url = URL(string: productImg)!
         ImageLoader.image(for: url) { image in
             Utils.hideLoading(forTargetVC: self)
          let imageDa = image
            let Applink = self.viewModel.blogDetils?.socialShareContent?.blogLink ?? ""
             let activityViewController = UIActivityViewController(activityItems: [imageDa as Any,Applink as String] , applicationActivities: nil)
             activityViewController.popoverPresentationController?.sourceView = self.blogTypeLabel
             self.present(activityViewController, animated: true, completion: nil)
        }
    }
}


//MARK:- Collection View Methods

extension BloggingViewController : UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        //return viewModel.blogDetils?.post_images?.count ?? 0
        return infiniteSize
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BlogSliderCell", for: indexPath) as! BlogSliderCell
        let bannerImg = viewModel.blogDetils?.post_images?[indexPath.item % (viewModel.blogDetils?.post_images?.count ?? 0)]
        if let url = URL(string: bannerImg ?? "") {
            cell.sliderImageView.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: 400)
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
            let index = round(scrollView.contentOffset.x)/scrollView.frame.width
            let pageNumber = Int(index) % (viewModel.blogDetils?.post_images?.count ?? 0)
            pageController.currentPage = Int(pageNumber)

       }
    
    
}

//MARK:- API Methods

extension BloggingViewController {
    func blogDetailsAPI() {
        Utils.showLoading(forTargetVC: self)
        viewModel.blogDetails(blogID: blogID) { (success, message, error) in
            if error == nil {
                if success {
                    if  UserDeafultData.loginToken == nil  {
                        Utils.hideLoading(forTargetVC: self)
                        self.loadDataWithoutToken()
                    } else {
                        self.getTempToken()
                       
                    }
                  
                    self._setupViewData()
                    self.sliderCollectionView.reloadData()
                }   else {
                    Utils.hideLoading(forTargetVC: self)
                }
            } else {
                Utils.hideLoading(forTargetVC: self)
            }
        }
    }
    
    
    func getTempToken() {
        blogManager.getTempToken { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    let tempId = self.blogManager.aggrementUrl?.tempToken
                    self._loadWebView(tempToken: tempId ?? "")
                } else {
                  //  self.showToast(withMessage: message ?? "")
                }
            } else {
               // self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    
}
         
