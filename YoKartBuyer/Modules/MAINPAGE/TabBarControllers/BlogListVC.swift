import UIKit

class BlogListVC: BaseVC {
    
    //MARK:- IBOUTLETS
    @IBOutlet weak var blogsTableView: UITableView!
    @IBOutlet weak var paginationLoadingView: PaginationLoadingView!
    @IBOutlet weak var paginationLoadingViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- Variables
    var heightAtIndexPath = NSMutableDictionary()
    var collectionName = ""
    var blogList : [BlogsModel] = []
    var page = 1
    private var isLoadingList : Bool = false
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupUI()
        blogListingAPI(pageNumber: 1, isApiHitFirst: true)
        self.setupHeaderView()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: collectionName)
    }
    
    private func _setupUI(){
        self.updateLoadingView(showLoading: false)
        blogsTableView.rowHeight =  UITableView.automaticDimension
        // self.navigationItem.title = collectionName
        //navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        updateLoadingView(showLoading: false)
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

//MARK:- TableView Methods

extension BlogListVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return blogList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "BlogListCell", for: indexPath) as! BlogListCell
        let blogdata = blogList[indexPath.row]
        if let url = URL(string: blogdata.post_image ?? "") {
            cell.blogImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        cell.blogtitle.text = blogdata.post_title
        cell.blogDescrption.attributedText = blogdata.post_description?.setFont(font: .systemFont(ofSize: 12.0))
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        openBlogDetailsPage(blogID: blogList[indexPath.row].post_id ?? "", blogName: "")
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        if let height = heightAtIndexPath.object(forKey: indexPath) as? NSNumber {
            return CGFloat(height.floatValue)
        } else {
            return UITableView.automaticDimension
        }
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let height = NSNumber(value: Float(cell.frame.size.height))
        heightAtIndexPath.setObject(height, forKey: indexPath as NSCopying)
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        isLoadingList = false
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if (((scrollView.contentOffset.y + scrollView.frame.size.height) > scrollView.contentSize.height ) && !isLoadingList){
            
            if self.viewModel.blogListing?.postList?.count ?? 0 <= 1{
                return
            }
            if self.page >= self.viewModel.blogListing?.pageCount?.toInt ?? 0 {
                return
            } else {
                isLoadingList = true
                self.page = self.page + 1
                self.updateLoadingView(showLoading: true)
                self.blogListingAPI(pageNumber: self.page, isApiHitFirst: false)
            }
        }
    }
}

//MARK:- API Method

extension BlogListVC {
    func blogListingAPI(pageNumber : Int,isApiHitFirst : Bool) {
        if isApiHitFirst {
            Utils.showLoading(forTargetVC: self)
        }
        viewModel.blogListing(page: pageNumber, categoryId: 0) { (success, message, error) in
            self.updateLoadingView(showLoading: false)
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success{
                    guard let blogObjs = self.viewModel.blogListing?.postList else{return}
                    self.blogList.append(contentsOf: blogObjs)
                    self.blogsTableView.reloadData()
                } else {
                    self.showAlert(message: message)
                }
            }
        }
    }
}

extension BlogListVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}

