import Foundation
import UIKit

//MARK:- Protocol Delgate
protocol CategoryFilterVCDelegate: AnyObject {
    func categoryOption(_ cell: CategoryFilterVC, didUpdateOptionRow chooseCategoryItem : [SelectedItemsModel])
}

class CategoryFilterVC: BaseVC {
    
    //MARK:- IBOutlet's
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var categoryListTblview: UITableView!
    @IBOutlet weak var applyResetContainerView: ApplyResetButtonView!
    @IBOutlet weak var lblSelectedCategory: PaddingLabel!
    
    @IBOutlet weak var lblHeaderTitle: UILabel!
    
    //MARK:- Variables
    var categoryID = Int()
    var categoryName = ""
    var isComingfromFilterScreen = false
    var categoryArray  : [CategoryModel] = []
    var categoryDelegate : CategoryFilterVCDelegate?
    var categories: [CategoryModel] = []
    private var selectedCategoryModel : [SelectedItemsModel] = []
    lazy var viewModel : CategoryFilterViewModel = {
        return CategoryFilterViewModel(withDelegate: self)
    }()
    
    //MARK:- View_life_cycle
    override func viewDidLoad() {
        super.viewDidLoad()
       
        setupUI()
    }
    
    //MARK:- General Method's
    private func setupUI() {
        lblSelectedCategory.isHidden = true
        self.lblHeaderTitle.text =  "app_category".localized
        self.lblHeaderTitle.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        containerView.clipsToBounds = true
        containerView.layer.cornerRadius = 30.0
        containerView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        applyResetContainerView.btnApply.isHidden = true
        applyResetContainerView.btnApply.addTarget(self, action: #selector(applyBtnActn), for: UIControl.Event.touchUpInside)
        applyResetContainerView.btnReset.addTarget(self, action: #selector(btnClearAll), for: UIControl.Event.touchUpInside)
        
        if isComingfromFilterScreen == true {
            self.lblSelectedCategory.attributedText = categoryArray.first(where: {$0.isSeletedItem == true})?.prodcat_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.userAunteticationPageColor)
            self.categoryListTblview.reloadData()
        } else {
            viewModel.getCategoriesList(id:categoryID)
        }
        refreshCategories()
        categoryListTblview.reloadData()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?){
        let touch = touches.first
        if touch?.view != self.containerView
        { self.dismiss(animated: true, completion: nil) }
    }
    
    func getExpandedCategories(forCategories categories : [CategoryModel], childDepth: Int = 0)-> [CategoryModel] {
        var allExpandedCategories = categories
        let currentCategories = categories
        
        currentCategories.forEach { category in
            if let index = allExpandedCategories.firstIndex(where: {category == $0}) {
                allExpandedCategories[index].child_depth = childDepth + 1
                if category.isExpanded, let childCount = category.children?.count, childCount > 0 {
                    let childCategories = getExpandedCategories(forCategories: category.children!, childDepth: childDepth + 1)
                    
                    childCategories.enumerated().forEach({ (offset, childCat) in
                        allExpandedCategories.insert(childCat, at: index + 1 + offset)
                    })
                }
            }
        }
        return allExpandedCategories
    }
    
    private func refreshCategories() {
        if isComingfromFilterScreen == false {
            if let categoryItems = viewModel.manager.categroyResponseModel?.categories {
                categories = getExpandedCategories(forCategories: categoryItems)
            }
        } else {
            categories = getExpandedCategories(forCategories: self.categoryArray)
        }
        self.categories.forEach({print($0.child_depth)})
    }
    
    //Mark:- IBAction's
    @IBAction func btnCloseAction(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @objc func applyBtnActn(_ sender: Any) {
        if selectedCategoryModel.count == 0 {
            self.showAlert(message: "Please select the brand")
            return
        }
        categoryDelegate?.categoryOption(self, didUpdateOptionRow: selectedCategoryModel)
        self.dismiss(animated: true, completion: nil)
     }
    
    @objc func btnClearAll(_ sender: Any) {
        self.lblSelectedCategory.text = ""
        self.categoryArray.forEach({$0.isSeletedItem = false })
        categories.forEach({$0.isExpanded = false})
        self.selectedCategoryModel = []
        self.categoryListTblview.reloadData()
        categoryDelegate?.categoryOption(self, didUpdateOptionRow: selectedCategoryModel)
        self.dismiss(animated: true, completion: nil)
     }
}

//MARK:- Tableview Methods
extension CategoryFilterVC : UITableViewDataSource,UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return categories.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "rowcell", for: indexPath) as! subCatcell
        cell.selectionStyle = .none
        
        let categoryData = categories[indexPath.row]
        print(" Index\(indexPath.row): ", CGFloat(10 + 16 * categoryData.child_depth))
        //        cell.categoryLbl.leadingAnchor.constraint(equalTo: cell.contentView.leftAnchor, constant: CGFloat(10 + 16 * categoryData.child_depth)).isActive = true
        cell.subCategoryLblleadingAnchor.constant = CGFloat(10 + 16 * categoryData.child_depth)
        cell.categoryLbl.text = categoryData.prodcat_name
        cell.ExpandBtn.isUserInteractionEnabled = true
        cell.ExpandBtn.addTarget(self, action: #selector(self.expandButtonAction(_:)), for: .touchUpInside)
        
        if categoryData.isLastChildCategory == "0" {
            cell.ExpandBtn.setImage(UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection(), for: .normal)
            if categoryData.isExpanded == true{
                cell.ExpandBtn.setImage(UIImage(named: "cat_minus"), for: .normal)
                cell.categoryLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
                cell.ExpandBtn.isHidden = false
            } else {
                cell.ExpandBtn.setImage(UIImage(named: "plus_cat"), for: .normal)
                cell.categoryLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
                cell.ExpandBtn.isHidden = false
            }
        } else {
            if isComingfromFilterScreen == false {
                cell.ExpandBtn.setImage(UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection(), for: .normal)
                cell.categoryLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
                cell.ExpandBtn.isHidden = false
            } else {
                cell.categoryLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
                cell.ExpandBtn.isHidden = true
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let categoryData = categories[indexPath.row]
        if isComingfromFilterScreen {
            categories.indices.forEach { categories[$0].isSeletedItem = false }
            categoryData.isSeletedItem = !categoryData.isSeletedItem
            self.lblSelectedCategory.attributedText = categoryData.prodcat_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.userAunteticationPageColor)
            self.selectedCategoryModel = [SelectedItemsModel(seletedName: categoryData.prodcat_name, seletedId: categoryData.prodcat_id ?? "")]
            categoryDelegate?.categoryOption(self, didUpdateOptionRow: selectedCategoryModel)
            self.dismiss(animated: true, completion: nil)
        } else {
            openAllProductListPage(type: .categoryList, id: categoryData.prodcat_id ?? "", title: categoryData.prodcat_name ?? "")
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 40
    }
    
    //MARK- Tableview Button Actions
    @objc func expandButtonAction(_ sender : UIButton){
        guard let cell = sender.superview?.superview?.superview as? subCatcell else {
            return
        }
        guard let indexPath = categoryListTblview.indexPath(for: cell) else {
            return
        }
        
        if categories[indexPath.row].isLastChildCategory == "0" {
            categories[indexPath.row].isExpanded.toggle()
            refreshCategories()
            self.categoryListTblview.reloadData()
        } else {
            if isComingfromFilterScreen == true {
                self.lblSelectedCategory.attributedText = categories[indexPath.row].prodcat_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.userAunteticationPageColor)
                self.selectedCategoryModel = [SelectedItemsModel(seletedName: categories[indexPath.row].prodcat_name, seletedId: categories[indexPath.row].prodcat_id ?? "")]
                categoryDelegate?.categoryOption(self, didUpdateOptionRow: selectedCategoryModel)
            } else {
                openAllProductListPage(type: .categoryList, id:  categories[indexPath.row].prodcat_id ?? "", title: categories[indexPath.row].prodcat_name ?? "")
            }
        }
    }
}

//MARK:- SubCategoryViewModelDelegate
extension CategoryFilterVC: CategoryFilterViewModelDelegate {
    
    func categoryList(_ viewModel: CategoryFilterViewModel, didGetResponseSuccessfully message: String) {
        Utils.hideLoading()
        self.refreshCategories()
        self.categoryListTblview.reloadData()
        if self.viewModel.manager.categroyResponseModel?.categories?.count == 0 {
            Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized)
        } else {
            Utils.removeEmptyIndicationView(inView: self.view)
        }
    }
    
    func categoryList(_ viewModel: CategoryFilterViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
}
