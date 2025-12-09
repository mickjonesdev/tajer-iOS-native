import UIKit

class NotificationVC: BaseVC {
    weak var showHideLoaderDelegate:ShowHideLoaderDelegate?
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    //MARK:- Variables
    var notificationList : [Notifications] = []
    var page = 1
    private var isLoadingList : Bool = false
    
    @IBOutlet weak var notificationTblview: UITableView!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
   
    override func viewDidLoad() {
        super.viewDidLoad()
        self.updateLoadingView(showLoading: false)
        NotificationCenter.default.addObserver(self, selector: #selector(self.refreshdata), name: .YKReadAllNotifications, object: nil)
        _setupUI()
    }
    
    @objc func refreshdata() {
         notificationList.removeAll()
           self.page = 1
         userNotificationsAPI(pagenumber: page,isApiHitFirstTime : true)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        userNotificationsAPI(pagenumber: page,isApiHitFirstTime : true)
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        notificationList.removeAll()
        self.page = 1
    }
    
    private func _setupUI(){
        navigationItem.title = "app_notification".localized
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        notificationTblview.tableFooterView = UIView()
        notificationTblview.backgroundColor = .clear//.appBaggroundColor
       // refreshView.delegate = self
       // refreshView.activityIndicator.color = UIColor.appThemeNavigationColor
       // notificationTblview.addPullLoadableView(refreshView, type: .loadMore)
    }
    
    private func updateLoadingView(showLoading: Bool) {
        if showLoading {
            self.paginationLoadingView.isHidden = false
            self.paginationLoadingViewHeightAnchor.constant = 80
            self.paginationLoadingView.activityindicator?.startAnimating()
            
        }else {
            self.paginationLoadingView.isHidden = true
            self.paginationLoadingViewHeightAnchor.constant = 0
            self.paginationLoadingView.activityindicator?.stopAnimating()
        }
    }
    
    //MARK:- Notification Handling
    private func _redirection(indexPath : Int) {
        tabBarController?.tabBar.isHidden = true
        let notifcationData = notificationList[indexPath]
        if notifcationData.unotification_type == "BUYER_ORDER" || notifcationData.unotification_type == "ORDER_PAYMENT_STATUS" || notifcationData.unotification_type == "ORDER_PAYMENT_TRANSFERRED_TO_BANK" {
            let storyboard = AppStoryboard.OrderDetails.instance
            let orderListVC = storyboard.instantiateViewController(withIdentifier: "OrderListVC") as!  OrderListVC
            orderListVC.hidesBottomBarWhenPushed = true
            orderListVC.isFromOrderPlaced = true
            orderListVC.orderID = notifcationData.unotification_data?.orderId ?? ""
            self.navigationController?.pushViewController(orderListVC, animated: true)
            
        } else if (notifcationData.unotification_type == "BUYER_ORDER_STATUS") {
            let storyboard = AppStoryboard.OrderDetails.instance
            let orderDetVC = storyboard.instantiateViewController(withIdentifier: "OrderDetailsViewController") as!  OrderDetailsViewController
            orderDetVC.orderId = notifcationData.unotification_data?.orderId ?? "0"
            orderDetVC.productId = notifcationData.unotification_data?.orderProductId ?? "0"
            orderDetVC.invoiceNumber = notifcationData.unotification_data?.invoiceNumber ?? "0"
            self.navigationController?.pushViewController(orderDetVC, animated: true)
            
        } else if (notifcationData.unotification_type == "ORDER_CANCELLATION_REQUEST" || notifcationData.unotification_type == "CANCELLATION_REQUEST_STATUS" ) {
            let storyboard = AppStoryboard.OrderRequest.instance
            let orderListVC = storyboard.instantiateViewController(withIdentifier: "CancelRequestVC") as!  CancelRequestVC
            orderListVC.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(orderListVC, animated: true)
            
        } else if (notifcationData.unotification_type == "BUYER_RETURN_REQUEST") {
            let storyboard = AppStoryboard.OrderRequest.instance
            let orderListVC = storyboard.instantiateViewController(withIdentifier: "ReturnRequestVC") as!  ReturnRequestVC
            orderListVC.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(orderListVC, animated: true)
        } else if (notifcationData.unotification_type == "BUYER_EXCHANGE_REQUEST") {
            let storyboard = AppStoryboard.OrderRequest.instance
            let orderListVC = storyboard.instantiateViewController(withIdentifier: "ExchangeRequestVC") as!  ExchangeRequestVC
            orderListVC.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(orderListVC, animated: true)
            
        }
        
        
        
        
        
        else if (notifcationData.unotification_type == "REWARD_POINTS") {
//            let storyboard = AppStoryboard.Offres.instance
//            let offersListVC = storyboard.instantiateViewController(withIdentifier: "MainRewardsOfferVC") as! MainRewardsOfferVC
//            offersListVC.hidesBottomBarWhenPushed = true
//            self.navigationController?.pushViewController(offersListVC, animated: true)
            
            let storyboard = AppStoryboard.Offres.instance
            let offersListVC = storyboard.instantiateViewController(withIdentifier: "RewardsListVC") as! RewardsListVC
            offersListVC.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(offersListVC, animated: true)
            
        } else if (notifcationData.unotification_type == "FUNDS_WITHDRAWAL_REQUEST_CHANGED" || notifcationData.unotification_type == "REWARD_POINTS" || notifcationData.unotification_type == "TXN") {
            let storyboard = AppStoryboard.UserWallet.instance
            let walletVC = storyboard.instantiateViewController(withIdentifier: "MainWalletTranstionVC") as!  MainWalletTranstionVC
            walletVC.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(walletVC, animated: true)
        }
          else if notifcationData.unotification_type == "MESSAGE" {
            let storyboard = AppStoryboard.MessageView.instance
            let chattingVC = storyboard.instantiateViewController(withIdentifier: "ChatVC") as! ChatVC
            chattingVC.hidesBottomBarWhenPushed = true
            chattingVC.theredId = notifcationData.unotification_data?.threadId?.toInt ?? 0
            chattingVC.username = notifcationData.unotification_data?.username ?? ""
            self.navigationController?.pushViewController(chattingVC, animated: true)
        }
    }
}

//MARK:- Tableview Method
extension NotificationVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return notificationList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "notificationCell", for: indexPath) as! notificationCell
       // let notificationData = viewModel.userNotifications?.notifications?[indexPath.row]
        if notificationList.count > 0 {
            let notificationData = notificationList[indexPath.row]
            if notificationData.unotification_is_read == "0" {
                cell.notificationMsgTxt.font = UIFont.appFont(DefaultFont.NunitoSansBold, size: 14)
            } else {
                cell.notificationMsgTxt.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14)
            }
            cell.notificationMsgTxt.text = notificationData.unotification_body
            cell.dateTxt.text = notificationData.unotification_date
        }
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let lastSectionIndex = tableView.numberOfSections - 1
         let lastRowIndex = tableView.numberOfRows(inSection: lastSectionIndex) - 1
        if !tableView.isEditing && indexPath.section ==  lastSectionIndex && indexPath.row == lastRowIndex {
            // Add Loading indicator as tableview footer.
            self.updateLoadingView(showLoading: true)
            page = page + 1
            userNotificationsAPI(pagenumber: page, isApiHitFirstTime: false)
        }
    }
    
    func scrollViewWillBeginDecelerating(_ scrollView: UIScrollView) {
        if (notificationTblview?.isEditing == false) && scrollView.isOnBottom && self.view.frame.size.height < self.notificationTblview?.contentSize.height ?? 0 {
            self.updateLoadingView(showLoading: true)
             userNotificationsAPI(pagenumber: page, isApiHitFirstTime: false)
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       
        let notifcationData = notificationList[indexPath.row]
        readNotification(notificationID : notifcationData.unotification_id ?? "", tappedIndexPath: indexPath.row)
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
            
            if self.viewModel.userNotifications?.notifications?.count ?? 0 <= 1{
                return
            }
            if self.page >= self.viewModel.userNotifications?.total_pages?.toInt ?? 0 {
                return
            } else {
                isLoadingList = true
                self.page = self.page + 1
                self.updateLoadingView(showLoading: true)
                self.userNotificationsAPI(pagenumber: self.page, isApiHitFirstTime: false)
            }
        }
    }
}

// MARK:- API Methods
extension NotificationVC {
    func userNotificationsAPI(pagenumber : Int,isApiHitFirstTime : Bool){
        if isApiHitFirstTime {
            //Utils.showLoading(forTargetVC: self)
            self.showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        }
        
        viewModel.userNotification(page: pagenumber){ (success, message, error) in
            self.updateLoadingView(showLoading: false)
            //Utils.hideLoading(forTargetVC: self)
            self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
            if error == nil{
                if success{
                    guard let notificationObjs = self.viewModel.userNotifications?.notifications else{return}
                    self.notificationList.append(contentsOf: notificationObjs)
                    self.notificationTblview.reloadData()
                    READALLCOUNT = self.notificationList.count.toString
                    if self.notificationList.count == 0 {
                        
                        self.updateLoadingView(showLoading: false)
                        //Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_notification_yet".localized)
                        self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: "app_you_have_no_notification_yet".localized)
                    } else {
                      
                        self.updateLoadingView(showLoading: false)
                        //Utils.removeEmptyIndicationView(inView: self.view)
                        self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
                        if let totalUnreadNotificationCount = self.viewModel.userNotifications?.totalUnreadNotificationCount?.toInt{
                            self.showHideLoaderDelegate?.showHideReadAllNotification(isHidden: totalUnreadNotificationCount == 0)
                        }
                        
                    }
                } else {
                    READALLCOUNT = self.notificationList.count.toString
                    if self.notificationList.count == 0 {
                        self.updateLoadingView(showLoading: false)
                        //Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_notification_yet".localized)
                        self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: "app_you_have_no_notification_yet".localized)
                    }
                }
            }
        }
    }
    
    func readNotification(notificationID : String,tappedIndexPath : Int){
        //Utils.showLoading(forTargetVC: self)
        self.showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        viewModel.readNotification(notificationId: notificationID){ (success, message, error) in
            //Utils.hideLoading(forTargetVC: self)
            self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
            if error == nil{
                if success{
                    self._redirection(indexPath : tappedIndexPath)
                } else {
                    self.showAlert(message: message)
                }
            }
        }
    }
}

extension NotificationVC {
    open override func awakeFromNib() {
        super.awakeFromNib()
        navigationController?.view.semanticContentAttribute = .forceRightToLeft
        navigationController?.navigationBar.semanticContentAttribute = .forceRightToLeft
    }
}
