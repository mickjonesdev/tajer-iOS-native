//
//  SubCategoryVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/24/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol categoryOptionDelegate: AnyObject {
    func categoryOption(_ cell: SubCategoryVC, didUpdateOptionRow chooseCategoryItem : [SelectedItemsModel])
}


class SubCategoryVC: BaseVC {
    
    private lazy var categoriesManger: AppCategoriesManager = {
        return AppCategoriesManager()
    }()
    @IBOutlet weak var layoutHeightHeader: NSLayoutConstraint!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var categoryListTblview: UITableView!
    weak var showHideLoaderDelegate:ShowHideLoaderDelegate?
    //MARK:- Variables
    var categoryID = Int()
    var categoryName = ""
    var isComingfromFilterScreen = false
    var categoryArray  : [CategoryData] = []
    var categoryDelegate : categoryOptionDelegate?
    var isFromSearch:Bool = false
  
    var categories: [CategoryData] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
       // categoryListTblview.tableFooterView = UIView()
        //self.navigationController?.navigationBar.isHidden = false
       // self.navigationItem.backBarButtonItem?.title = ""
        categoryListTblview.backgroundColor = .white
        //navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.setupHeaderView()
        refreshCategories()
        categoryListTblview.reloadData()
   }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
        headerView.delegate = self
        if isComingfromFilterScreen == true {
            if isFromSearch{
                headerView.setTitleHeader(title: "app_choose_category")
                self.layoutHeightHeader.constant = 100
                self.headerView.isHidden = false
            }else{
                self.layoutHeightHeader.constant = 0
//                if #available(iOS 13.0, *) {
//                    let window = UIApplication.shared.windows.first
//                    let topPadding = window?.safeAreaInsets.top
//                    self.layoutHeightHeader.constant = topPadding ?? 0
//                }
                self.headerView.isHidden = true
            }
            
            self.categoryListTblview.reloadData()
        } else {
            
            if isFromSearch{
                headerView.setTitleHeader(title: categoryName)
                self.layoutHeightHeader.constant = 100
                self.headerView.isHidden = false
            }else{
                self.layoutHeightHeader.constant = 0
//                if #available(iOS 13.0, *) {
//                    let window = UIApplication.shared.windows.first
//                    let topPadding = window?.safeAreaInsets.top
//                    self.layoutHeightHeader.constant = topPadding ?? 0
//                }
                self.headerView.isHidden = true
            }
            subCategoryListApi()
        }
    }

    
    func getExpandedCategories(forCategories categories : [CategoryData], childDepth: Int = 0)-> [CategoryData] {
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
            if let categoryItems = categoriesManger.categoryResponseModel?.categoryItems {
                categories = getExpandedCategories(forCategories: categoryItems)
            }
        } else {
            categories = getExpandedCategories(forCategories: self.categoryArray)
            
        }
        self.categories.forEach({print($0.child_depth)})
    }
    
}

//MARK:- Tableview Methods
extension SubCategoryVC : UITableViewDataSource,UITableViewDelegate{
    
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
            cell.containerView.backgroundColor = .white
            cell.ExpandBtn.isHidden = true
            if categoryData.isExpanded == true{
                cell.ExpandBtn.setImage(UIImage(named: "cat_minus"), for: .normal)
                cell.ExpandBtn.tintColor = .black
                cell.categoryLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
                cell.ExpandBtn.isHidden = false
            } else {
                cell.ExpandBtn.setImage(UIImage(named: "plus_cat"), for: .normal)
                cell.categoryLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
                cell.ExpandBtn.isHidden = false
            }
        } else {
            cell.containerView.backgroundColor = .white
            if isComingfromFilterScreen == false {
                cell.ExpandBtn.setImage(UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection(), for: .normal)
                 cell.categoryLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
                 cell.ExpandBtn.isHidden = true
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
            categoryDelegate?.categoryOption(self, didUpdateOptionRow: [SelectedItemsModel(seletedName: categoryData.prodcat_name, seletedId: categoryData.prodcat_id ?? "")])
            self.navigationController?.popViewController(animated: true)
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
        
        let categoryData = categories[indexPath.row]
        if categoryData.isLastChildCategory == "0" {
            categoryData.isExpanded.toggle()
            refreshCategories()
            self.categoryListTblview.reloadData()
        } else {
            if isComingfromFilterScreen == true {
                categoryDelegate?.categoryOption(self, didUpdateOptionRow: [SelectedItemsModel(seletedName: categoryData.prodcat_name, seletedId: categoryData.prodcat_id ?? "")])
            } else {
                openAllProductListPage(type: .categoryList, id:  categoryData.prodcat_id ?? "", title: categoryData.prodcat_name ?? "")
            }
        }
    }
 
}


//MARK:- API Method
extension SubCategoryVC {
    func subCategoryListApi(){
        //Utils.showLoading(forTargetVC: self)
        self.showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        categoriesManger.getCategoryList(parentId: categoryID){ (success, message, error) in
            //Utils.hideLoading(forTargetVC: self)
            self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
            if error == nil{
                if success{
                    self.refreshCategories()
                    self.categoryListTblview.reloadData()
                    if self.categoriesManger.categoryResponseModel?.categoryItems?.count == 0 {
                       // Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized)
                        self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: "app_no_data_found".localized)
                    } else {
                       // Utils.removeEmptyIndicationView(inView: self.view)
                        self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
                    }
                } else {
                    //Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized)
                    self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: "app_no_data_found".localized)
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
         }
     }


}
extension SubCategoryVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
