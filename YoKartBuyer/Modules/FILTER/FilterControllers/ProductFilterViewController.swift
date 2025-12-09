//
//  ProductFilterViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 10/1/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//SWITCH CASE

enum filterPageSections: Int {
    case categoryHeader = 0
    case categorTagView
    case brandHeader
    case brandTagView
    case rangeSlider
}
class ProductFilterViewController: BaseVC {
    
    //MARK:- INIT
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    //MARK:- Variables
    private var filterResponseData: GetFilterDataModel?
    private var newFilters : YKGetProductListFilter!
    private var initialFilter : YKGetProductListFilter!
    var isSeletedResetBtn = false
    var isComingFromShopFilter = false
    var resetFilters: YKGetProductListFilter!
    var appliedFilters: YKGetProductListFilter?
    weak var delegate : seltedFilterDelegate?
    var filterCellType : [filterPageSections] = []
    var seletdBrandArr : [BrandsModel] = []
    
    //MARK:- IBOutlets
    @IBOutlet weak var filterOptionTableview: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "filter".localized
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        newFilters = appliedFilters ?? resetFilters
        getFilter(isFilterReset : true)
    }
    
    
}

//MARK:- Tableview Methods

extension ProductFilterViewController : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filterCellType.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellType = filterCellType[indexPath.row]
        switch cellType {
        case .categoryHeader:
            let cell = tableView.dequeueReusableCell(withIdentifier: "CategoryHeaderCell", for: indexPath) as! CategoryHeaderCell
            cell.selectionStyle = .none
            return cell
            
        case .categorTagView:
            let cell = tableView.dequeueReusableCell(withIdentifier: "CategoryListViewCell", for: indexPath) as! CategoryListViewCell
            cell.delegate = self
            cell.tapIndex = indexPath.row
            cell.selectionStyle = .none
            return cell
            
        case .brandHeader:
            let cell = tableView.dequeueReusableCell(withIdentifier: "BrandHeaderCell", for: indexPath) as! BrandHeaderCell
            cell.selectionStyle = .none
            return cell
            
        case .brandTagView:
            let cell = tableView.dequeueReusableCell(withIdentifier: "BrandListViewCell", for: indexPath) as! BrandListViewCell
            cell.delegate = self
            cell.setupBrandData(seletdBrand: seletdBrandArr)
            cell.brandTapIndex = indexPath.row
            cell.selectionStyle = .none
            return cell
            
        case .rangeSlider:
            let cell = tableView.dequeueReusableCell(withIdentifier: "RangeSliderFilterCell", for: indexPath) as! RangeSliderFilterCell
            cell.selectionStyle = .none
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let cellType = filterCellType[indexPath.row]
        switch cellType {
        case .categoryHeader:
            return 45
        case .categorTagView:
            return UITableView.automaticDimension
        case .brandHeader:
            return 45
        case .brandTagView:
            return UITableView.automaticDimension
        case .rangeSlider:
            return 150
        }
    }
        
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let cellType = filterCellType[indexPath.row]
        switch cellType {
        case .categoryHeader:
            print(indexPath.row)
        case .categorTagView:
            print(indexPath.row)
        case .brandHeader:
            let storyboard = AppStoryboard.Filter.instance
            let filterVC = storyboard.instantiateViewController(withIdentifier: "FilterBrandsVC") as!  FilterBrandsVC
            filterVC.brandArray = viewModel.filterResponseData?.brandsArr ?? []
      //      filterVC.seletedbrandsArray = newFilters?.seletedbrands ?? []
            filterVC.delegate = self
            self.navigationController?.present(filterVC, animated: true, completion: nil)
        case .brandTagView:
            print(indexPath.row)
        case .rangeSlider:
            print(indexPath.row)
        }
    }
}


//MARK:- API Method

extension ProductFilterViewController {
    func getFilter(isFilterReset : Bool){
        let brandId = newFilters.brandID ?? 0
        viewModel.getFilters(keyword: "", category: newFilters?.categoryID?.toString ?? "", shop_id: 0, featured: 0, top_products: 0, brand: "",brand_id: brandId){ (success, message, error) in
            if error == nil{
                if success{
                    self.setupDataModelResponse()
                }
            }else{
                if error?.code == -1009{
                }
            }
        }
    }
}

//MARK:- Setup DataModel Regarding Tableview Cell

extension ProductFilterViewController {
    func setupDataModelResponse() {
        let filterResponse = viewModel.filterResponseData
        if filterResponse?.categoriesArr?.count != nil {
           filterCellType.append(.categoryHeader)
        }
        if filterResponse?.categoriesArr?.count != nil {
            filterCellType.append(.categorTagView)
        }
        if filterResponse?.brandsArr?.count != 0 {
            filterCellType.append(.brandHeader)
        }
        if filterResponse?.brandsArr?.count != 0 {
            filterCellType.append(.brandTagView)
        }
        filterCellType.append(.rangeSlider)
        filterOptionTableview.reloadData()
    }
    
}

//MARK:- Protocol Delegate Method

//MARK:- Category Protocol
extension ProductFilterViewController : reloadCategoryCellDelegate {
    func seletedCategoryItems(category: [SelectedItemsModel], tapIndex: Int?) {
        UIView.setAnimationsEnabled(false)
        self.filterOptionTableview.beginUpdates()
        let myIndexPath = IndexPath(row: tapIndex ?? 0, section: 0)
        self.filterOptionTableview.reloadRows(at: [myIndexPath], with:UITableView.RowAnimation.none)
        self.filterOptionTableview.endUpdates()
    }
}

//MARK:- Brands Protocol

extension ProductFilterViewController : reloadBrandCellDelegate {
    func seletedBrandItems(brands: [BrandsModel], tapIndex: Int?) {
        UIView.setAnimationsEnabled(false)
        self.filterOptionTableview.beginUpdates()
        let myIndexPath = IndexPath(row: tapIndex ?? 0, section: 0)
        self.filterOptionTableview.reloadRows(at: [myIndexPath], with:UITableView.RowAnimation.none)
        self.filterOptionTableview.endUpdates()
    }
 }

//MARK:- Protocol Delegate Method

extension ProductFilterViewController : selectedBrandsdelegate {
    func seletedBrands(selectedBrands: [BrandsModel]) {
        seletdBrandArr.removeAll()
        newFilters?.seletedbrands = selectedBrands.filter({$0.isSeletedBrand == true })
        seletdBrandArr = selectedBrands.filter({$0.isSeletedBrand == true })
        UIView.setAnimationsEnabled(false)
        self.filterOptionTableview.beginUpdates()
        let myIndexPath = IndexPath(row: 3, section: 0)
        self.filterOptionTableview.reloadRows(at: [myIndexPath], with:UITableView.RowAnimation.none)
        self.filterOptionTableview.endUpdates()
     }
}
