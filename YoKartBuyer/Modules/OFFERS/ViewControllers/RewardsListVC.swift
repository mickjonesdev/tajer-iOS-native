import UIKit

class RewardsListVC: BaseVC {
   
    private lazy var viewModel: UserVM = {
        return UserVM()
    }()
    @IBOutlet weak var totalPointLbl: UILabel!
    @IBOutlet weak var avilablePointKeyLbl: UILabel!
    @IBOutlet weak var rewardsTblView: UITableView!
    @IBOutlet weak var convertPrice: UILabel!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- Variables
    var rewardsList : [RewardPointsStatement] = []
    var page = 1
    private var isLoadingList : Bool = false
    var isHiddenHeader = false
    override func viewDidLoad() {
        super.viewDidLoad()
        totalPointLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 21.0)
        avilablePointKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 17.0)
        convertPrice.font = UIFont.appFont(.NunitoSansRegular, size: 18.0)
        self.setupHeaderView()
        self.updateLoadingView(showLoading: false)
        rewardsListApi(pagenumber: page)
    }
    
    func setHeaderviewData(){
        let points = viewModel.rewardsPointList?.rewardPointsDetail?.balance
        let convertPrc = viewModel.rewardsPointList?.rewardPointsDetail?.convertedValue
        totalPointLbl.text = points! + " " + "app_points".localized
        convertPrice.text = "\("app_value".localized) (" + convertPrc! + ")"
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
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
        headerView.isHidden = isHiddenHeader
            headerView.delegate = self
            headerView.setTitleHeader(title: "app_my_rewards")
        }

    
}

extension RewardsListVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return rewardsList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "rewardsCell", for: indexPath) as! rewardsCell
        //let rewardsListData = viewModel.rewardsPointList?.rewardPointsStatement?[indexPath.row]
        let rewardsListData = rewardsList[indexPath.row]
        cell.setupView(rewardsListData: rewardsListData)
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
            if self.viewModel.rewardsPointList?.rewardPointsStatement?.count ?? 0 <= 1{
                return
            }
            if self.page >= self.viewModel.rewardsPointList?.pageCount?.toInt ?? 0 {
                return
            } else {
                isLoadingList = true
                self.page = self.page + 1
                self.updateLoadingView(showLoading: true)
                self.rewardsListApi(pagenumber: self.page)
            }
        }
    }
}

//MARK:- API Method
extension RewardsListVC {
    func rewardsListApi(pagenumber : Int){
        Utils.showLoading(forTargetVC: self)
        viewModel.rewardsPoints(page: pagenumber){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    guard let rewardsData = self.viewModel.rewardsPointList?.rewardPointsStatement else{return}
                    self.rewardsList.append(contentsOf: rewardsData)
                     self.rewardsTblView.reloadData()
                     self.setHeaderviewData()
                    if self.viewModel.rewardsPointList?.rewardPointsStatement?.count == 0 {
                        self.updateLoadingView(showLoading: false)
                        Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_reward_points".localized)
                    } else {
                        self.updateLoadingView(showLoading: false)
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                    self.updateLoadingView(showLoading: false)
                    Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_reward_points".localized)
                }
            } else {
                self.updateLoadingView(showLoading: false)
                if error?.code == -1009{
                    self.showAlert(message: error?.localizedDescription)
                }
            }
            self.view.bringSubviewToFront(self.headerView)
        }
    }
}
extension RewardsListVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
