import UIKit

class OrderListVC: BaseVC {
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    @IBOutlet weak var orderListTblview: UITableView!
    //@IBOutlet weak var sortingBtn: MSBButton!
    @IBOutlet weak var viewSearch: MSBView!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    
    @IBOutlet weak var layoutheightViewSearch: NSLayoutConstraint!
    @IBOutlet weak var searchBar: UISearchBar!
  //  @IBOutlet weak var txtFldSearch: UITextField!
    @IBOutlet weak var btnFilter: UIButton!
    @IBOutlet weak var vwHeader2: UIView!
    @IBOutlet weak var vwHeader1: UIView!
    //MARK:- VARIABLES
    var orderListData  : [OrdersListModel] = []
    var page = 1
    private var isLoadingList : Bool = false
    var isfetchOrderListFirstTime: Bool = false
    var orderStatus = ""
    var orderID = ""
    var orderNumber = ""
    var isFromOrderPlaced = false
    @IBOutlet weak var VwFilter: MSBView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
         _setupUI()
        _registerTableViewCell()
        //_setupNaviagtionView()
        NotificationCenter.default.addObserver(self, selector: #selector(buttonSelected), name: Notification.Name("orderVC"), object: nil)
        if isFromOrderPlaced {
            layoutheightViewSearch.constant = 0
            self.viewSearch.isHidden = true
            self.btnFilter.isHidden = true
            self.viewOrderItems()
        }else{
            orderListApi(page: 1, isApiHitFirstTime: true, status: orderStatus, Search: "")
        }
        view.backgroundColor = hexStringToUIColor(hex: "EEEEEE")
        VwFilter.isHidden = true
        VwFilter.backgroundColor = .redThemeColor
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
         
     
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
           
        }
    
    @IBAction func actionBack(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
    private func _registerTableViewCell() {
        orderListTblview.register(UINib.init(nibName: "orderListCellxib", bundle: nil), forCellReuseIdentifier: "orderListCellxib")
    }
    
    private func _setupNaviagtionView() {
        self.navigationItem.title = "app_my_order".localized
        
        
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
         navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
    }
    
//    @IBAction func actionSearch(_ sender: Any) {
//        orderListData.removeAll()
//        orderListApi(page: 1, isApiHitFirstTime: true, status: orderStatus, Search: txtFldSearch.text ?? "")
//
//
//    }
    private func _setupUI(){
        searchBar.searchTextField.borderStyle = .none
        updateLoadingView(showLoading: false)
        orderListTblview.layer.cornerRadius = 6
       orderListTblview.backgroundColor = hexStringToUIColor(hex: "EEEEEE")
        //sortingBtn.backgroundColor = .buttonbagroundColor
        vwHeader1.backgroundColor = UIColor.headerBlackColor
        vwHeader2.backgroundColor = UIColor.white
        if isFromOrderPlaced{
            lblHeaderTitle?.attributedText = "#\(orderNumber)".localized.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!)
        }else{
            lblHeaderTitle?.attributedText = "app_my_order".localized.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!)
        }
        
        
        
        btnFilter.tintColor = UIColor.black
        btnFilter.titleLabel?.font = UIFont.appFont(.NunitoSansMedium, size: 14.0)
        btnFilter.setTitle("app_filter".localized, for: .normal)
       // txtFldSearch.placeholder = "app_search_by_order_id_product_name".localized
//        searchBar.placeholder = "app_search_by_order_id_product_name".localized
//        searchBar.delegate = self
        let textFieldInsideUISearchBar = searchBar.value(forKey: "searchField") as? UITextField
        textFieldInsideUISearchBar?.placeholder = "app_search_by_order_id_product_name".localized
  //    textFieldInsideUISearchBar?.becomeFirstResponder()
        searchBar.delegate = self
        textFieldInsideUISearchBar?.backgroundColor = .white
        textFieldInsideUISearchBar?.textColor = UIColor.black
        textFieldInsideUISearchBar?.font = textFieldInsideUISearchBar?.font?.withSize(13)
        
        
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
    
    @objc func buttonSelected(notification : Notification){
        orderListData.removeAll()
        orderListApi(page: 1, isApiHitFirstTime: true, status: orderStatus, Search: "")
    }

    @IBAction func sortingBtnPress(_ sender: Any) {
        let storyBoard = AppStoryboard.OrderDetails.instance
        let statusVC = storyBoard.instantiateViewController(withIdentifier: "OrderStatusViewController") as!  OrderStatusViewController
        statusVC.delegate = self
        statusVC.seletedStatus = orderStatus
        statusVC.orderStatusList = viewModel.orderListResponse?.orderStatuses ?? []
        statusVC.modalTransitionStyle = .coverVertical
        self.present(statusVC, animated: true, completion: nil)
    }
  
}

extension OrderListVC: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        orderListData.removeAll()
        
        if searchText == "" {
            orderListApi(page: 1, isApiHitFirstTime: true, status: orderStatus, Search: searchText )
            //self.searchBar.endEditing(true)
            DispatchQueue.main.async {
                searchBar.resignFirstResponder()
            }
            
        }
        
    }
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        orderListData.removeAll()
        
        guard let text = searchBar.text?.emptyIsNIL else {
            return
        }
        orderListApi(page: 1, isApiHitFirstTime: true, status: orderStatus, Search: text )
        //self.searchBar.endEditing(true)
    }
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        
    }
    
}
    

//MARK:- Tableview Methods

extension OrderListVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        //return viewModel.orderListResponse?.orders?.count ?? 0
        if isFromOrderPlaced{
            return self.viewModel.orderViewResponse?.childOrderDetail?.count ?? 0
        }else{
            return orderListData.count
        }
       
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "orderListCellxib") as! orderListCellxib
        if isFromOrderPlaced{
            if let childProducts = self.viewModel.orderViewResponse?.childOrderDetail?[indexPath.row]{
                cell.setupView(orderChildResponse: childProducts)
            }
        }else{
            let orderResponse = orderListData[indexPath.row]
            cell.setupView(orderResponse: orderResponse)
        }
       // cell.shippedViewLbl.textColor = hexStringToUIColor(hex: color!)
        cell.viewCompleteOrderClouser = { [unowned self] orderId,orderNumber,isFromOrderPlaced in
            let storyboard = UIStoryboard(name: "orders", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "OrderListVC")as!OrderListVC
            vc.isFromOrderPlaced = isFromOrderPlaced
            vc.orderID = orderId ?? ""
            vc.orderNumber = orderNumber ?? ""
            self.navigationController?.pushViewController(vc, animated: true)
        }
         cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.OrderDetails.instance
        let orderDetVC = storyboard.instantiateViewController(withIdentifier: "OrderDetailsViewController") as!  OrderDetailsViewController
        if isFromOrderPlaced{
            guard let orderID = self.viewModel.orderViewResponse?.childOrderDetail?[indexPath.row].order_id else { return }
            guard let productId = self.viewModel.orderViewResponse?.childOrderDetail?[indexPath.row].op_id else { return }
            guard let inVoiceNumber = self.viewModel.orderViewResponse?.childOrderDetail?[indexPath.row].op_invoice_number else { return }
            orderDetVC.orderId = orderID
            orderDetVC.productId = productId
            orderDetVC.invoiceNumber = inVoiceNumber
        }else{
            guard let orderID = orderListData[indexPath.row].order_id else { return }
            guard let productId = orderListData[indexPath.row].op_id else { return }
            guard let inVoiceNumber = orderListData[indexPath.row].op_invoice_number else { return }
            orderDetVC.orderId = orderID
            orderDetVC.productId = productId
            orderDetVC.invoiceNumber = inVoiceNumber
        }
        self.navigationController?.pushViewController(orderDetVC, animated: true)
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if !isFromOrderPlaced{
            if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
                
                if self.viewModel.orderListResponse?.orders?.count ?? 0 <= 1{
                    return
                }
                if self.page >= self.viewModel.orderListResponse?.pageCount?.toInt ?? 0 {
                    return
                } else {
                    isLoadingList = true
                    self.page = self.page + 1
                    self.updateLoadingView(showLoading: true)
                    self.orderListApi(page: self.page, isApiHitFirstTime: false, status: self.orderStatus, Search: searchBar.text ?? "")
                }
            }
        }
    }
}


//Mark:- Api Method

extension OrderListVC {
    func orderListApi(page : Int,isApiHitFirstTime : Bool,status: String,Search:String){
        if isApiHitFirstTime {
            Utils.showLoading(forTargetVC: self)
        }
        viewModel.orderListing(page: page, status: status, search: Search){ (success, message, error) in
            self.isfetchOrderListFirstTime = true
            self.updateLoadingView(showLoading: false)
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success{
                    guard let ordersObjs = self.viewModel.orderListResponse?.orders else{return}
                    self.orderListData.append(contentsOf: ordersObjs)
                    self.orderListTblview.reloadData()
                    if self.viewModel.orderListResponse?.orders?.count == 0 {
                        if self.isfetchOrderListFirstTime {
                            self.btnFilter.isHidden = false
                        } else {
                            self.btnFilter.isHidden = true
                        }
                        Utils.addEmptyIndicationView(inView: self.orderListTblview, emptyMsgText: "app_you_have_no_recent_order_yet".localized)
                    } else {
                        Utils.removeEmptyIndicationView(inView: self.orderListTblview)
                    }
                } else {
                    if self.isfetchOrderListFirstTime {
                        self.btnFilter.isHidden = false
                    } else {
                        self.btnFilter.isHidden = true
                    }
                    Utils.addEmptyIndicationView(inView: self.orderListTblview, emptyMsgText: "app_you_have_no_recent_order_yet".localized)
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func viewOrderItems(){
        Utils.showLoading(forTargetVC: self)
        viewModel.viewOrder(orderId: self.orderID, productId: ""){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    print(self.viewModel.orderViewResponse?.childOrderDetail?.count ?? 0)
                    self.lblHeaderTitle.text = "#\(self.viewModel.orderViewResponse?.orderDetail?.order_number ?? "")"
                    //self.viewModel.orderViewResponse?.childOrderDetail?.count
                }else{
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
            self.orderListTblview.reloadData()
        }
        
    }
    
}



//MARK:- Order Status Delegate
extension OrderListVC: SeletedOrderStatusDelegate {
    func seltedOrderStatus(_class: OrderStatusViewController, didSelectStatus status: OrderStatuses?) {
        orderStatus = status?.orderstatus_id ?? ""
        if orderStatus == "0"{
            
            VwFilter.isHidden = true
        } else {
            VwFilter.isHidden = false
        }
        _setupUI()
        orderListData.removeAll()
        self.orderListApi(page: 1, isApiHitFirstTime: true, status: orderStatus, Search: searchBar.text ?? "")
    }
}


