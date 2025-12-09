//
//  MainCategoryListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/2/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Firebase
import FirebaseAnalytics
import IQKeyboardManagerSwift

class MainCategoryListVC: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    private lazy var categoriesManger : AppCategoriesManager = {
        return AppCategoriesManager()
    }()
    
    @IBOutlet weak var micBtn: MSBButton!
    @IBOutlet weak var categoryListLbl: UILabel!
    @IBOutlet weak var categoryListTableview: UITableView!
    @IBOutlet weak var searchView: UISearchBar!
    @IBOutlet weak var tableviewHeight: NSLayoutConstraint!
    @IBOutlet weak var productSearchtblView: UITableView!
    @IBOutlet weak var searchViewHeight: NSLayoutConstraint!
    @IBOutlet weak var headerView: NavigationHeaderView!
    private var searchTextstr: String? {
        didSet {
            NSObject.cancelPreviousPerformRequests(withTarget: self, selector: #selector(self._performSearch), object: nil)
            perform(#selector(self._performSearch), with: nil, afterDelay: 0.5)
        }
    }
    
    var isComingFromMenuScreen = false
    var isComingFromSearchScreen = false
    var isComingFromHomeScreen = false
    
    override func viewDidLoad() {
        self.navigationController?.navigationBar.isHidden = false
        super.viewDidLoad()
        setupUI()
        categoryListApi()
    }
  
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        self.hidesBottomBarWhenPushed = true
        IQKeyboardManager.shared.enable = false
        searchView.autocapitalizationType = .none
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
        // tabBarController?.tabBar.isHidden = true
        if isComingFromHomeScreen {
            isComingFromHomeScreen = false
            let storyboard = AppStoryboard.CategorySearch.instance
            let voiceSearchVC = storyboard.instantiateViewController(withIdentifier: "VoiceSearchVC") as! VoiceSearchVC
            voiceSearchVC.hidesBottomBarWhenPushed = true
            voiceSearchVC.delegate = self
            voiceSearchVC.modalPresentationStyle = .overCurrentContext
            self.navigationController?.present(voiceSearchVC, animated: true, completion: nil)
            return
        }
        searchView.becomeFirstResponder()
    }

    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
        IQKeyboardManager.shared.enable = true
        // tabBarController?.tabBar.isHidden = false
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_search")
    }
    
    
    func setupUI(){
        categoryListTableview.isHidden = true
        edgesForExtendedLayout = UIRectEdge.bottom
        extendedLayoutIncludesOpaqueBars = true
//        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
//        self.navigationItem.title = "app_search".localized
        self.setupHeaderView()
        categoryListLbl.attributedText = "app_browse_by_category".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15.0)!, range: nil)
        micBtn.tintColor = .greemTranstationColor
        if isComingFromMenuScreen == false {
            searchView.isHidden = false
            let textFieldInsideUISearchBar = searchView.value(forKey: "searchField") as? UITextField
            textFieldInsideUISearchBar?.placeholder = "app_i_am_looking_for".localized + "..."
      //    textFieldInsideUISearchBar?.becomeFirstResponder()
            searchView.delegate = self
            textFieldInsideUISearchBar?.backgroundColor = .white
            textFieldInsideUISearchBar?.textColor = UIColor.black
            textFieldInsideUISearchBar?.font = textFieldInsideUISearchBar?.font?.withSize(14)
        } else {
            searchViewHeight.constant = 0
            searchView.isHidden = true
        }
    }
    
    @IBAction func micBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.CategorySearch.instance
        let voiceSearchVC = storyboard.instantiateViewController(withIdentifier: "VoiceSearchVC") as! VoiceSearchVC
        voiceSearchVC.hidesBottomBarWhenPushed = true
        voiceSearchVC.delegate = self
        voiceSearchVC.modalPresentationStyle = .overCurrentContext
        self.navigationController?.present(voiceSearchVC, animated: true, completion: nil)
    }
}

//MARK:- UISearch Delegate Methods

extension MainCategoryListVC: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        searchTextstr = searchText
    }
    
    @objc  func _performSearch(){
        guard let text = searchTextstr?.emptyIsNIL else {
//            categoryListTableview.isHidden = false
            if isComingFromMenuScreen == true {
                productSearchtblView.isHidden = true
//                categoryListTableview.isHidden = false
            } else {
                categoryListLbl.isHidden = false
                productSearchtblView.isHidden = true
//                categoryListTableview.isHidden = false
            }
            
            return
        }
        self.productAutoListApi(keyword: text)
        productSearchtblView.isHidden = false
//        categoryListTableview.isHidden = true
        categoryListLbl.isHidden = true
    }
    
    func openProductListPage(type: ProductListingType, id: String, title: String) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let productListVC = storyboard.instantiateViewController(withIdentifier: "ProductListingViewController") as! ProductListingViewController
        productListVC.productListingType = type
        productListVC.listingId = id
        productListVC.navigationTitle = title
        productListVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(productListVC, animated: true)
    }
    
    func openProductDetailPage( productId: String) {
        let storyboard = AppStoryboard.Product.instance
        let productListVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
        productListVC.productID = productId
        productListVC.pageCount = 1
        productListVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(productListVC, animated: true)
    }
    
    //MARK:- Search Button Action
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        if (searchBar.text ?? "").count>2{
            guard let text = searchBar.text?.emptyIsNIL else {
                searchBar.resignFirstResponder()
                return
            }
            searchBar.resignFirstResponder()
            openProductListPage(type: .searchBykeyword, id: "", title: text)
        }else{
            return
        }
        
        
    }
}

extension MainCategoryListVC : SearchVoiceTextDelegate {
    func searchVoiceTextData(_ class: VoiceSearchVC, voiceText: String) {
        searchView.text = voiceText
        guard let text = voiceText.emptyIsNIL else {
//            categoryListTableview.isHidden = false
            if isComingFromMenuScreen == true {
                productSearchtblView.isHidden = true
//                categoryListTableview.isHidden = false
            } else {
                categoryListLbl.isHidden = false
                productSearchtblView.isHidden = true
//                categoryListTableview.isHidden = false
            }
            return
        }
        self.view.endEditing(true)
       // searchViewHeight.constant = 50.0
        self.productAutoListApi(keyword: text)
        productSearchtblView.isHidden = false
//        categoryListTableview.isHidden = true
        categoryListLbl.isHidden = true
    }
}

//MARK:- Tableview Methods

extension MainCategoryListVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == categoryListTableview {
            return categoriesManger.categoryResponseModel?.categoryItems?.count ?? 0
        }
        else {
            if (viewModel.productAutocompleteList?.suggestions?.tags?.count ?? 0) == 0 {
                return viewModel.productAutocompleteList?.suggestions?.products?.count ?? 0
            } else {
                return viewModel.productAutocompleteList?.suggestions?.tags?.count ?? 0
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == categoryListTableview {
            let cell = tableView.dequeueReusableCell(withIdentifier: "mainCategoryCell", for: indexPath) as! mainCategoryCell
            let categoryListData = categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row]
            cell.expandArrow.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
            cell.categoryNameTxt.text = categoryListData?.prodcat_name
            if let url = URL(string: categoryListData?.icon ?? "") {
                cell.categoryImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
            cell.selectionStyle = .none
            return cell
        }
        else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
            if (viewModel.productAutocompleteList?.suggestions?.tags?.count ?? 0) == 0 {
                cell.textLabel?.text = viewModel.productAutocompleteList?.suggestions?.products?[indexPath.row].selprod_title
            } else {
                cell.textLabel?.text = viewModel.productAutocompleteList?.suggestions?.tags?[indexPath.row].tag_name
            }
            
            cell.textLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
            cell.textLabel?.textColor = .userAunteticationPageColor
            cell.selectionStyle = .none
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableView == categoryListTableview {
            //            if categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].isLastChildCategory == "0" {
            //                let storyboard = AppStoryboard.ShowCategory.instance
            //                let subCatVc = storyboard.instantiateViewController(withIdentifier: "SubCategoryVC") as! SubCategoryVC
            //                let categorydata = categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row]
            //                subCatVc.categoryID = (categorydata?.prodcat_id)!.toInt!
            //                subCatVc.categoryName = categorydata?.prodcat_name ?? ""
            //                subCatVc.hidesBottomBarWhenPushed = true
            //                subCatVc.isFromSearch = true
            //                self.navigationController?.pushViewController(subCatVc, animated: true)
            //            } else {
            //                guard let  catID = categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].prodcat_id  else { return }
            //                let catName = categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].prodcat_name ?? ""
            //                openProductListPage(type: .categoryList, id: catID, title: catName)
            //            }
            openAllProductListPage(type: .categoryList, id: categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].prodcat_id ?? "", title:  categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].prodcat_name ?? "")
        }
        else {
            
//            var tagNameArr:[String?]?
//            var categoryIDs:[String?]?
//            var brandIDs:[String?]?
//            var productId:String?
//            if (viewModel.productAutocompleteList?.suggestions?.tags?.count ?? 0) > 0 {
//
//                tagNameArr = viewModel.productAutocompleteList?.suggestions?.tags?.map({$0.tag_name })
//
//            } else if (viewModel.productAutocompleteList?.suggestions?.categories?.count ?? 0) > 0{
//
//                categoryIDs = viewModel.productAutocompleteList?.suggestions?.categories?.map({$0.category_id})
//
//            }else if (viewModel.productAutocompleteList?.suggestions?.brands?.count ?? 0) > 0{
//
//                brandIDs = viewModel.productAutocompleteList?.suggestions?.brands?.map({$0.brand_id})
//
//            }else if (viewModel.productAutocompleteList?.suggestions?.products?.count ?? 0) > 0{
//                productId = viewModel.productAutocompleteList?.suggestions?.products?[indexPath.row].selprod_id
//            }
            
            
            if (viewModel.productAutocompleteList?.suggestions?.tags?.count ?? 0) == 0 {
                let id = viewModel.productAutocompleteList?.suggestions?.products?[indexPath.row].selprod_id ?? ""
                openProductDetailPage(productId: id)
            } else {
                let textStr = viewModel.productAutocompleteList?.suggestions?.tags?[indexPath.row].tag_name ?? ""
                openProductListPage(type: .searchBykeyword, id: "", title: textStr)
            }
            
        }
    }
}

//MARK:- Api Methods

extension MainCategoryListVC {
    func categoryListApi(){
        Utils.showLoading(forTargetVC: self)
        categoriesManger.getCategoryList(parentId: 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.categoryListTableview.reloadData()
                } else {
                    self.showAlert(message: message)
                }
            }else{
                if error?.code == -1009{
                }
            }
        }
    }
    
    func productAutoListApi(keyword : String){
        print("Request String:", keyword)
        
        viewModel.productSearch(keyword: keyword){ (success, message, error) in
            if error == nil{
                if success{
                    self.productSearchtblView.reloadData()
                    
                } else {
                    self.productSearchtblView.isHidden = true
                    if self.isComingFromMenuScreen == true {
                        
                    } else {
//                        self.categoryListTableview.isHidden = false
                        self.categoryListLbl.isHidden = false
                    }
                    
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}
extension MainCategoryListVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
