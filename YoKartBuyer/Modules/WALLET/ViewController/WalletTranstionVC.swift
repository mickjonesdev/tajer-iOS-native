import UIKit

class WalletTranstionVC: BaseVC {
    
    private lazy var viewModel: UserVM = {
        return UserVM()
    }()
    
    @IBOutlet weak var totalBalnceKeyLbl: UILabel!
    @IBOutlet weak var walletMoeyLbl: UILabel!
    @IBOutlet weak var withrowBtn: MSBButton!
    @IBOutlet weak var addMoneyBtn: MSBButton!
    @IBOutlet weak var transactionTblView: UITableView!
    @IBOutlet weak var emptyView: UIView!
    @IBOutlet weak var transationsLabel: UILabel!
    @IBOutlet weak var topHeaderView: UIView!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    
    //MARK:- VARIABLES
    var userTranstionsList  : [CreditsListing] = []
    var page = 1
    private var isLoadingList : Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        transactionListApi(page: page, isHitApiFirstTime: true)
        _setupUI()
        setButtonText()
    }
    
    private func _setupUI(){
        self.navigationItem.title = "app_wallet".localized
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        updateLoadingView(showLoading:false)
    }
    
    func setButtonText(){
        topHeaderView.backgroundColor = UIColor.appThemeNavigationColor
        totalBalnceKeyLbl.text = "app_wallet_balance".localized
        withrowBtn.setTitle("app_withdraw".localized, for: .normal)
        addMoneyBtn.setTitle("app_btn_add_Money".localized, for: .normal)
        withrowBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        addMoneyBtn.setTitleColor(UIColor.appThemeNavigationColor, for: .normal)
        withrowBtn.backgroundColor = UIColor.userAunteticationPageColor.withAlphaComponent(0.4)
        addMoneyBtn.backgroundColor = UIColor.buttonTextColor
        totalBalnceKeyLbl.textColor = UIColor.headerTextColor
        walletMoeyLbl.textColor = UIColor.headerTextColor
    }
    
    func setHeaderviewData(){
        walletMoeyLbl.text = (viewModel.transactionList?.currencySymbol)! + "" + (viewModel.transactionList?.userWalletBalance ?? "0.0")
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
    
    @IBAction func withdrawRequestActn(_ sender: Any) {
        if viewModel.transactionList?.userWalletBalance == "0" || viewModel.transactionList?.userWalletBalance == nil {
            self.showAlert(message: "app_you_dont_have_sufficient_wallet_balance".localized)
            return
        }
        
        let storyboard = AppStoryboard.UserWallet.instance
        let withdrawMoneyVC = storyboard.instantiateViewController(withIdentifier: "WithdrawVC") as!  WithdrawVC
        withdrawMoneyVC.walletMoney = (viewModel.transactionList?.userTotalWalletBalance?.toDouble)!
        withdrawMoneyVC.walletAmt = (viewModel.transactionList?.userWalletBalance)!
        withdrawMoneyVC.currencySymbol = viewModel.transactionList?.currencySymbol ?? ""
        withdrawMoneyVC.delegate = self
        self.navigationController?.pushViewController(withdrawMoneyVC, animated: true)
        
    }
    
    @IBAction func addMoneyActn(_ sender: Any) {
        let storyboard = AppStoryboard.UserWallet.instance
        let addMoneyVC = storyboard.instantiateViewController(withIdentifier: "AddMoneyVC") as!  AddMoneyVC
        addMoneyVC.currencySymbol = viewModel.transactionList?.currencySymbol ?? ""
        addMoneyVC.walletMoneyStr = viewModel.transactionList?.userWalletBalance ?? "0.0"
        self.navigationController?.pushViewController(addMoneyVC, animated: true)
    }
}

//MARK:- TableView Methods
extension WalletTranstionVC : UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // return viewModel.transactionList?.creditsListing?.count ?? 0
        return userTranstionsList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "transactionCell", for: indexPath) as! transactionCell
        // let transData = viewModel.transactionList?.creditsListing?[indexPath.row]
        let transData = userTranstionsList[indexPath.row]
        cell.transidValue.text =  transData.utxn_id
        cell.transIdKeyLbl.text = "app_trans_id".localized
        let currencyCode = viewModel.transactionList?.currencySymbol
        if transData.txnPaymentType == "1"{
            cell.transcationType.text = "app_credit".localized + ": "
            cell.transcationValue.text = currencyCode! + "" + (transData.utxn_credit)!
            cell.transcationValue.textColor = UIColor.greemTranstationColor
            cell.transcationType.textColor = UIColor.greemTranstationColor
        }
        else{
            cell.transcationValue.text = currencyCode! + "" + (transData.utxn_debit)!
            cell.transcationValue.textColor = UIColor.redThemeColor
            cell.transcationType.text = "app_debit".localized + ": "
            cell.transcationType.textColor = UIColor.redThemeColor
        }
        
        cell.transcationDate.text = transData.utxn_date
        cell.transcationComment.text = transData.utxn_comments
        cell.transcationStatus.textColor = UIColor.greemTranstationColor
        if transData.utxn_status == "0" {
            cell.transcationStatus.textColor = UIColor.redThemeColor
        }
        else{
            cell.transcationStatus.textColor = UIColor.greemTranstationColor
        }
        cell.transcationStatus.text = transData.utxn_statusLabel
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
            
            if self.viewModel.transactionList?.creditsListing?.count ?? 0 <= 1{
                return
            }
            if self.page >= self.viewModel.transactionList?.pageCount?.toInt ?? 0 {
                return
            } else {
                isLoadingList = true
                self.page = self.page + 1
                self.updateLoadingView(showLoading: true)
                self.transactionListApi(page : self.page, isHitApiFirstTime: false)
            }
        }
    }
}

//MARK:- Protocol Delegate Method

extension WalletTranstionVC : WithdrawMoneyDelegate {
    func withdrawMoney(_ class: WithdrawVC) {
        userTranstionsList.removeAll()
        transactionListApi(page : 1, isHitApiFirstTime: true)
    }
}

//MARK:- API Method
extension WalletTranstionVC {
    func transactionListApi(page : Int,isHitApiFirstTime : Bool){
        if isHitApiFirstTime {
            Utils.showLoading(forTargetVC: self)
        }
        viewModel.userTranscations(page: page, debit_credit_type: -1){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.userTranstionsList.append(contentsOf: self.viewModel.transactionList?.creditsListing ?? [])
                    self.transactionTblView.reloadData()
                    self.setHeaderviewData()
                    self.emptyView.isHidden = true
                    if self.viewModel.transactionList?.creditsListing?.count == 0 {
                        self.updateLoadingView(showLoading: false)
                        Utils.addEmptyIndicationView(inView: self.emptyView, emptyMsgText: "app_you_have_no_wallet_transaction_yet".localized)
                        self.emptyView.isHidden = false
                        self.transationsLabel.text = "app_caption_no_transactions".localized
                    } else {
                        self.updateLoadingView(showLoading: false)
                        self.transationsLabel.text = "app_caption_transactions".localized
                        Utils.removeEmptyIndicationView(inView: self.emptyView)
                        self.emptyView.isHidden = true
                    }
                } else {
                    self.updateLoadingView(showLoading: false)
                    self.emptyView.isHidden = false
                    self.transationsLabel.text = "app_caption_no_transactions".localized
                    Utils.addEmptyIndicationView(inView: self.emptyView, emptyMsgText: "app_you_have_no_wallet_transaction_yet".localized)
                    self.setHeaderviewData()
                }
            } else {
                if error?.code == -1009{
                    self.updateLoadingView(showLoading: false)
                    self.showAlert(message: error?.localizedDescription)
                }
            }
        }
    }
}

