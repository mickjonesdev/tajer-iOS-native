import UIKit

class CreditTranscationsVC: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
  
    //MARK:- Variables
    
    private lazy var viewModel: CreditTranscationsViewModel = { [unowned self] in
        return CreditTranscationsViewModel(withDelegate: self)
        }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .lightGrayColor
        self.tableView.backgroundColor = .lightGrayColor
        _registertableViewCell()
        viewModel.fetchTransactionsList(transactionType: Transactions.creditTransactions.type)
        NotificationCenter.default.addObserver(self, selector: #selector(self.refershTranstionList), name: .refershTranscations, object: nil)
    }
    
    @objc func refershTranstionList(notificationData: NSNotification) {
        viewModel.creditTrnastionsCellVMs.removeAll()
        viewModel.fetchTransactionsList(transactionType: Transactions.allTransactionsList.type)
    }
    
    private func _registertableViewCell() {
        self.updateLoadingView(showLoading: false)
        tableView.register(TranstionsTableViewCell.nib, forCellReuseIdentifier: TranstionsTableViewCell.identifier)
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

//extension CreditTranscationsVC: UITableViewDelegate {
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 110
//    }
//    
//}

//MARK:- TableView DataSource Methods
extension CreditTranscationsVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.creditTrnastionsCellVMs.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: TranstionsTableViewCell.identifier, for: indexPath) as! TranstionsTableViewCell
        let currency = viewModel.controller.allTranscationsList?.currencySymbol ?? ""
        cell.setupView(model: viewModel.creditTrnastionsCellVMs[indexPath.row], currency: currency)
        cell.selectionStyle = .none
        cell.contentView.backgroundColor = .lightGrayColor
        return cell
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let lastSectionIndex = tableView.numberOfSections - 1
        let lastRowIndex = tableView.numberOfRows(inSection: lastSectionIndex) - 1
        if !tableView.isEditing && indexPath.section == lastSectionIndex && indexPath.row == lastRowIndex {
            self.updateLoadingView(showLoading: true)
            viewModel.fetchNextPageTranscations(type: Transactions.creditTransactions.type)
        }
    }
    
    func scrollViewWillBeginDecelerating(_ scrollView: UIScrollView) {
        if (tableView?.isEditing == false) && scrollView.isOnBottom && self.view.frame.size.height < self.tableView?.contentSize.height ?? 0 {
            self.updateLoadingView(showLoading: true)
            viewModel.fetchNextPageTranscations(type: Transactions.creditTransactions.type)
        } else {
            self.updateLoadingView(showLoading: false)
        }
    }
}


extension CreditTranscationsVC: CreditTranscationsViewModelDelegate {
    func fetchCreditTransactionsList(_viewModel: CreditTranscationsViewModel, didFetchTranstionListSucessfully newindexPaths: [IndexPath]) {
        self.updateLoadingView(showLoading: false)
        tableView.performUsingPresentationValues {
            self.tableView.insertRows(at: newindexPaths, with: .none)
        }
    }
    
    func fetchTransactionsList(_viewModel: CreditTranscationsViewModel, didGetError error: YKApiError) {
       // self.showToast(withMessage: error.localizedDescription )
        Utils.hideLoading()
        self.updateLoadingView(showLoading: false)
        Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_wallet_transaction_yet".localized)
    }
    
    func refershTranscationList() {
        self.updateLoadingView(showLoading: false)
        Utils.hideLoading()
        
        if viewModel.creditTrnastionsCellVMs.count == 0 {
            Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_wallet_transaction_yet".localized)
        } else {
            Utils.removeEmptyIndicationView(inView: self.view)
            tableView.reloadData()
        }
    }
    
    
}



