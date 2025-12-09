//
//  UIViewController+Extensions.swift
//  YoKartBuyer
//
//  Created by Mac on 9/25/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import SafariServices
import MaterialComponents.MaterialSnackbar
import SKCountryPicker

//MARK: - Handle UI alerts

extension UIViewController {
    
    /**
     Show UIAlertController on current view controller
     - parameters:
     - message: Accept message to show
     - title: Optional param accept title for alert, by default show app name
     - actionTitle: Optional param show title on action param, default show "Dismiss" localized string
     - completion: Optiona callback function called when dismiss performed.
     */
    
    
    /**
     This fuction will show user auth token expired message and open login view if user proceed to login action.
     */
    
    
    func openLoginPanel() {
        if let loginNavigationVC = UIStoryboard(name: "ManageUser", bundle: nil).instantiateInitialViewController() {
            self.present(loginNavigationVC, animated: true)
        }
    }
    
    /**
     Show Retry Action UIAlertController on current view controller
     - parameters:
     - message: Accept message to show
     - title: Optional param accept title for alert, by default show app name
     - retryActionCompletion: Callback function called when retry action performed.
     */
   
    
    /**
     Show Toast message on current view controller
     - parameters:
     - message: Accept message to show.
     - duration: Accept visible duration time (Default 2 seconds)
     */
    func showToast(withMessage message: String, duration: TimeInterval = 2) {
        let toast = MDCSnackbarMessage()
        toast.text = message
        toast.duration = duration
        let tst = MDCSnackbarManager()
        tst.show(toast)
    }
    func showAlertMessage(title: String,message:String, okAction: ((UIAlertAction) -> Void)? = nil, cancelAction: ((UIAlertAction)-> ())? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .cancel, handler: cancelAction))
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .default, handler: okAction))
        present(alert, animated: true, completion: nil)
    }
    
    func showNotificationSettingsAlert() {
        let alert = UIAlertController(
            title: "app_name".localized,
            message: "Please enable notifications in Settings to stay updated.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .cancel, handler: nil))

        alert.addAction(UIAlertAction(title: "app_settings".localized, style: .default) { _ in
            if let appSettings = URL(string: UIApplication.openSettingsURLString),
               UIApplication.shared.canOpenURL(appSettings) {
                UIApplication.shared.open(appSettings)
            }
        })
        self.present(alert, animated: true, completion: nil)
    }
    
}

//MARK: - Handle menus

extension UIViewController {
    
    func openUrl(withUrlString urlString: String) {
        if let url = URL(string: urlString) {
            let svc = SFSafariViewController(url: url)
            svc.preferredControlTintColor = .black
            svc.preferredBarTintColor = .white
            self.present(svc, animated: true, completion: nil)
        }
    }
    
    func gotoPoplualrCategoryPage(id : String , typename : String) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let categoryVC = storyboard.instantiateViewController(withIdentifier: "PopularCategoriesVC") as! PopularCategoriesVC
        categoryVC.hidesBottomBarWhenPushed = true
        categoryVC.categoryname =  typename
        categoryVC.categoryId = id
        self.navigationController?.pushViewController(categoryVC, animated: true)
    }
    
    func openWebPage(url: URL) {
        let storyboard = AppStoryboard.ShopReview.instance
        let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
        socialLinkVC.urlString = url
        socialLinkVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(socialLinkVC, animated: true)
    }
    func handleLanguageCurrency( urlString: inout String, languageID: String? = nil, currencyID: String? = nil) -> URL? {
        
        if let urlComponent = URLComponents(string: urlString) {
            if (urlComponent.queryItems?.count ?? 0) > 0 { // CHECK TO VERIFY IF WE ARE USING A QUERY PARMETER URL
                if let langId =  languageID?.emptyIsNIL {
                    urlString += "&appuser=1&lang_id=\(langId)"
                }
                if let currencyId = currencyID?.emptyIsNIL {
                    urlString += "&currency_id=\(currencyId)"
                }
            } else {
                if let langId =  languageID?.emptyIsNIL {
                    urlString += "?appuser=1&lang_id=\(langId)"
                }
                if let currencyId = currencyID?.emptyIsNIL {
                    urlString += "&currency_id=\(currencyId)"
                }
            }
            return URL.init(string: urlString)
        }
        return nil
    }
    
    
    func getFormattedPrice(cost: String) -> String {


        return cost
    }
}

//MARK: - Handle default app loader



//MARK: - Handle navigation bar

extension UIViewController {
    
    /**
     Change color for status bar.
     - parameters:
     - color: Accept color for navigation
     */
    func setStatusBarColor(_ color: UIColor?) {
        if let statusBar = UIApplication.shared.value(forKeyPath: "statusBarWindow.statusBar") as? UIView {
            statusBar.backgroundColor = color
            
        }
    }
    
   
}

extension UIViewController {
    
    func openAddressSearchVC(delegate: selectLocationDelegate, countryId : String = "") {
        let storyboard = AppStoryboard.Profile.instance
        let addressVc = storyboard.instantiateViewController(withIdentifier: "AddressSearchVC") as! AddressSearchVC
        addressVc.hidesBottomBarWhenPushed = true
        addressVc.isSearchCountry = true
        addressVc.delegate = delegate
        addressVc.countryID = countryId
        self.navigationController?.pushViewController(addressVc, animated: true)
    }
    
    func addProductToWishList(selproductId: String, delegate: AddItemtoWishListDelegate?) {
        let storyboard = AppStoryboard.WishList.instance
        let presentVC = storyboard.instantiateViewController(withIdentifier: "AddredWishListItemVC") as! AddredWishListItemVC
        presentVC.modalTransitionStyle = .crossDissolve
        presentVC.selproductId = selproductId
        presentVC.delegate = delegate
        presentVC.modalPresentationStyle = .overFullScreen
        self.navigationController?.present(presentVC, animated: true, completion: nil)
    }
    
    func openAddNewWishListPage(delegate: AddNewWishListViewControllerDelegate) {
        let storyboard = AppStoryboard.WishList.instance
        let presentVC = storyboard.instantiateViewController(withIdentifier: "AddNewWishListViewController") as! AddNewWishListViewController
        presentVC.delegate = delegate
        presentVC.modalTransitionStyle = .crossDissolve
        presentVC.modalPresentationStyle = .overFullScreen
        self.navigationController?.present(presentVC, animated: true, completion: nil)
    }
    
    func openProductListing(collectionId : String,collectionType : String,isSeeSponsredProduct : Bool) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let collectionProductListing = storyboard.instantiateViewController(withIdentifier: "CollectionProductListingVC") as! CollectionProductListingVC
        collectionProductListing.hidesBottomBarWhenPushed = true
        collectionProductListing.collectionType = collectionType
        collectionProductListing.collectionId = collectionId
        collectionProductListing.isSponsred = isSeeSponsredProduct
        self.navigationController?.pushViewController(collectionProductListing, animated: true)
    }
    
    func opencategoryListing(collectionId : String,collectionType : String) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let categoryVC = storyboard.instantiateViewController(withIdentifier: "PopularCategoriesVC") as! PopularCategoriesVC
        categoryVC.hidesBottomBarWhenPushed = true
        categoryVC.categoryname = collectionType
        categoryVC.categoryId = collectionId
        self.navigationController?.pushViewController(categoryVC, animated: true)
    }
    
    
    func openRatingReviewPage(productId: String, model: WishListProductsModel, currency: String) {
        let storyboard = AppStoryboard.ShopReview.instance
        let reviewVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: ProductReviewVC.self)) as! ProductReviewVC
        reviewVC.hidesBottomBarWhenPushed = true
        reviewVC.isSeeProductReview = true
        reviewVC.currency = currency
        reviewVC.dataModel = model
        reviewVC.productId = productId.toInt!
        self.navigationController?.pushViewController(reviewVC, animated: true)
    }
    
    
    func openProductDetailPage(productId : String,productName : String, delegate: NewProductDetailPageVCDelegate?, homeProductModel: HomeProductCellViewModel?) {
        let storyboard = AppStoryboard.Product.instance
        let productDetailsVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        productDetailsVC.homeProductModel = homeProductModel
        productDetailsVC.delegate = delegate
        productDetailsVC.hidesBottomBarWhenPushed = true
        productDetailsVC.productID = productId
        productDetailsVC.productName = productName
        self.navigationController?.pushViewController(productDetailsVC, animated: true)
    }
    
    func openRatingViewPage(selproductId : String,productNameStr : String,productImage : String, shopName : String) {
        let storyboard = AppStoryboard.OrderDetails.instance
        let reviewVC = storyboard.instantiateViewController(withIdentifier: "ReviewVC") as!  ReviewVC
        reviewVC.productId = selproductId.toInt ?? 0
        reviewVC.productNameStr = productNameStr
        reviewVC.hidesBottomBarWhenPushed = true
        reviewVC.productImgStr = productImage
        reviewVC.shopnameStr = shopName
        self.navigationController?.pushViewController(reviewVC, animated: true) //PendingReviewCellViewModel?
    }
        
    func openOrderTrackingPage(commentModel: Comments?) {
        let storyboard = AppStoryboard.OrderDetails.instance
        let orderTrackingVC = storyboard.instantiateViewController(withIdentifier: "ShippingStatusViewController") as!  ShippingStatusViewController
        orderTrackingVC.comments = commentModel
        self.navigationController?.pushViewController(orderTrackingVC, animated: true)
    }
    
    //
    func openReviewPage(reviewModel: PendingReviewCellViewModel?) {
        let storyboard = AppStoryboard.OrderDetails.instance
        let reviewVC = storyboard.instantiateViewController(withIdentifier: "ReviewVC") as!  ReviewVC
        reviewVC.hidesBottomBarWhenPushed = true
        reviewVC.productId = reviewModel?.orderProductId?.toInt ?? 0
        reviewVC.productNameStr = reviewModel?.sellproductTitle ?? ""
        reviewVC.productImgStr = reviewModel?.productImage ?? ""
        reviewVC.shopnameStr = ""
        reviewVC.productModel = reviewModel
        self.navigationController?.pushViewController(reviewVC, animated: true)
    }
        
    func openAddressListPage(type: AddressPageOpenFrom, isChangeBillingAddress: Bool, isBillingAddress: Bool, updateBillingAddress: Bool,  addressVm: AddressCellVM?, delegate: UserAddressListDelegate?) {
        let storyboard = AppStoryboard.ShippingAddress.instance
        let userAddressListVC = storyboard.instantiateViewController(withIdentifier: "UserAddressListVC") as! UserAddressListVC
        userAddressListVC.type = type
        userAddressListVC.delegate = delegate
        userAddressListVC.shippingAddress = addressVm
        userAddressListVC.isChnageBillingAddres = isChangeBillingAddress
        userAddressListVC.isBillingAddress = isBillingAddress
        userAddressListVC.updateBillingAddress = updateBillingAddress
        userAddressListVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(userAddressListVC, animated: true)
    }
   
    func openShippingPriceDetailPopup(rateDetails : ShippingRatesDetail?) {
        let storyboard = AppStoryboard.OldProductDetailPage.instance
        let shippingRatepopup = storyboard.instantiateViewController(withIdentifier: "ShippingRatePopupVC") as! ShippingRatePopupVC
        shippingRatepopup.modalTransitionStyle = .crossDissolve
        shippingRatepopup.shippingRates = rateDetails
        shippingRatepopup.modalPresentationStyle = .overFullScreen
        self.navigationController?.present(shippingRatepopup, animated: true, completion: nil)
    }
    
    func openSocialLoginVC() {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let VC = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        self.navigationController?.pushViewController(VC, animated: true)
        //
    }
    
    func openRegisterVC(isComingFromLogin:Bool = false, emailId: String = "",isForMobile:Bool = false,mobileNumber:String = "",country:Country? = nil,recaptchaToken : String = "") {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let VC = storyboard.instantiateViewController(withIdentifier: "RegisterViewController") as! RegisterViewController
        VC.isComingFromLogin = isComingFromLogin
        VC.emailId = emailId
        VC.isForMobileNumber = isForMobile
        VC.country = country
        VC.mobileNumber = mobileNumber
        navigationController?.navigationBar.isHidden = true
        
        self.navigationController?.pushViewController(VC, animated: true)
    }
    
    func openForgotPasswordVC(captchaToken : String = "") {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let VC = storyboard.instantiateViewController(withIdentifier: "ForgotPassVC") as! ForgotPassVC
       // VC.modalPresentationStyle = .overCurrentContext
        self.navigationController?.pushViewController(VC, animated: true)
    }
    
    func openVerificationPage(phoneNoStr: String, countryCode: String) {
        let storyBoard = AppStoryboard.UserAuthentication.instance
        let verficationVC = storyBoard.instantiateViewController(withIdentifier: "VerificationCodeVC") as! VerificationCodeVC
        verficationVC.userEmailPhoneStr = "\(countryCode )\(phoneNoStr)"
        verficationVC.verficationTYPE = .phoneVerification
        verficationVC.phoneNumberStr = phoneNoStr
        verficationVC.countryCode = countryCode
        self.navigationController?.pushViewController(verficationVC, animated: true)
    }
    
    func openLoginVC(loginWithMobile: Bool = false,isComingfromCatPage: Bool = false, hidesBottomBarWhenPushed: Bool = false) {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        loginVC.isComingfromCatPage = isComingfromCatPage
        loginVC.isChooseLoginByMobile = loginWithMobile
        loginVC.hidesBottomBarWhenPushed = hidesBottomBarWhenPushed
        self.navigationController?.pushViewController(loginVC, animated: true)
    }
    
    func openOtpVerificationVC(phoneNo: String, phoneStr: String, dialCode: String) {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let VC = storyboard.instantiateViewController(withIdentifier: "OTPVerficationVC") as! OTPVerficationVC
        VC.userPhoneNumber = phoneNo
        VC.phoneStr = phoneStr
        VC.dailCodeStr = dialCode
        self.navigationController?.pushViewController(VC, animated: true)
    }
    
    //MARK:- Url Handling Functions
    func handleProductDetailPage(productId : String) {
        let storyboard = AppStoryboard.Product.instance
        let productDetailsVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        productDetailsVC.hidesBottomBarWhenPushed = true
        productDetailsVC.productID = productId
        self.navigationController?.pushViewController(productDetailsVC, animated: true)
    }
    
    func openAllProductListPage(type: ProductListingType, id: String, title: String ,comeTo:String = "",isSelected:Bool = false) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let productListVC = storyboard.instantiateViewController(withIdentifier: "ProductListingViewController") as! ProductListingViewController
        productListVC.productListingType = type
        productListVC.listingId = id
        productListVC.navigationTitle = title
        productListVC.comeTo = comeTo
      //  productListVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(productListVC, animated: true)
        
    }
    
    func handleShopDetailsPage(shopId : String, shopName: String?){
        let storyboard = AppStoryboard.ShopReview.instance
        let shoppageVC = storyboard.instantiateViewController(withIdentifier: "ShopDetailVC") as! ShopDetailVC
        shoppageVC.shopId = shopId.toInt ?? 0
        shoppageVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(shoppageVC, animated: true)
    }
    
    func askQuestionPage(shopId : Int,shopName : String) {
       let storyboard = AppStoryboard.ShopReview.instance
        let reviewVC = storyboard.instantiateViewController(withIdentifier: "SendshopMessageVC") as! SendshopMessageVC
        reviewVC.hidesBottomBarWhenPushed = true
        reviewVC.shopID = shopId
        reviewVC.shopName = shopName
        self.navigationController?.pushViewController(reviewVC, animated: true)
    }
    
    func viewMoreSeller(productTitle : String,currency : String,moreSellerList : [MoreSellersData]) {
           let storyboard = AppStoryboard.OldProductDetailPage.instance
           let moreSellerVC = storyboard.instantiateViewController(withIdentifier: "MoresellerListViewController") as! MoresellerListViewController
           moreSellerVC.hidesBottomBarWhenPushed = true
           moreSellerVC.productName = productTitle
           moreSellerVC.currencycode = currency
           moreSellerVC.sellerArray = moreSellerList
           self.navigationController?.pushViewController(moreSellerVC, animated: true)
    }
    func viewMoreNewSeller(productTitle : String,currency : String,moreSellerList : [MoreSellersData]) {
           let storyboard = AppStoryboard.OldProductDetailPage.instance
           let moreSellerVC = storyboard.instantiateViewController(withIdentifier: "MoreNewSellerViewController") as! MoreNewSellerViewController
           moreSellerVC.hidesBottomBarWhenPushed = true
           moreSellerVC.currency = currency
           moreSellerVC.moreSellerList = moreSellerList
//        moreSellerVC.disSelectShopComplition = {
//            
//        }
        self.navigationController?.present(moreSellerVC, animated: true)
    }
    func viewReviewsWithAndWithoutImages(currentTabIndex : Int,productID:String) {
           let storyboard = AppStoryboard.Product.instance
           let reviewsWithAndWithoutImages = storyboard.instantiateViewController(withIdentifier: "ReviewsWithAndWithoutImagesViewController") as! ReviewsWithAndWithoutImagesViewController
        reviewsWithAndWithoutImages.currentTabIndex = currentTabIndex
        reviewsWithAndWithoutImages.productID = productID
        self.navigationController?.pushViewController(reviewsWithAndWithoutImages, animated: true)
    }
    
    func handleCollectionsPage(collectionID : String) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let collectionProductListing = storyboard.instantiateViewController(withIdentifier: "CollectionProductListingVC") as! CollectionProductListingVC
        collectionProductListing.hidesBottomBarWhenPushed = true
        collectionProductListing.collectionId = collectionID
        collectionProductListing.isSponsred = false
        self.navigationController?.pushViewController(collectionProductListing, animated: true)
    }
    
    func productLayoutCollectionList(collectionId: String, collectionName: String) {
        let storyboard = AppStoryboard.HomeCollection.instance
        let productCollectionVC = storyboard.instantiateViewController(withIdentifier: "ProductLayoutCollectionVC") as! ProductLayoutCollectionVC
        productCollectionVC.hidesBottomBarWhenPushed = true
        productCollectionVC.collectionId = collectionId
        productCollectionVC.collectionName = collectionName
        self.navigationController?.pushViewController(productCollectionVC, animated: true)
    }
    
    func openCollectionCategotyListing(collectionId : String) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let categoryVC = storyboard.instantiateViewController(withIdentifier: "PopularCategoriesVC") as! PopularCategoriesVC
        categoryVC.hidesBottomBarWhenPushed = true
        categoryVC.categoryId = collectionId
        self.navigationController?.pushViewController(categoryVC, animated: true)
    }
    
    func openBrowseshopListingPage(notificationID : String) {
        let storyboard = AppStoryboard.CategorySearch.instance
               let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "ShopCollectionVC") as! ShopCollectionVC
         mainCategoryVC.collectionID = notificationID
         mainCategoryVC.isCollectionTypeShop = true
         mainCategoryVC.hidesBottomBarWhenPushed = true
         self.navigationController?.pushViewController(mainCategoryVC, animated: true)
    }
    
    func openBrandsListingPage(notificationID : String,isBrandType : Bool) {
        let storyboard = AppStoryboard.Main.instance
        let brandListVC = storyboard.instantiateViewController(withIdentifier: "BrandListVC") as! BrandListVC
        brandListVC.hidesBottomBarWhenPushed = true
        brandListVC.collectionID = notificationID
        brandListVC.isCollectionTypeBrands = true
        self.navigationController?.pushViewController(brandListVC, animated: true)
    }
    
    func openFaqPage(selectedId: String) {
        let storyboard = AppStoryboard.FaQModule.instance
        let faQVC = storyboard.instantiateViewController(withIdentifier: "FaQViewController") as! FaQViewController
        faQVC.seletedId = selectedId
        faQVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(faQVC, animated: true)
    }
    
    func openFaqDetailsPage(faQCellVm: HomePageFaqsCellViewModel?) {
        let storyboard = AppStoryboard.Main.instance
        let faQDetailsVC = storyboard.instantiateViewController(withIdentifier: "FaqDetailsViewController") as! FaqDetailsViewController
        faQDetailsVC.faQDetailsVm = faQCellVm
        faQDetailsVC.modalTransitionStyle = .crossDissolve
        faQDetailsVC.modalPresentationStyle = .overFullScreen
        self.navigationController?.present(faQDetailsVC, animated: true, completion: nil)
    }
    
    func openClientReviewDetailsPage(clientReviewCellVm: TestimonialsCellViewModel?) {
        let storyboard = AppStoryboard.Main.instance
        let clientReviewVC = storyboard.instantiateViewController(withIdentifier: "ClientReviewViewController") as! ClientReviewViewController
        clientReviewVC.modalTransitionStyle = .crossDissolve
        clientReviewVC.modalPresentationStyle = .overFullScreen
        clientReviewVC.clientReviewVm = clientReviewCellVm
        self.navigationController?.present(clientReviewVC, animated: true, completion: nil)
    }
    
    func showRewardPointView(delegate : RewardPointsViewControllerDelegate, rewardPointModel: RewardsPointsViewModel?)  {
        let storyboard = AppStoryboard.PaymentDetails.instance
        guard let vc = storyboard.instantiateViewController(withIdentifier: "RewardPointsViewController") as? RewardPointsViewController else { return }
        vc.delegate = delegate
        vc.rewardPoint = rewardPointModel
        vc.modalTransitionStyle = .coverVertical
        self.navigationController?.present(vc, animated: true, completion: nil)
    }
    
    func handleContactusPage() {
        let storyboard = AppStoryboard.ContactUs.instance
        let contactVC = storyboard.instantiateViewController(withIdentifier: "ContactUsViewController") as! ContactUsViewController
        contactVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(contactVC, animated: true)
    }
    
    func handleNotificationPage() {
        self.tabBarController?.selectedIndex = 3
//        let storyboard = AppStoryboard.UserNotification.instance
//        let notificationVC = storyboard.instantiateViewController(withIdentifier: "MainNotificationVC") as! MainNotificationVC
//        notificationVC.hidesBottomBarWhenPushed = true
//        self.navigationController?.pushViewController(notificationVC, animated: true)
    }
    
    func handleDefaultNotificationPage() {
        let storyboard = AppStoryboard.Main.instance
        let mainTabVC = storyboard.instantiateViewController(withIdentifier: "MainTabBarVC") as! MainTabBarVC
        mainTabVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainTabVC, animated: true)
    }
    
    func openBlogDetailsPage(blogID : String,blogName : String) {
        let storyboard = AppStoryboard.Main.instance
        let blogDetailsVC = storyboard.instantiateViewController(withIdentifier: "BloggingViewController") as! BloggingViewController
        blogDetailsVC.hidesBottomBarWhenPushed = true
        blogDetailsVC.blogID = blogID
        self.navigationController?.pushViewController(blogDetailsVC, animated: true)
        
    }
    
    func openpickupAddressListing(pickupaddressListModel: [PickUpAddressCellViewModel], pickupBy: String, delegate: SelectTimeSlotDelegate?, cellVM: PickupSummarySectionViewModels) {
        let storyboard = AppStoryboard.ShippingAddress.instance
        let pickupaddressVC = storyboard.instantiateViewController(withIdentifier: "PIckupAddressListVC") as! PIckupAddressListVC
        pickupaddressVC.addressList = pickupaddressListModel
        pickupaddressVC.productListVM = cellVM
        pickupaddressVC.delegate = delegate
        pickupaddressVC.pickupTypeStr = pickupBy
        self.navigationController?.pushViewController(pickupaddressVC, animated: true)
    }

    func prsentUserAuthPage() {
       let userAuthStoryBoard = AppStoryboard.UserAuthentication.instance
       let userauthNav = userAuthStoryBoard.instantiateInitialViewController() as! UserAuthNavigation
       self.present(userauthNav, animated: true, completion: nil)
    }
    
    func prsentUserLoginPage() {
        let userAuthStoryBoard = AppStoryboard.UserAuthentication.instance
        let userauthNav = userAuthStoryBoard.instantiateInitialViewController() as! UserAuthNavigation
        let mainPageVC = userAuthStoryBoard.instantiateViewController(withIdentifier: "MainPageVC") as! MainPageVC
        let loginVC = userAuthStoryBoard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        userauthNav.viewControllers = [mainPageVC, loginVC]
        self.present(userauthNav, animated: true, completion: nil)
    }
    
    func prsentUserLoginSignUpPage() {
        let userAuthStoryBoard = AppStoryboard.UserAuthentication.instance
        let userauthNav = userAuthStoryBoard.instantiateInitialViewController() as! UserAuthNavigation
        let mainPageVC = userAuthStoryBoard.instantiateViewController(withIdentifier: "MainPageVC") as! MainPageVC
        let registerVC = userAuthStoryBoard.instantiateViewController(withIdentifier: "RegisterViewController") as! RegisterViewController
        userauthNav.viewControllers = [mainPageVC, registerVC]
        self.present(userauthNav, animated: true, completion: nil)
    }
    
    func presentLoginPage() {
        let userAuthStoryBoard = AppStoryboard.UserAuthentication.instance
        let userauthNav = userAuthStoryBoard.instantiateInitialViewController() as! UserAuthNavigation
        let loginVC = userAuthStoryBoard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        userauthNav.viewControllers = [loginVC]
        self.present(userauthNav, animated: true, completion: nil)
    }
    
    
    func openVarientsOptionsPage(optionsVM: [OptionRows] = [],productDetailVM: WishListProductsModel?, currency: String?, delegate: SelectedProductOptionsDelegate?) {
        let productDetailsStoryBoard = AppStoryboard.Product.instance
        let optionsViewController = productDetailsStoryBoard.instantiateViewController(withIdentifier: "OptionsVarientViewController") as! OptionsVarientViewController
        optionsViewController.productDetail = productDetailVM
        optionsViewController.currency = currency ?? ""
        optionsViewController.delegate = delegate
        optionsViewController.variantsOptions = optionsVM
        self.navigationController?.pushViewController(optionsViewController, animated: true)
    }
    
    func showCountryPickerView(delegate : CountryPickerViewControllerDelegate, selectedIndex : Int, isSearchType: SearchAddressType, searchArray: [LocationData])  {
        let storyBoard = AppStoryboard.ShippingAddress.instance
        guard let vc = storyBoard.instantiateViewController(withIdentifier: "CountryPickerViewController") as? CountryPickerViewController else { return }
        vc.delegate = delegate
        vc.selectedIndex = selectedIndex
        vc.isSearchType = isSearchType
        vc.addressSearchArray = searchArray
        vc.modalTransitionStyle = .coverVertical
        self.present(vc, animated: true, completion: nil)
    }
    
    func openProductOtherInfoPage(productInfo: SingleProductModel?) {
        let productDetailsStoryBoard = AppStoryboard.Product.instance
        let otherInfoVC = productDetailsStoryBoard.instantiateViewController(withIdentifier: "ProductOtherInfoVC") as! ProductOtherInfoVC
        otherInfoVC.productDetailsInfo = productInfo
        self.navigationController?.pushViewController(otherInfoVC, animated: true)
    }
    
//    func openRegisterView(isNavigationBarHidden: Bool = false) {
//        let storyboard = AppStoryboard.UserAuthentication.instance
//        let VC = storyboard.instantiateViewController(withIdentifier: "RegisterViewController") as! RegisterViewController
//        navigationController?.navigationBar.isHidden = isNavigationBarHidden
//        self.navigationController?.pushViewController(VC, animated: true)
//    }
    
    func openRegisterView(isNavigationBarHidden: Bool = false,isNavigatMain: Bool = false) {
            let storyboard = AppStoryboard.UserAuthentication.instance
            let VC = storyboard.instantiateViewController(withIdentifier: "RegisterViewController") as! RegisterViewController
            navigationController?.navigationBar.isHidden = isNavigationBarHidden
            VC.navigateMain = isNavigatMain
            self.navigationController?.pushViewController(VC, animated: true)
        }
    
    
    
    
    
    
    func makeUserLogoutAndPushToLogin() {
        UserDeafultData.loginToken = nil
        UserDeafultData.currencyCode = nil
        self.prsentUserLoginPage()
    }
    
    var isPresentModally: Bool {
        if let index = navigationController?.viewControllers.firstIndex(of: self), index > 0 {
            return false
        } else if presentingViewController != nil {
            return true
        } else if let navigationController = navigationController, navigationController.presentingViewController?.presentedViewController == navigationController {
            return true
        } else if let tabBarController = tabBarController, tabBarController.presentingViewController is UITabBarController {
            return true
        } else {
            return false
        }
    }
}

extension UINavigationController {
    public func hasViewController(ofKind kind: AnyClass) -> UIViewController? {
        return self.viewControllers.first(where: {$0.isKind(of: kind)})
    }
}



