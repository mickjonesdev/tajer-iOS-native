//
//  ShopDetailVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/1/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos
extension UILabel {
    var maxNumberOfLines: Int {
        let maxSize = CGSize(width: frame.size.width, height: CGFloat(MAXFLOAT))
        let text = (self.text ?? "") as NSString
        let textHeight = text.boundingRect(with: maxSize, options: .usesLineFragmentOrigin, attributes: [.font: font as Any], context: nil).height
        let lineHeight = font.lineHeight
        return Int(ceil(textHeight / lineHeight))
    }
}
class ShopDetailVC: UIViewController {

    @IBOutlet  var layoutHeightDescription: NSLayoutConstraint!
    @IBOutlet weak var viewDescription: UIView!
    @IBOutlet weak var viewBackground: UIView!
    @IBOutlet weak var btnShowMore: UIButton!
    @IBOutlet weak var viewBlur: UIView!
    @IBOutlet var layoutHeightHeader: NSLayoutConstraint!
    @IBOutlet weak var vwHeightSocialLogin: NSLayoutConstraint!
    @IBOutlet weak var lblAddressShop: UILabel!
    @IBOutlet weak var ratingImgView: UIImageView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var mainScrollView: UIScrollView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var containerViewHeight: NSLayoutConstraint!
    @IBOutlet weak var headerView: UIView!
    @IBOutlet weak var tabLayoutView: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var shopBanner: UIImageView!
    @IBOutlet weak var shopLogo: MSBImageView!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var socialIconsCollectionView: UICollectionView!
    @IBOutlet weak var ratingView: CosmosView!
    @IBOutlet weak var badgesCollectionView: UICollectionView!
    @IBOutlet weak var badgesCollectionViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var navHeaderView: NavigationHeaderView!
    @IBOutlet weak var lblShopDes: UILabel!
    @IBOutlet weak var lblShopTitle: UILabel!
    
    @IBOutlet weak var shopNameLbl: UILabel!
    
    
    // MARK: - Private Variable
     private var headerHeightWithoutSegment: CGFloat {
        return headerView.frame.size.height - tabLayoutView.frame.size.height
    }
    
    //MARK:- INIT
     lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    
    //MARK:- Varibles
    var containerPageVC: PageVC?
    var shopId = Int()
    var shopBannerImg = ""
    var shopName = ""
    var seletedIndex = 0
    var shoplogo = ""
    var shopRating = ""
    var availableSocialSharing: [SocialShareItem] = []
    var socialsharingData : [SocialPlatforms] = []
    var shopTabIcons : [UIImage?] = []
    var pageVC: PageVC?
    
    
    var shopIcons = [UIImage(named: "shop_product"),UIImage(named: "collection_icon"),UIImage(named: "shop_rating"),UIImage(named: "shop_message"),
    UIImage(named: "shop_policy")]
    
    var shopNewIcons = [UIImage(named: "shop_product"),UIImage(named: "collection_icon"),UIImage(named: "shop_message"),
    UIImage(named: "shop_policy")]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        layoutHeightDescription.isActive = false
        if UserDeafultData.isSeeAddReview == "0" {
            shopTabIcons = shopNewIcons
          //  ratingImgView.isHidden = true
            ratingLabel.isHidden = true
        } else {
          //  ratingImgView.isHidden = false
            ratingLabel.isHidden = false
            shopTabIcons = shopIcons
        }
       
         setUi()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        navHeaderView.delegate = self
//        navHeaderView.setTitleHeader(title: self.viewModel.shopViewList?.shop?.shop_name ?? "")
        navHeaderView.setTitleHeader(title: "")
    }

    func setUi(){
        self.mainView.isHidden = true
        viewBackground.backgroundColor = .lightGrayColor
        badgesCollectionView.layer.cornerRadius = 10.0
        badgesCollectionView.clipsToBounds = true
        badgesCollectionView.dataSource = self
        badgesCollectionView.delegate = self
        badgesCollectionView.register(BadgesCollectionViewCell.nib, forCellWithReuseIdentifier: BadgesCollectionViewCell.identifier)
        self.navigationItem.title = shopName
        shopViewapi()
     }
    
    func setUpData() {
        //self.navigationController?.navigationBar.isHidden = false
       // self.navigationController?.navigationBar.isHidden = false
       // self.navigationItem.backBarButtonItem?.title = ""
        self.setupHeaderView()
        self.shopNameLbl.attributedText = (self.viewModel.shopViewList?.shop?.shop_name ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        
        let shopdata = self.viewModel.shopViewList?.shop
        //self.navigationItem.title =  self.viewModel.shopViewList?.shop?.shop_name
        //navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        if let url = URL(string: shopdata?.shop_banner ?? "") {
            self.shopBanner.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        if let logoUrl = URL(string: shopdata?.shop_logo ?? "") {
            self.shopLogo.sd_setImage(with: logoUrl, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        let rating = String(format:"%.1f", Double(shopdata?.rating ?? "0.0")!)
        ratingView.rating = Double(rating.toFloat ?? 0.0)
         self.ratingLabel.attributedText = rating.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
        let socialLinking = self.viewModel.shopViewList?.shop?.socialPlatforms ?? []
        availableSocialSharing = socialLinking.map({$0.splatform_icon_class})
        if availableSocialSharing.count > 0 {
            vwHeightSocialLogin.constant = 35
            socialIconsCollectionView.reloadData()
        } else {
            vwHeightSocialLogin.constant = 0
        }
        let shopAddress = "\(self.viewModel.shopViewList?.shop?.shop_state_name ??  "" ),\(self.viewModel.shopViewList?.shop?.shop_country_name ?? "")"
        
        self.lblAddressShop.attributedText = shopAddress.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!)
        pageVC?.sellershopName = shopdata?.shop_name ?? ""
        
        shopNameTxt = self.viewModel.shopViewList?.shop?.shop_name ?? ""
        
        self.lblShopTitle.attributedText = self.viewModel.shopViewList?.shop?.shopDes?.title?.toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 15.0)!)
        
        if let descr = self.viewModel.shopViewList?.shop?.shopDes?.description{
            if descr.trimmingCharacters(in: .whitespacesAndNewlines) == ""{
                self.viewDescription.isHidden = false
                self.layoutHeightDescription.isActive = true
                self.layoutHeightDescription.constant = 0
            }else{
                self.lblShopDes.attributedText = self.viewModel.shopViewList?.shop?.shopDes?.description?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
            }
        }else{
            self.viewDescription.isHidden = false
            self.layoutHeightDescription.isActive = true
            self.layoutHeightDescription.constant = 0
        }
        
        if (self.viewModel.shopViewList?.shop?.badges?.count ?? 0) > 0 {
            badgesCollectionViewHeightAnchor.constant = 45
            badgesCollectionView.reloadData()
        }else {
            badgesCollectionViewHeightAnchor.constant = 0
        }
        self.showLess()
    
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        //setUPContainerViews()
        setupContainerview()
    }
    
    
    func setupContainerview(){
        containerViewHeight.constant = self.mainView.frame.size.height + headerHeightWithoutSegment
    }
   
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let pageVC = segue.destination as? PageVC {
            self.containerPageVC = pageVC
            pageVC.shopID = shopId
            pageVC.sellershopName = shopName
            pageVC.pageViewDelegate = self
        }
    }
    
    func showMore(){
        self.lblShopDes.numberOfLines = 0
        self.btnShowMore.setAttributedTitle("app_read_less".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor).setAlign(align: .left).addUnderline(), for: .normal)
        self.viewBlur.isHidden = true
        UIView.animate(withDuration: 0.3) {
            self.view.layoutSubviews()
            self.view.layoutIfNeeded()
        }
        
    }
    func showLess(){
        self.lblShopDes.numberOfLines = 3
        self.btnShowMore.setAttributedTitle("app_read_more".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor).setAlign(align: .left).addUnderline(), for: .normal)
        self.viewBlur.isHidden = false
        UIView.animate(withDuration: 0.3) {
            self.view.layoutSubviews()
            self.view.layoutIfNeeded()
        }
        let line = self.lblShopDes.maxNumberOfLines
        if line > 3{
            self.btnShowMore.isHidden = false
            self.viewBlur.isHidden = false
        }else{
            self.btnShowMore.isHidden = true
            self.viewBlur.isHidden = true
        }
    }
    @IBAction func actionShowHide(_ sender: Any) {
        self.viewBlur.isHidden == false ? showMore() : showLess()
    }
    
}

//MARK:- Tablayout (Collection View Methods)

extension ShopDetailVC : UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == socialIconsCollectionView {
            return availableSocialSharing.count
        } else if collectionView == badgesCollectionView {
            return self.viewModel.shopViewList?.shop?.badges?.count ?? 0
        } else {
                return shopTabIcons.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == socialIconsCollectionView {
           collectionView.register(UINib.init(nibName: "SocialEnableCell", bundle: nil), forCellWithReuseIdentifier: "SocialEnableCell")
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SocialEnableCell", for: indexPath) as! SocialEnableCell
            cell.contentView.backgroundColor = .lightGrayColor//.appBaggroundColor
            cell.socialIcons.image = availableSocialSharing[indexPath.item].logoImage
             return cell
        }else if collectionView == badgesCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: BadgesCollectionViewCell.identifier, for: indexPath) as! BadgesCollectionViewCell
            cell.setupView(badges:self.viewModel.shopViewList?.shop?.badges?[indexPath.item])
            return cell
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "tablayoutcell", for: indexPath) as! tablayoutcell
            if seletedIndex == indexPath.row {
                cell.selectedView.isHidden = false
                cell.selectedView.backgroundColor = UIColor.appThemeNavigationColor
                cell.tabiconImg.tintColor  = .black
                } else {
                cell.selectedView.isHidden = true
                    cell.tabiconImg.tintColor  = .gray
                }
            cell.tabiconImg.image = shopTabIcons[indexPath.row]
            return cell
            }
        }
        
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        if collectionView == socialIconsCollectionView {
//            return CGSize(width: 35, height: 35)
//        } else if collectionView == badgesCollectionView {
//            return CGSize(width: 34, height: 34)
//        } else {
//            if UserDeafultData.isSeeAddReview == "0" {
//                let width = collectionView.frame.size.width/4
//                return CGSize(width: width, height: 50)
//            } else {
//              let width = collectionView.frame.size.width/5
//              return CGSize(width: width, height: 50)
//            }
//        }
        switch collectionView {
        case socialIconsCollectionView:
            return CGSize(width: 35, height: 35)
        case badgesCollectionView:
            return CGSize(width: 20, height: self.badgesCollectionView.frame.height)
        default:
            if UserDeafultData.isSeeAddReview == "0" {
                let width = collectionView.frame.size.width/4
                return CGSize(width: width, height: 50)
            } else {
              let width = collectionView.frame.size.width/5
              return CGSize(width: width, height: 50)
            }
        }
        
    }
    
}

// MARK: - UICollectionViewDelegate

extension ShopDetailVC: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == socialIconsCollectionView {
            let linkingUrl = viewModel.shopViewList?.shop?.socialPlatforms?[indexPath.row].splatform_url ?? ""
            if let url = URL(string: linkingUrl) {
                let storyboard = AppStoryboard.ShopReview.instance
                let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
                socialLinkVC.hidesBottomBarWhenPushed = true
                socialLinkVC.urlString = url
                self.navigationController?.pushViewController(socialLinkVC, animated: true)
            }
        } else if collectionView == badgesCollectionView {
            
        } else {
            seletedIndex = indexPath.row
            containerPageVC?.scrollToViewController(index: indexPath.item)
            collectionView.reloadData()
        }
    }
}


extension ShopDetailVC: MainPageViewControllerDelegate {
    
    func containerStartBouncingOnTop(scrollView: UIScrollView) {
        mainScrollView.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
    }
    
    func containerScrollViewDidScroll(withHorizontalDifference diff: CGFloat, scrollView: UIScrollView) {
        if (scrollView.contentOffset.y <= 0) ||  (diff < 0 && scrollView.contentOffset.y > 250) {
            //headerHeightWithoutSegment
            return
        }
        var newY = mainScrollView.contentOffset.y + diff
        newY = (newY <= headerHeightWithoutSegment)  ? newY : headerHeightWithoutSegment
        newY = newY > 0 ? newY : 0
        mainScrollView.contentOffset = CGPoint(x: mainScrollView.contentOffset.x, y: newY)
    }
    func mainPage(_ pageVC: PageVC, didUpdatePageCount count: Int) {
    }
    
    func mainPage(_ pageVC: PageVC, didUpdatePageIndex index: Int) {
        seletedIndex = index
        collectionView.reloadData()
        // Select the tab here
        // segmentVC.selectedSegmentIndex = index
    }
    
    func containerScrollViewDidScroll(_ scrollView: UIScrollView) {
        var newY = scrollView.contentOffset.y
        newY = newY <= headerHeightWithoutSegment ? newY : headerHeightWithoutSegment
        mainScrollView.contentOffset = CGPoint(x: mainScrollView.contentOffset.x, y: newY)
    }
    
}


extension ShopDetailVC {
    func shopViewapi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.shopView(shopId: shopId.toString){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.mainView.isHidden = false
                    self.setUpData()
                } else {
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}



enum SocialShareItem : String,Codable{
    case google   = "google"
    case facebook = "facebook"
    case instagram = "instagram"
    case twitter =  "twitter"
    case youtube = "youtube"
    case pinterest = "pinterest"
    case linkedin = "linkedin"
    
    var logoImage: UIImage? {
        switch self {
        case .google:
            return UIImage(named: "google_btn")
        case .facebook:
            return UIImage(named: "facebook_btn")
        case .instagram:
            return UIImage(named: "instagram_btn")
        case .twitter:
            return UIImage(named: "twiter_btn")
        case .youtube:
            return UIImage(named: "youtube_icon")
        case .pinterest:
            return UIImage(named: "pinterset")
        case .linkedin:
            return UIImage(named: "ic_shop_linkedin")
        }
    }
    
}
extension ShopDetailVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
