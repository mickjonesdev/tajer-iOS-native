

import UIKit

class FaQViewController: UIViewController {
    
    //MARK:- IBOutlets
    @IBOutlet weak var viewEmpty: UIView!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var collectionView: UICollectionView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- Variables
    var seletedId: String = ""
    private lazy var viewModel: FaQViewModel = { [unowned self] in
        return FaQViewModel(withDelegate: self)
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewEmpty.backgroundColor = .lightGrayColor
        tableView.backgroundColor = .appBaggroundColor
        view.backgroundColor = .appBaggroundColor
        //_setupNavigationUI()
        self.setupHeaderView()
        viewModel.fetchFaQCategoryList()
        _registerTblViewCell()
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
            headerView.delegate = self
            headerView.setTitleHeader(title: "app_faq")
        }
    func getSelectedCategoryData() {
        viewModel.faQCategoryList?.faqMainCat = seletedId
        viewModel.fetchCategoryDetail(categoryId: seletedId)
        collectionView.reloadData()
    }
    
    private func _setupNavigationUI() {
        navigationItem.title = "app_faq".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    private func _registerTblViewCell() {
        tableView.register(CategoryDetailsTableViewCell.nib, forCellReuseIdentifier: CategoryDetailsTableViewCell.identifier)
    }
}


//MARK:- Tableview Delegate Methods
extension FaQViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK:- Tableview Data Source Methods

extension FaQViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.faqCategoryDetailsCellVm.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CategoryDetailsTableViewCell.identifier, for: indexPath) as! CategoryDetailsTableViewCell
        cell.selectionStyle = .none
        cell.expandBtn.tag = indexPath.row
        cell.setupView(model: viewModel.faqCategoryDetailsCellVm[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.viewModel.faqCategoryDetailsCellVm[indexPath.row].isExpand.toggle()
        let indexPath = IndexPath(row: indexPath.row, section: 0)
        tableView.reloadRows(at: [indexPath], with: .none)
    }
}

//MARK:- Collection View Delegate Methods
extension FaQViewController : UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let size: CGSize = (viewModel.categoryListCellVm[indexPath.row].categoryName?.size(withAttributes: [NSAttributedString.Key.font: UIFont(name: DefaultFont.NunitoSansRegular.rawValue, size: 14.0)!]))!
           return CGSize(width: size.width + 30, height: 40)
       }
}

//MARK:- CollectionView Data Source
extension FaQViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.categoryListCellVm.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FaqCategoryCollectionViewCell", for: indexPath) as! FaqCategoryCollectionViewCell
        cell.categoryName.font = UIFont(name: DefaultFont.NunitoSansRegular.rawValue, size: 14.0)!
        cell.categoryName.text = viewModel.categoryListCellVm[indexPath.item].categoryName
        cell.categoryName.layer.cornerRadius = 6
        cell.categoryName.layer.masksToBounds = true
        if viewModel.faQCategoryList?.faqMainCat ==  viewModel.categoryListCellVm[indexPath.row].categoryId {
            cell.categoryName.backgroundColor = .appThemeNavigationColor
            cell.categoryName.textColor = .white
        } else {
            cell.categoryName.textColor = .lightGray
            cell.categoryName.backgroundColor = .white
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let seletedCategoryId = viewModel.categoryListCellVm[indexPath.item].categoryId
        viewModel.faQCategoryList?.faqMainCat = seletedCategoryId
        viewModel.fetchCategoryDetail(categoryId: seletedCategoryId!)
        collectionView.reloadData()
        
    }
}

//MARK:- View Model Delegate Method
extension FaQViewController: FaQViewModelDelegate {
    func fetchFaQList(_viewModel: FaQViewModel, didFetchFaQCategoryListSucessfully message: String) {
        if let categoryCount = viewModel.faQCategoryList?.listCategories , categoryCount.count != 0 {
            collectionView.reloadData()
            if let _ =  self.seletedId.emptyIsNIL {
                self.getSelectedCategoryData()
            } else {
                guard let seletedCategoryId = viewModel.faQCategoryList?.faqMainCat else { return }
                viewModel.fetchCategoryDetail(categoryId: seletedCategoryId)
            }
        }else{
            self.view.bringSubviewToFront(self.viewEmpty)
        }
    }
    
    func fetchFaQList(_viewModel: FaQViewModel, didFetchCategoryDetailsListSucessfully message: String) {
        Utils.hideLoading()
        if let categoryCount = viewModel.faQCategoryList?.listCategories , categoryCount.count != 0 {
            tableView.reloadData()
        }else{
            self.view.bringSubviewToFront(self.viewEmpty)
        }
    }
    
    func fetchFaQList(_viewModel: FaQViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        //self.showToast(withMessage: error.localizedDescription)
        self.view.bringSubviewToFront(self.viewEmpty)
    }
}
extension FaQViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
