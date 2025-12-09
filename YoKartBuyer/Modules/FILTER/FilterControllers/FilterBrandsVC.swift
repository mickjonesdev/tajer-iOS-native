import UIKit

//MARK:- Protocol Delgate
protocol selectedBrandsdelegate {
    func seletedBrands(selectedBrands : [BrandsModel])
}

class FilterBrandsVC: BaseVC {
    
    //MARK:- IBOutlet's
    @IBOutlet weak var brandsTblView: UITableView!
    @IBOutlet weak var applyResetContainerView: ApplyResetButtonView!
    @IBOutlet weak var searchContainerView: MSBView!
    @IBOutlet weak var btnClose: UIButton!
    @IBOutlet weak var topStackView: UIStackView!
    @IBOutlet weak var searchBar: UISearchBar!
    
    @IBOutlet weak var lblHeaderTitle: UILabel!
    //MARK:- Variables
    var brandArray : [BrandsModel] = []
    var localAppliedFilters : [BrandsModel] = []
    var delegate : selectedBrandsdelegate?
    var searchedBrandsArray = [BrandsModel]()
    var searching = false
    
    //MARK:- ViewLifeCycle's
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "app_caption_brand".localized
        
        lblHeaderTitle.text = "app_caption_brand".localized
        lblHeaderTitle.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        
        //        applyBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        //        applyBtn.setTitle("app_apply".localized, for: .normal)
        //        applyBtn.backgroundColor = UIColor.buttonbagroundColor
        //        applyBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        // Do any additional setup after loading the view.
        view.clipsToBounds = true
        view.layer.cornerRadius = 30.0
        view.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        applyResetContainerView.btnApply.addTarget(self, action: #selector(btnApplyAction), for: .touchUpInside)
        applyResetContainerView.btnReset.addTarget(self, action: #selector(btnResetAction), for: .touchUpInside)
        
        self.searchBar.delegate = self
        searchBar.setSearchFieldBackgroundImage(UIImage(), for: .normal)
        searchBar.setBackgroundImage(UIImage(), for: .any, barMetrics: .default)
        searchBar.barTintColor = .lightGray
        
        self.localAppliedFilters = brandArray
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(true)
        self.navigationController?.setNavigationBarHidden(false, animated: true)
    }
    private func updateSearchView(isScrolledUp: Bool) {
        if isScrolledUp {
            self.topStackView.axis = .horizontal
            self.topStackView.spacing = 2
            UIView.animate(withDuration: 0.50) {
                self.view.layoutIfNeeded()
            }
        } else {
            self.topStackView.axis = .vertical
            self.topStackView.spacing = 12
            UIView.animate(withDuration: 0.50) {
                self.view.layoutIfNeeded()
            }
        }
    }
    
    //MARK:- IBAction's
    @objc func btnApplyAction(_ sender: Any) {
        self.brandArray = localAppliedFilters
        if searching {
            for searchedBrand in searchedBrandsArray {
                if let index = brandArray.firstIndex(where: {$0.isSeletedBrand != searchedBrand.isSeletedBrand && $0.brand_id == searchedBrand.brand_id}) {
                    brandArray[index].isSeletedBrand = searchedBrand.isSeletedBrand
                }
            }
        }
        
        // let selectedArray:[BrandsModel] = searching ? searchedBrandsArray : brandArray
        delegate?.seletedBrands(selectedBrands: brandArray)
        self.dismiss(animated: true, completion: nil)
    }
    
    @objc func btnResetAction(_ sender: Any) {
        self.brandArray = localAppliedFilters
        var selectedArray:[BrandsModel] = searching ? searchedBrandsArray : brandArray
        selectedArray.indices.forEach { selectedArray[$0].isSeletedBrand = false }
        self.brandsTblView.reloadData()
        delegate?.seletedBrands(selectedBrands: selectedArray)
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func btnCloseAction(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
}

//MARK:- UITableViewDataSource's - UITableViewDelegate
extension FilterBrandsVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let count = searching ? searchedBrandsArray .count : localAppliedFilters.count
        return count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! brandsFiltercell
        let selectedArray:[BrandsModel] = searching ? searchedBrandsArray : localAppliedFilters
        cell.brandName.text! = selectedArray[indexPath.row].brand_name ?? ""
        let image = (selectedArray[indexPath.row].isSeletedBrand ?? false) ? UIImage(named: "checkbox") : UIImage(named: "uncheck_box")
        let tintColor = (selectedArray[indexPath.row].isSeletedBrand ?? false) ? UIColor.greemTranstationColor : UIColor.lightGray
        cell.checkBoxImg.image = image
        cell.checkBoxImg.tintColor = tintColor
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        var selectedArray:[BrandsModel] = searching ? searchedBrandsArray : localAppliedFilters
        selectedArray[indexPath.row].isSeletedBrand = !(selectedArray[indexPath.row].isSeletedBrand ?? false)
        if searching {
            searchedBrandsArray = selectedArray
        } else {
            localAppliedFilters = selectedArray
        }
        self.brandsTblView.reloadData()
    }
}

//MARK:- UIScrollViewDelegate
extension FilterBrandsVC: UIScrollViewDelegate {
    func scrollViewWillEndDragging(_ scrollView: UIScrollView, withVelocity velocity: CGPoint, targetContentOffset: UnsafeMutablePointer<CGPoint>) {
        if brandsTblView.isCellVisible(indexPath: IndexPath(row: 0, section: 0)) {
            self.updateSearchView(isScrolledUp: false)
        } else {
            self.updateSearchView(isScrolledUp: true)
        }
    }
}

//MARK:- UISearchBarDelegate
extension FilterBrandsVC: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
            DispatchQueue.main.async { [self] in
                searchBar.resignFirstResponder()
                searchBar.text = ""
                self.searching = false
                let finalIds =  self.searchedBrandsArray.map({$0.brand_id})
                for i in 0..<(self.localAppliedFilters.count ) {
                    let ids = localAppliedFilters[i].brand_id
                    if finalIds.contains(ids) {
                        localAppliedFilters[i].isSeletedBrand = true
                    }
                }
                self.brandsTblView.reloadData()
            }
        } else {
            searchedBrandsArray = localAppliedFilters.filter({ $0.brand_name?.lowercased().contains(searchText.lowercased()) ?? false})
            searching = true
            brandsTblView.reloadData()
        }
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searching = false
        searchBar.text = ""
        brandsTblView.reloadData()
    }
}
