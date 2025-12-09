import UIKit

class DownloadListViewController: BaseVC {
    
    //MARK:- IBOutlets
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var headerView: NavigationHeaderView!
    var page = 1
    private var isLoadingList : Bool = false
    
    //MARK:- Variables
    
    private lazy var viewModel: DownloadViewModel = { [unowned self] in
        return DownloadViewModel(withDelegate: self)
    }()
    
    private lazy var downloadUrlManager  = { return UserVM() }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNavigationUI()
        _registertableViewCell()
        self.setupHeaderView()
        _apiCalls()
        
    }
    
    //MARK:- SetupView
    private func _setupNavigationUI() {
        self.updateLoadingView(showLoading: false)
        navigationItem.title = "app_downloads".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
            headerView.delegate = self
            headerView.setTitleHeader(title: "app_downloads")
        }

   
    
    private func _registertableViewCell() {
        tableView.register(DownloadTableViewCell.nib, forCellReuseIdentifier: DownloadTableViewCell.identifier)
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
    
    //MARK:- API Call
    
    private func _apiCalls() {
        viewModel.fetchDownloadList(page: self.page, isApiHitFirstTime: true)
    }
    
    private func _openDownloadFileListingView(model: [DownloadCellViewModel]?, type: DownloadType, op_id: String) {
        let storyboard = AppStoryboard.Downloads.instance
        let downloadVC = storyboard.instantiateViewController(withIdentifier: "FileListViewController") as! FileListViewController
        downloadVC.modalTransitionStyle = .crossDissolve
        downloadVC.modalPresentationStyle = .overFullScreen
        downloadVC.downloadFiles = model ?? []
        downloadVC.downloadType = type
        downloadVC.op_id = op_id
        downloadVC.delegate = self
        self.navigationController?.present(downloadVC, animated: false, completion: nil)
    }
    
  
}

//MARK:- Tableview Delegate Methods

extension DownloadListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK:- Tableview Data Source Method

extension DownloadListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.digitalsProductsDownloadsCellVm.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: DownloadTableViewCell.identifier, for: indexPath) as! DownloadTableViewCell
        
        cell.isSeletedFileDownload = { model in
            if model.linkDownload {
                self._openDownloadFileListingView(model: self.viewModel.digitalsProductsDownloadsCellVm[model.index].links, type: .link, op_id: self.viewModel.digitalsProductsDownloadsCellVm[model.index].op_id ?? "")
            } else {
                self._openDownloadFileListingView(model: self.viewModel.digitalsProductsDownloadsCellVm[model.index].files, type: .file, op_id: self.viewModel.digitalsProductsDownloadsCellVm[model.index].op_id ?? "")
    
            }
        }
        cell.downloadBtn.tag = indexPath.row
        cell.fileBtnPress.tag = indexPath.row
        cell.linkBtnPress.tag = indexPath.row
        cell.setupView(model: viewModel.digitalsProductsDownloadsCellVm[indexPath.row])
        cell.selectionStyle = .none
        return cell
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
            if self.viewModel.digitalsProductsDownloadsCellVm.count <= 1{
                return
            }
            if self.page >= self.viewModel.downloadDetails?.pageCount?.toInt ?? 0 {
                return
            } else {
                isLoadingList = true
                self.page = self.page + 1
                self.updateLoadingView(showLoading: true)
                self.viewModel.fetchDownloadList(page: self.page, isApiHitFirstTime: false)
            }
        }
    }
}

extension DownloadListViewController: FileListViewControllerDelegate {
    func fileDownload(_class: FileListViewController, downloadFiles: [DownloadCellViewModel]?, type: DownloadType, fileId: String?) {
        switch type {
        case .link:
            getDownloadUrl(orderId: fileId ?? "", linkId: downloadFiles?.first?.linkId ?? "")
        case .file:
            getTempToken(downloadUrl: downloadFiles?.first?.downloadUrl, downloadableCount: downloadFiles?.first?.downloadableFileCount ?? "", downloadTimes: downloadFiles?.first?.fileDownloadTimes ?? "")
        }
    }
    
    
}

//MARK:- View Model Delegate

extension DownloadListViewController: DownloadViewModelDelegate  {
    func refershDownloadList() {
        Utils.hideLoading()
        self.updateLoadingView(showLoading: false)
        tableView.reloadData()
    }
    
    func fetchDownloadProductsList(_viewModel: DownloadViewModel, didFetchDownloadItemSuccesfully message: String, indexPaths: [IndexPath]) {
         Utils.hideLoading()
        self.updateLoadingView(showLoading: false)
        tableView.performUsingPresentationValues {
            self.tableView.insertRows(at: indexPaths, with: .none)
        }
        if viewModel.digitalsProductsDownloadsCellVm.count == 0  {
            Utils.addEmptyIndicationView(inView: self.tableView, emptyMsgText: "app_you_have_no_recent_downloads_yet".localized)
        } else {
            Utils.removeEmptyIndicationView(inView: self.tableView)
        }
    }
    
    func fetchDownloadProductList(_viewModel: DownloadViewModel, didGetError error: YKApiError) {
         Utils.hideLoading()
        self.updateLoadingView(showLoading: false)
        if viewModel.digitalsProductsDownloadsCellVm.count == 0  {
            Utils.addEmptyIndicationView(inView: self.tableView, emptyMsgText: "app_you_have_no_recent_downloads_yet".localized)
        } else {
            Utils.removeEmptyIndicationView(inView: self.tableView)
        }
       // self.showToast(withMessage: error.localizedDescription)
    }
}


//MARK:- API Calls for Download Digital Products

extension DownloadListViewController {
    
    func getDownloadUrl(orderId: String, linkId: String) {
        Utils.showLoading(forTargetVC: self)
        downloadUrlManager.getDownloadLink(linkId: linkId, orderId: orderId) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    let linkurl = self.downloadUrlManager.aggrementUrl?.link
                    if let url = URL(string: linkurl ?? ""), UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url, options: [:])
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 2) {
                            self.navigationController?.popViewController(animated: false)
                        }
                    }
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    
    func getTempToken(downloadUrl: String?, downloadableCount: String, downloadTimes: String) {
        Utils.showLoading(forTargetVC: self)
        downloadUrlManager.getTempToken { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    let tempId = self.downloadUrlManager.aggrementUrl?.tempToken
                    let userId = UserDeafultData.UserID
                    let downloadUrl = "\(downloadUrl ?? "")&ttk=\(tempId ?? "")&user_id=\(userId ?? "")"
                    if let count = downloadableCount.emptyIsNIL, count != downloadTimes {
                        if let url = URL(string: downloadUrl), UIApplication.shared.canOpenURL(url) {
                            UIApplication.shared.open(url, options: [:])
                            DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 1) {
                                self.navigationController?.popViewController(animated: false)
                            }
                        }
                    } else {
                        self.showToast(withMessage: "app_app_reached_download_limit".localized)
                    }
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
}
extension DownloadListViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
