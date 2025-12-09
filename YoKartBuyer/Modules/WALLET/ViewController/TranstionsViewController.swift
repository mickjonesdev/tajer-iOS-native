import UIKit

class TranstionsViewController: UIViewController {
   
    //MARK:- IBoulets
    @IBOutlet weak var transtionstableView: UITableView!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!

    lazy var viewModel: TransactionsViewModel = { [unowned self] in
        return TransactionsViewModel(withDelegate: self)
        }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .lightGrayColor
        self.transtionstableView.backgroundColor = .lightGrayColor
        self.updateLoadingView(showLoading: false)
        _registertableViewCell()
        NotificationCenter.default.addObserver(self, selector: #selector(self.refershTranstionList), name: .refershTranscations, object: nil)
        viewModel.fetchTransactionsList(transactionType: Transactions.allTransactionsList.type)
    }
    func refershList() {
        viewModel.allTrnastionsCellVMs.removeAll()
        viewModel.fetchTransactionsList(transactionType: Transactions.allTransactionsList.type)
    }
    @objc func refershTranstionList(notificationData: NSNotification) {
        viewModel.allTrnastionsCellVMs.removeAll()
        viewModel.fetchTransactionsList(transactionType: Transactions.allTransactionsList.type)
    }
    
    private func _registertableViewCell() {
        transtionstableView.register(UINib.init(nibName: "TranstionsTableViewCell", bundle: nil), forCellReuseIdentifier: "TranstionsTableViewCell")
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

//MARK:- TableView Delegate Method

//extension TranstionsViewController: UITableViewDelegate {
////    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
////        return UITableView.automaticDimension
////    }
//    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
//        return UITableView.automaticDimension
//    }
//
//}

//MARK:- TableView DataSource Methods
extension TranstionsViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.allTrnastionsCellVMs.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TranstionsTableViewCell", for: indexPath) as! TranstionsTableViewCell
        let currency = viewModel.controller.allTranscationsList?.currencySymbol ?? ""
        cell.setupView(model: viewModel.allTrnastionsCellVMs[indexPath.row], currency: currency)
        cell.selectionStyle = .none
        cell.contentView.backgroundColor = .lightGrayColor
        return cell
    }
    
    
     func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let lastSectionIndex = tableView.numberOfSections - 1
        let lastRowIndex = tableView.numberOfRows(inSection: lastSectionIndex) - 1
         if !tableView.isEditing && indexPath.section == lastSectionIndex && indexPath.row == lastRowIndex && viewModel.allTrnastionsCellVMs.count < (viewModel.trancationDetails?.recordCount?.toInt ?? 0) {
             self.updateLoadingView(showLoading: true)
            viewModel.fetchNextPageTranscations(type: Transactions.allTransactionsList.type)
        }
    }
    
    
    func scrollViewWillBeginDecelerating(_ scrollView: UIScrollView) {
        if (transtionstableView?.isEditing == false) && scrollView.isOnBottom && self.view.frame.size.height < self.transtionstableView?.contentSize.height ?? 0 {
            self.updateLoadingView(showLoading: true)
            viewModel.fetchNextPageTranscations(type: Transactions.allTransactionsList.type)
        } else {
            self.updateLoadingView(showLoading: false)
        }
    }
}


//MARK:- View Model Delegate Methods

extension TranstionsViewController: TransactionsViewModelDelegate {
    func withDrawPayouts(_manager: TransactionsViewModel, didFetchPayoutMethodsSucessfully message: String) {
        print("")
    }
    
    func fetchAllTransactionsList(_viewModel: TransactionsViewModel, didFetchTranstionListSucessfully newindexPaths: [IndexPath]) {
        self.updateLoadingView(showLoading: false)
        transtionstableView.performUsingPresentationValues {
            self.transtionstableView.insertRows(at: newindexPaths, with: .none)
        }
    }
    
    func fetchTransactionsList(_viewModel: TransactionsViewModel, didGetError error: YKApiError) {
        //self.showToast(withMessage: error.localizedDescription)
        Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_wallet_transaction_yet".localized)
        Utils.hideLoading()
        self.updateLoadingView(showLoading: false)
        let viewControllers = (((parent as? UIPageViewController)?.viewControllers?.first as? TranstionsViewController)?.parent?.navigationController)?.viewControllers
         var index = 1
        if (viewControllers?.count ?? 0) > 0 {
           if (viewControllers?.count ?? 0) > 2 {
                index = 2
            }
            
            if let vc = viewControllers?[index] as? MainWalletTranstionVC {
                vc.currencySymbol = viewModel.trancationDetails?.currencySymbol ?? AppCurrency
                vc.walletBanceValueLbl.text = (viewModel.trancationDetails?.displayUserWalletBalance ?? "\(vc.currencySymbol)0.0")
                vc.lblAvailableBalanceWithdraw.text = (viewModel.trancationDetails?.withdrawlRequestAmount ?? "\(vc.currencySymbol)0.0")
            }
        }
        
    }
    
    func refershTranscationList() {
        
        let viewControllers = (((parent as? UIPageViewController)?.viewControllers?.first as? TranstionsViewController)?.parent?.navigationController)?.viewControllers
        
        var index = 1
        if (viewControllers?.count ?? 0) > 0 {
            if (viewControllers?.count ?? 0) > 2 {
                index = 2
            }
            if let vc = viewControllers?[index] as? MainWalletTranstionVC {
                vc.currencySymbol = viewModel.trancationDetails?.currencySymbol ?? AppCurrency
                vc.walletBanceValueLbl.text = (viewModel.trancationDetails?.displayUserWalletBalance ?? "\(vc.currencySymbol)0.0")
                vc.lblAvailableBalanceWithdraw.text = (viewModel.trancationDetails?.withdrawlRequestAmount ?? "\(vc.currencySymbol)0.0")
            }
        }
        self.updateLoadingView(showLoading: false)
        Utils.hideLoading()
        
        if viewModel.allTrnastionsCellVMs.count == 0 {
            Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_wallet_transaction_yet".localized)
        } else {
            Utils.removeEmptyIndicationView(inView: self.view)
            transtionstableView.reloadData()
        }
    }
}
