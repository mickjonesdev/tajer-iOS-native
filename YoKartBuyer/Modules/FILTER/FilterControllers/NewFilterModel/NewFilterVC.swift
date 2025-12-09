//
//  NewFilterVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 16/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//
import UIKit
import CoreML
import SwiftUI

class NewFilterVC: UIViewController {

    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var tblVwFilterList: UITableView!
    @IBOutlet weak var tblVwFilterType: UITableView!
    @IBOutlet weak var vwHeader1: UIView!
    @IBOutlet weak var vwHeader2: MSBView!
    
    @IBOutlet weak var btnClear: MSBButton!
    @IBOutlet weak var btnApply: MSBButton!
    
    @IBOutlet weak var brandSearchBar: UISearchBar!
    
    @IBOutlet weak var vwBrandSearchHeight: NSLayoutConstraint!
    @IBOutlet weak var vwBrandSearch: MSBView!
    
    @IBOutlet weak var layoutTopSearch: NSLayoutConstraint!
    
    
    var selectedIndexFtType = 0
    var filtersModel = ProductListingFilterModel()
    var shopFiltersModel = ShopDetailListingFilterModel()

    var appliedFilters: ProductListingFilterModel?
    var appliedShopFilter:ShopDetailListingFilterModel?
    var resetShopFilter:ShopDetailListingFilterModel?
    var resetFilters = ProductListingFilterModel()
    private var selectedCategoryModel : [SelectedItemsModel] = []
    var categories: [CategoryModel] = []
    var categoryArray : [CategoryModel] = []
    var selectedCatIds: Int?
    var selectedParentCatIds: [Int]?
    var selectedParentCats: [CategoryModel] = []
    
//    lazy var viewModel : NewFilterViewModel = {
//        return NewFilterViewModel(withDelegate: self, delegate: self, model: filtersModel)
//    }()
    
    
    //MARK:- Variables
    private var filterResponseData: GetFilterDataModel?
    
    var isSeletedResetBtn = false
    var isComingFromShopFilter = false
    var comeTo =  ""
    weak var delegate : seltedFilterDelegate?
    var shopId = 0
    
    
    //Brand
    var brandArray : [BrandsModel] = []
    var localAppliedFilters : [BrandsModel] = []
    var searchedBrandsArray = [BrandsModel]()
    var searching = false
    
    //Options
    var optionsArray : [Values]?
    var selectedIDs: [Int] = []
    
    
    //Conditions
    var conditionArr : [ConditionsArr]?
    var selectedConditionIds : [Int] = []
  
    //Price
    var priceArr : [PriceArr] = []
    
    var selectedPrice : [PriceArr] = []
    
    
    
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tblVwFilterType.delegate = self
        tblVwFilterType.dataSource = self
        tblVwFilterList.dataSource = self
        tblVwFilterList.delegate = self
        _registerTableViewCells()
        btnClear.isHidden = true
        btnApply.isHidden = true
        vwBrandSearch.isHidden = true
        vwBrandSearchHeight.constant = 0
        
        let textFieldInsideUISearchBar = brandSearchBar.value(forKey: "searchField") as? UITextField
        textFieldInsideUISearchBar?.placeholder = "app_search_for_brands".localized + "..."
  //    textFieldInsideUISearchBar?.becomeFirstResponder()
    
        textFieldInsideUISearchBar?.backgroundColor = .white
        textFieldInsideUISearchBar?.textColor = UIColor.black
        textFieldInsideUISearchBar?.font = textFieldInsideUISearchBar?.font?.withSize(14)
        self.brandSearchBar.delegate = self
        brandSearchBar.setSearchFieldBackgroundImage(UIImage(), for: .normal)
        brandSearchBar.setBackgroundImage(UIImage(), for: .any, barMetrics: .default)
        brandSearchBar.barTintColor = .lightGray
       // filtersModel = appliedFilters ?? appliedFilters!
        
        lblHeaderTitle.attributedText = "app_filter".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 17.0)!)
        btnClear?.setAttributedTitle("app_clear_all".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!), for: .normal)
        btnApply?.setAttributedTitle("app_apply_filters".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!), for: .normal)
        btnApply.backgroundColor = .buttonbagroundColor
    }

    @IBAction func actionClear(_ sender: Any) {
        
       // filtersModel = resetFilters
        filtersModel.seletedbrands = []
        filtersModel.seletedCategory = []
        filtersModel.otherSelectedFilters = []
        filtersModel.conditions = []
        filtersModel.maxPriceRange = nil
        filtersModel.minPriceRange = nil
    
        self.delegate?.seltedFiltersOptions(self, didUpdateOptionRow: self.filtersModel, isFilterUpdated: true, isApplied: false)
         self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionApply(_ sender: Any) {
        if filtersModel.seletedCategory.count == 0 && filtersModel.seletedParentCategory.count != 0 {
            filtersModel.seletedCategory = [SelectedItemsModel(seletedName: filtersModel.seletedParentCategory[filtersModel.seletedParentCategory.count-1].prodcat_name, seletedId: filtersModel.seletedParentCategory[filtersModel.seletedParentCategory.count - 1].prodcat_id ?? "")]
        }else {
            self.filtersModel.seletedCategory = self.selectedCategoryModel
        }
        delegate?.seltedFiltersOptions(self, didUpdateOptionRow: filtersModel, isFilterUpdated: true, isApplied: true)
        self.navigationController?.popViewController(animated: true)
    }
    
    private func _registerTableViewCells() {
        //New Xib
        tblVwFilterList.register(UINib(nibName: "CategoriesSectionCell", bundle: nil), forCellReuseIdentifier: "CategoriesSectionCell")
        tblVwFilterList.register(UINib(nibName: "FilterOptionCell", bundle: nil), forCellReuseIdentifier: "FilterOptionCell")
        tblVwFilterList.register(UINib(nibName: "PriceTVC", bundle: nil), forCellReuseIdentifier: "PriceTVC")
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
       // self.viewModel.getFiltersData() // APi call for get fitlers data
        _setupNavigationView()
        getFilter(isFilterReset: false)
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    private func _setupNavigationView() {
     
        vwHeader1.backgroundColor = .headerBlackColor//UIColor.appThemeNavigationColor
        vwHeader2.backgroundColor = UIColor.white
    }
    
    @IBAction func actionBack(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
}


extension NewFilterVC: UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == tblVwFilterType {
            return viewModel.filterResponseData?.filters?.count ?? 0
        } else {
            if viewModel.filterResponseData?.filters?.count ?? 0 > 0  {
            let filterType = viewModel.filterResponseData?.filters?[selectedIndexFtType].type
            switch filterType{
            case .categories:
                if isComingFromShopFilter == true {
                    return  categoryArray.count
                } else {
                    return  categories.count
                }
            case .brands:
                let count = searching ? searchedBrandsArray .count : brandArray.count
                return count
            case .sortBy:
                return 1
            case .price:
                return priceArr.count
            case .options:
                return optionsArray?.count ?? 0
            case .condition:
                return conditionArr?.count ?? 0
            default:
                return 0
              }
            } else {
                return 0
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == tblVwFilterType {
            let cell = tblVwFilterType.dequeueReusableCell(withIdentifier: "FilterTypeTVC", for: indexPath) as! FilterTypeTVC
            cell.vwSelectedFtType.backgroundColor = selectedIndexFtType == indexPath.row ? .white : .clear
            cell.lblFilterTypeaTitle.text = (viewModel.filterResponseData?.filters?[indexPath.row].title)
            cell.lblFilterTypeaTitle.font  = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
            return cell
            
        } else {
            
            let filterType = viewModel.filterResponseData?.filters?[selectedIndexFtType].type
            switch filterType{
            case .categories:
                vwBrandSearch.isHidden = true
                vwBrandSearchHeight.constant = 0
                if isComingFromShopFilter == true {
                    let cell = tableView.dequeueReusableCell(withIdentifier: "FilterOptionCell", for: indexPath) as! FilterOptionCell
                    let contains = selectedCategoryModel.contains(where: {$0.seletedId == categoryArray[indexPath.row].prodcat_id})
                    if contains {
                        cell.checkBoxImg.image = UIImage(named: "checkbox")
                        cell.checkBoxImg.tintColor = UIColor.radioSelect
                    } else {
                        cell.checkBoxImg.image = UIImage(named: "uncheck_box")
                        cell.checkBoxImg.tintColor = UIColor.radioUnSelect
                    }
                    cell.brandName.text = categoryArray[indexPath.row].prodcat_name
                    cell.selectionStyle = .none
                    return cell
                    
                } else {
                    let cell = tableView.dequeueReusableCell(withIdentifier: "CategoriesSectionCell", for: indexPath) as! CategoriesSectionCell
                    
                    let categoryData = categories[indexPath.row]
                    print(" Index\(indexPath.row): ", CGFloat(10 + 16 * categoryData.child_depth))
                    //        cell.categoryLbl.leadingAnchor.constraint(equalTo: cell.contentView.leftAnchor, constant: CGFloat(10 + 16 * categoryData.child_depth)).isActive = true
                    cell.subCategoryLblleadingAnchor.constant = CGFloat(10 + 16 * categoryData.child_depth)
                    cell.sectionNameLbl.text = categoryData.prodcat_name
                    cell.sectionNameLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
                    cell.ExpandBtn.isUserInteractionEnabled = true
                    cell.ExpandBtn.addTarget(self, action: #selector(self.expandButtonAction(_:)), for: .touchUpInside)
                    
                    if self.selectedCatIds ==  categoryData.prodcat_id?.toInt {
                        cell.imgCheckBox.isHidden = false
                    } else {
                        cell.imgCheckBox.isHidden = true
                    }
                    
                    if categoryData.isLastChildCategory == "0" {
                        cell.ExpandBtn.setImage(UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection(), for: .normal)
                        if categoryData.isExpanded == true{
                            cell.ExpandBtn.setImage(UIImage(named: "cat_minus"), for: .normal)
                            cell.sectionNameLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
                            cell.ExpandBtn.isHidden = false
                            cell.imgCheckBox.isHidden = false
                        } else {
                            cell.ExpandBtn.setImage(UIImage(named: "plus_cat"), for: .normal)
                            cell.sectionNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
                            cell.ExpandBtn.isHidden = false
                            cell.imgCheckBox.isHidden = true
                        }
                    } else {
                        cell.sectionNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 13.0)
                        cell.ExpandBtn.isHidden = true
                    }
                    
                    
                    
                    return cell
                }
                
            case .brands:
                vwBrandSearch.isHidden = false
                vwBrandSearchHeight.constant = 35
                let cell = tableView.dequeueReusableCell(withIdentifier: "FilterOptionCell", for: indexPath) as! FilterOptionCell
                let selectedArray:[BrandsModel] = searching ? searchedBrandsArray : brandArray
                cell.brandName.text! = selectedArray[indexPath.row].brand_name ?? ""
                
                
                if searching {
                    
                    cell.brandName.text! = searchedBrandsArray[indexPath.row].brand_name ?? ""
                    
                    let contains = localAppliedFilters.contains(where: {$0.brand_id == searchedBrandsArray[indexPath.row].brand_id})
                    if contains {
                        cell.checkBoxImg.image = UIImage(named: "checkbox")
                        cell.checkBoxImg.tintColor = UIColor.radioSelect
                    } else {
                        cell.checkBoxImg.image = UIImage(named: "uncheck_box")
                        cell.checkBoxImg.tintColor = UIColor.radioUnSelect
                    }
                } else {
                    cell.brandName.text! = brandArray[indexPath.row].brand_name ?? ""
                    
                    let contains = localAppliedFilters.contains(where: {$0.brand_id == brandArray[indexPath.row].brand_id})
                    if contains {
                        cell.checkBoxImg.image = UIImage(named: "checkbox")
                        cell.checkBoxImg.tintColor = UIColor.radioSelect
                    } else {
                        cell.checkBoxImg.image = UIImage(named: "uncheck_box")
                        cell.checkBoxImg.tintColor = UIColor.radioUnSelect
                    }
                }
                cell.selectionStyle = .none
                return  cell
            case .sortBy:
                vwBrandSearch.isHidden = true
                vwBrandSearchHeight.constant = 0
                let cell = tableView.dequeueReusableCell(withIdentifier: "CategoriesSectionCell", for: indexPath) as! CategoriesSectionCell
                return cell

            case .price:
               
                vwBrandSearch.isHidden = true
                vwBrandSearchHeight.constant = 0
                let cell = tableView.dequeueReusableCell(withIdentifier: "PriceTVC", for: indexPath) as! PriceTVC
                cell.newFilters = appliedFilters ?? filtersModel
                cell.currencySymbol = viewModel.filterResponseData?.currencySymbol ?? "$"
                cell._setRangeFilter(priceArr: priceArr[indexPath.row])
                cell.selectionStyle = .none
                return cell

            case .options:
                vwBrandSearch.isHidden = true
                vwBrandSearchHeight.constant = 0
                let cell = tableView.dequeueReusableCell(withIdentifier: "FilterOptionCell", for: indexPath) as! FilterOptionCell
                cell.selectionStyle = .none
                let item = optionsArray?[indexPath.item]
                cell.brandName.text = item?.optionvalue_name
                if let id = item?.optionvalue_id?.toInt, self.selectedIDs.contains(id)   {
                    cell.checkBoxImg.image = UIImage(named: "checkbox")
                    cell.checkBoxImg.tintColor = UIColor.radioSelect
                } else {
                    cell.checkBoxImg.image = UIImage(named: "uncheck_box")
                    cell.checkBoxImg.tintColor = UIColor.radioUnSelect
                }
                
                return cell
            case .condition:
                vwBrandSearch.isHidden = true
                vwBrandSearchHeight.constant = 0
                let cell = tableView.dequeueReusableCell(withIdentifier: "FilterOptionCell", for: indexPath) as! FilterOptionCell
                cell.selectionStyle = .none
                let item = conditionArr?[indexPath.item]
                cell.brandName.text = item?.title
                if let id = item?.value?.toInt, self.selectedConditionIds.contains(id)   {
                    cell.checkBoxImg.image = UIImage(named: "checkbox")
                    cell.checkBoxImg.tintColor = UIColor.radioSelect
                } else {
                    cell.checkBoxImg.image = UIImage(named: "uncheck_box")
                    cell.checkBoxImg.tintColor = UIColor.radioUnSelect
                }
                return cell
            default:
                vwBrandSearch.isHidden = true
                vwBrandSearchHeight.constant = 0
                let cell = tableView.dequeueReusableCell(withIdentifier: "CategoriesSectionCell", for: indexPath) as! CategoriesSectionCell
                return cell
            }
        }
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableView == tblVwFilterType {
            self.selectedIndexFtType = indexPath.row
            layoutTopSearch.constant = 5
            let filterType = viewModel.filterResponseData?.filters?[selectedIndexFtType].type
            switch filterType{
            case .categories:
                break
            case .brands:
                layoutTopSearch.constant = 60
              break
            case .sortBy:
                break
            case .price:
                break
            case .options:
                optionsArray = viewModel.filterResponseData?.filters?[selectedIndexFtType].mapOptions ?? []
                
            case .condition:
                conditionArr = viewModel.filterResponseData?.filters?[selectedIndexFtType].conditionArr ?? []
                
               
            default:
                break
            }
            tblVwFilterType.reloadData()
            tblVwFilterList.reloadData()
        } else {
            
            let filterType = viewModel.filterResponseData?.filters?[selectedIndexFtType].type
            switch filterType{
            case .categories:
                if isComingFromShopFilter == true {
                    let cell = tblVwFilterList.cellForRow(at: indexPath) as! FilterOptionCell
                    if cell.checkBoxImg.image == UIImage(named: "uncheck_box") {
                        cell.checkBoxImg.image = UIImage(named: "checkbox")
                        cell.checkBoxImg.tintColor = UIColor.radioSelect
                        selectedCategoryModel.append(SelectedItemsModel(seletedName: categoryArray[indexPath.row].prodcat_name, seletedId: categoryArray[indexPath.row].prodcat_id ?? ""))
                        filtersModel.seletedCategory = selectedCategoryModel
                    }
                    else {
                        cell.checkBoxImg.image = UIImage(named: "uncheck_box")
                        cell.checkBoxImg.tintColor = UIColor.radioUnSelect
                        for (index,brand) in selectedCategoryModel.enumerated() {
                            if brand.seletedId == categoryArray[indexPath.row].prodcat_id {
                                selectedCategoryModel.remove(at: index)
                                filtersModel.seletedCategory = selectedCategoryModel
                                return
                            }
                        }
                    }
                    
                } else {
                    
                    
                    
                    let categoryData = categories[indexPath.row]
                    
                    
                    if selectedCatIds == categoryData.prodcat_id?.toInt ?? 0 {
                        return
                    }
                    
                    if categoryData.isLastChildCategory == "1" {
                        categories.indices.forEach { categories[$0].isSeletedItem = false }
                        categoryData.isSeletedItem = !categoryData.isSeletedItem
                        self.selectedCategoryModel = [SelectedItemsModel(seletedName: categoryData.prodcat_name ?? "", seletedId: categoryData.prodcat_id ?? "")]
                        
                        if categoryData.prodcat_id != "" {
                            self.filtersModel.seletedCategory = selectedCategoryModel
                            selectedCatIds = categoryData.prodcat_id?.toInt ?? 0
                            selectedParentCatIds = []
                            selectedParentCats = [CategoryModel]()
                            for cat in self.categories {
                                if cat.isExpanded {
                                    selectedParentCatIds?.append(cat.prodcat_id?.toInt ?? 0)
                                    selectedParentCats.append(cat)
                                }
                              }
                            self.filtersModel.seletedParentCategory = selectedParentCats
                          }
                          
                         self.tblVwFilterList.reloadData()
                    }else {
                        print("Need to Work here")
                        
                        if selectedCatIds == categoryData.prodcat_id?.toInt ?? 0 || selectedParentCats.contains(categories[indexPath.row]) {
                            return
                        }

                        let cell:CategoriesSectionCell = tableView.cellForRow(at: indexPath) as! CategoriesSectionCell
                        parentSelectionExpandFunctionlaity(cell: cell, indexPath: indexPath)
                        
                        //categoryData.isSeletedItem = !categoryData.isSeletedItem
                        self.selectedCategoryModel = [SelectedItemsModel(seletedName: categoryData.prodcat_name ?? "", seletedId: categoryData.prodcat_id ?? "")]
                        
                        selectedCatIds = categoryData.prodcat_id?.toInt ?? 0

                        if categoryData.prodcat_id != "" {
                            self.filtersModel.seletedCategory = selectedCategoryModel
                            selectedCatIds = categoryData.prodcat_id?.toInt ?? 0
                            selectedParentCatIds = []
                            selectedParentCats = [CategoryModel]()
                            for cat in self.categories {
                                if cat.isExpanded {
                                    selectedParentCatIds?.append(cat.prodcat_id?.toInt ?? 0)
                                    selectedParentCats.append(cat)
                                }
                              }
                            self.filtersModel.seletedParentCategory = selectedParentCats
                          }
                    }
                    
                }
                
                  
            case .brands:
                
                if searching {
                    let selectedBrand = searchedBrandsArray[indexPath.row]
                    if let index = localAppliedFilters.firstIndex(where: {$0.brand_id == selectedBrand.brand_id}) {
                        self.localAppliedFilters.remove(at: index)
                    } else {
                        self.localAppliedFilters.append(selectedBrand)
                    }
                    tblVwFilterList.reloadRows(at: [indexPath], with: .automatic)
                } else {
                    let selectedBrand = brandArray[indexPath.row]
                    if let index = localAppliedFilters.firstIndex(where: {$0.brand_id == selectedBrand.brand_id}) {
                        self.localAppliedFilters.remove(at: index)
                    } else {
                        self.localAppliedFilters.append(selectedBrand)
                    }
                    tblVwFilterList.reloadRows(at: [indexPath], with: .automatic)
                }
                
                  filtersModel.seletedbrands = localAppliedFilters
                
                self.tblVwFilterList.reloadData()

            case .sortBy:
                break

            case .price:
                break

            case .options:
                let item = optionsArray?[indexPath.item]
                guard let itemID = item?.optionvalue_id?.toInt else { return }
                if let index = selectedIDs.firstIndex(of: itemID) {
                    selectedIDs.remove(at: index)
                } else {
                    selectedIDs.append(itemID)
                }
                filtersModel.otherSelectedFilters = selectedIDs
                self.tblVwFilterList.reloadData()
                
            case .condition:
                let item = conditionArr?[indexPath.item]
                guard let itemID = item?.value?.toInt else { return }
                if let index = selectedConditionIds.firstIndex(of: itemID) {
                    selectedConditionIds.remove(at: index)
                } else {
                    selectedConditionIds.append(itemID)
                }
                filtersModel.conditions = selectedConditionIds
                self.tblVwFilterList.reloadData()
                
            default:
                break
            }
        }
    }
    
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if tableView == tblVwFilterList {
            let filterType = viewModel.filterResponseData?.filters?[selectedIndexFtType].type
            switch filterType{
            case .price:
               return 250
                
            default:
                return 50
            }
        } else {
            return 50
        }
    }
    
    //MARK- Tableview Button Actions
    @objc func expandButtonAction(_ sender : UIButton){
        guard let cell = sender.superview?.superview?.superview as? CategoriesSectionCell else {
            return
        }
        guard let indexPath = tblVwFilterList.indexPath(for: cell) else {
            return
        }
        
//        categories.indices.forEach { categories[$0].isExpanded = false }
        
        parentSelectionExpandFunctionlaity(cell: cell, indexPath: indexPath)
        
//        var selectedLocalParentCats = [CategoryModel]()
//
//        for cat in self.categories {
//            if cat.isExpanded {
//                selectedLocalParentCats.append(cat)
//            }
//          }
//
//        if selectedLocalParentCats.count > 0 {
//            let childenOfLastParent = selectedLocalParentCats[selectedLocalParentCats.count - 1].children
//            if childenOfLastParent?.contains(categories[indexPath.row]) ?? false, childenOfLastParent?.count ?? 0 > 0 {}else {
//                categories.indices.forEach { categories[$0].isExpanded = false }
//            }
//        }else {
//            categories.indices.forEach { categories[$0].isExpanded = false }
//        }
//
//
//
//        if categories[indexPath.row].isLastChildCategory == "0" {
//           // categories[indexPath.row].isExpanded.toggle()
//            categories[indexPath.row].isExpanded = cell.ExpandBtn.imageView?.image == UIImage(named: "cat_minus") ?  false : true
//            refreshCategories()
//            self.tblVwFilterList.reloadData()
//        } else {
//            self.selectedCategoryModel = [SelectedItemsModel(seletedName: categories[indexPath.row].prodcat_name, seletedId: categories[indexPath.row].prodcat_id ?? "")]
//        }
    }
    
    func parentSelectionExpandFunctionlaity(cell: CategoriesSectionCell, indexPath: IndexPath) {
        
        
        
        
        var selectedLocalParentCats = [CategoryModel]()
        
        for cat in self.categories {
            if cat.isExpanded {
                selectedLocalParentCats.append(cat)
            }
          }
        
        
        if selectedCatIds == categories[indexPath.row].prodcat_id?.toInt ?? 0 || selectedLocalParentCats.contains(categories[indexPath.row]) {
            return
        }
        
    
        if selectedLocalParentCats.count > 0 {
            selectedParentCats = selectedLocalParentCats
            self.filtersModel.seletedParentCategory = selectedLocalParentCats
            let childenOfLastParent = selectedLocalParentCats[selectedLocalParentCats.count - 1].children
            if childenOfLastParent?.contains(categories[indexPath.row]) ?? false, childenOfLastParent?.count ?? 0 > 0 {}else {
                categories.indices.forEach { categories[$0].isExpanded = false }
            }
            selectedCategoryModel = []
           // self.filtersModel.seletedCategory = []
        }else {
            categories.indices.forEach {categories[$0].isExpanded = false }
            self.selectedCategoryModel = [SelectedItemsModel(seletedName: categories[indexPath.row].prodcat_name, seletedId: categories[indexPath.row].prodcat_id ?? "")]
            //self.filtersModel.seletedCategory = self.selectedCategoryModel
        }
        
        
        
        if categories[indexPath.row].isLastChildCategory == "0" {
           // categories[indexPath.row].isExpanded.toggle()
            categories[indexPath.row].isExpanded = cell.ExpandBtn.imageView?.image == UIImage(named: "cat_minus") ?  false : true
            refreshCategories()
            self.tblVwFilterList.reloadData()
        } else {
            self.selectedCategoryModel = [SelectedItemsModel(seletedName: categories[indexPath.row].prodcat_name, seletedId: categories[indexPath.row].prodcat_id ?? "")]
        }
    }
    
    
    private func refreshCategories() {
         categories = getExpandedCategories(forCategories: viewModel.filterResponseData?.filters?[selectedIndexFtType].categoriesArr ?? [])
       
        //self.categories.forEach({print($0.child_depth)}) // print purpose only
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
}

//MARK:- API Methods //

extension NewFilterVC {
    
    func getFilter(isFilterReset : Bool){

        Utils.showLoading(forTargetVC: self)
        viewModel.getFilters(keyword: filtersModel.keyword ?? "", category: filtersModel.categoryID?.toString ?? "", shop_id: shopId, featured: 0, top_products: 0, brand: "",brand_id: filtersModel.brandID ?? 0){ [self] (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    filtersModel = appliedFilters ?? filtersModel
                    btnClear.isHidden = false
                    btnApply.isHidden = false
                    for i in 0..<(viewModel.filterResponseData?.filters?.count ?? 0) {
                        
                        let filterType = viewModel.filterResponseData?.filters?[i].type
                        
                        switch filterType{
                        case .categories:
                            
                            if isComingFromShopFilter == true {
                                categoryArray = viewModel.filterResponseData?.filters?[i].categoriesArr ?? []
                                selectedCategoryModel = filtersModel.seletedCategory
                            } else {
                                categories = getExpandedCategories(forCategories: viewModel.filterResponseData?.filters?[i].categoriesArr ?? [])
                                 self.categories.forEach({print($0.child_depth)})
                                for i in 0..<(filtersModel.seletedCategory.count ) {
                                    let ids = filtersModel.seletedCategory[i].seletedId
                                    self.selectedCatIds = ids.toInt
                                    self.selectedCategoryModel = filtersModel.seletedCategory
                                    var tempParent = filtersModel.seletedParentCategory
                                    for parent in tempParent {
                                        if categories.contains(parent) {
                                            let indx = categories.firstIndex(of: parent)
                                            categories[indx ?? 0].isExpanded.toggle()
                                            categories = getExpandedCategories(forCategories: viewModel.filterResponseData?.filters?[0].categoriesArr ?? [])
                                            let ind = tempParent.firstIndex(of: parent)
                                            tempParent.remove(at: ind ?? 0)
                                        }
                                    }
                                }
                            }
                            
                        case .brands:
                              brandArray = viewModel.filterResponseData?.filters?[i].brandsArr ?? []
                              localAppliedFilters = filtersModel.seletedbrands
                        case .sortBy:
                            break
                            
                        case .price:
                            
                          //  if filtersModel.maxPriceRange !=  "" {
                                
                                
                           // } else {
//
//                            if filtersModel.maxPriceRange != "" {
//                                selectedPrice = viewModel.filterResponseData?.filters?[i].priceArr ?? []
//                            } else {
                                priceArr = viewModel.filterResponseData?.filters?[i].priceArr ?? []
                           // }
                           // }
                         
                        case .options:
                            optionsArray = viewModel.filterResponseData?.filters?[i].mapOptions ?? []
                            if filtersModel.otherSelectedFilters.count > 0 {
                                self.selectedIDs = filtersModel.otherSelectedFilters
                            }
                           
                        case .condition:
                            conditionArr = viewModel.filterResponseData?.filters?[i].conditionArr ?? []
                            if  filtersModel.conditions.count  > 0 {
                                self.selectedConditionIds = filtersModel.conditions
                            }
                           
                        default:
                            break
                        }
                    }
    
                    self.tblVwFilterType.reloadData()
                    self.tblVwFilterList.reloadData()
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}

//MARK:- UISearchBarDelegate
extension NewFilterVC: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
            DispatchQueue.main.async { [self] in
                searchBar.resignFirstResponder()
                searchBar.text = ""
                self.searching = false
                self.tblVwFilterList.reloadData()
            }
        } else {
            searchedBrandsArray = brandArray.filter({ $0.brand_name?.lowercased().contains(searchText.lowercased()) ?? false})
            searching = true
            tblVwFilterList.reloadData()
        }
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searching = false
        searchBar.text = ""
        tblVwFilterList.reloadData()
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let text = searchBar.text?.emptyIsNIL else {
            searchBar.resignFirstResponder()
            return
        }
         searchBar.resignFirstResponder()
        searchedBrandsArray = brandArray.filter({ $0.brand_name?.lowercased().contains(text.lowercased()) ?? false})
        searching = true
        tblVwFilterList.reloadData()

    }
}
