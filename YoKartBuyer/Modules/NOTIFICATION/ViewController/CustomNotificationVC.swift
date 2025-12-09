import UIKit

class CustomNotificationVC: BaseVC {
    weak var showHideLoaderDelegate:ShowHideLoaderDelegate?
    //Private Method
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    var customNotificationList : [Pnotifications] = []
    var page = 1
    private var isLoadingList : Bool = false
    
    //MARK:- IBOulets
    @IBOutlet weak var customNotificationTblView: UITableView!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        customNotificationTblView.backgroundColor = .clear//.lightGrayColor
        updateLoadingView(showLoading: false)
        customNotificationsAPI(pagenumber : 1,isApiHitFirstTime : true)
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
}

//MARK:- Tableview Methods

extension CustomNotificationVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return customNotificationList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CustomNotificationCell", for: indexPath) as! CustomNotificationCell
        cell.selectionStyle = .none
        cell.headerTxt.text = customNotificationList[indexPath.row].pnotification_title
        cell.descTxt.text = customNotificationList[indexPath.row].pnotification_description
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
           return UITableView.automaticDimension
    }
       
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let notificationData = customNotificationList[indexPath.row]
        NotificationHandler.shared.customNotificationInAppHandling(notificationType: "", notificationurl: notificationData.urlDetail?.url ?? "", notificationId: notificationData.urlDetail?.recordId ?? "", notificationUrlType: notificationData.urlDetail?.urlType?.toInt ?? 0, collectionType: notificationData.urlDetail?.collectionType?.toInt ?? 0)
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
            
            if self.viewModel.customNoticationList?.pnotifications?.count ?? 0 <= 1{
                return
            }
            if self.page >= self.viewModel.customNoticationList?.total_pages?.toInt ?? 0 {
                return
            } else {
                isLoadingList = true
                self.page = self.page + 1
                self.updateLoadingView(showLoading: true)
                self.customNotificationsAPI(pagenumber: self.page, isApiHitFirstTime: false)
            }
        }
    }
}
//MARK:- API Method

extension CustomNotificationVC {
    func customNotificationsAPI(pagenumber : Int,isApiHitFirstTime : Bool){
        if isApiHitFirstTime {
            //Utils.showLoading(forTargetVC: self)
            self.showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        }
        viewModel.customPushNotification(page: pagenumber){ (success, message, error) in
            //Utils.hideLoading(forTargetVC: self)
            self.updateLoadingView(showLoading: false)
            self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
            if error == nil{
                if success{
                    guard let notificationObjs = self.viewModel.customNoticationList?.pnotifications else{return}
                    self.customNotificationList.append(contentsOf: notificationObjs)
                    self.customNotificationTblView.reloadData()
                    if self.viewModel.customNoticationList?.pnotifications?.count == 0 {
                        self.updateLoadingView(showLoading: false)
                        //Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_notification_yet".localized)
                        self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: "app_you_have_no_notification_yet".localized)
                    } else {
                        self.updateLoadingView(showLoading: false)
                       // Utils.removeEmptyIndicationView(inView: self.view)
                        self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
                    }
                } else {
                    self.updateLoadingView(showLoading: false)
                    //Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_notification_yet".localized)
                            
                    self.showHideLoaderDelegate?.showHideLoader(isloading: false, message:"app_you_have_no_notification_yet".localized)
                }
            }
        }
    }
}

