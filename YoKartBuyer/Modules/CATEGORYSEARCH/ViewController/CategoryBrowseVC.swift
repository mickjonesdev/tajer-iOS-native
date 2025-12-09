//
//  CategoryBrowseVC.swift
//  YoKartBuyer
//
//  Created by Mac on 12/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
protocol ShowHideLoaderDelegate:AnyObject{
    func showHideLoader(isloading:Bool,message:String?)
    func showHideReadAllNotification(isHidden:Bool)
}
class CategoryBrowseVC: BaseVC {
    
    private lazy var categoriesManger: AppCategoriesManager = {
           return AppCategoriesManager()
       }()
    weak var showHideLoaderDelegate:ShowHideLoaderDelegate?
    @IBOutlet weak var categoryTableView: UITableView!
    
    var callBackDropDownBtnObj : ((String,String)->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        categoryListApi()
        self.navigationController?.navigationBar.isHidden = true
    }
}

//MARK:- Tableview Methods

extension CategoryBrowseVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return categoriesManger.categoryResponseModel?.categoryItems?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "BrowseCategoryCell", for: indexPath) as! BrowseCategoryCell
            let categoryListData = categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row]
        
       // plus_cat
        if categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].isLastChildCategory == "0" {
            cell.expandImg.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
            
        } else {
            cell.expandImg.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
        }
        
        cell.btnNextSubCategory.tag = indexPath.row
        if indexPath.row == 0 {
            cell.categoryImage.image = UIImage(named: "comming_soon")
        }
        
        
        cell.btnNextSubCategory.addTarget(self, action: #selector(btnNextSubCatAction), for: .touchUpInside)
          //  cell.expandImg.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
            cell.categoryName.text = categoryListData?.prodcat_name
            if let url = URL(string: categoryListData?.icon ?? "") {
             cell.categoryImage.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
            }
            cell.selectionStyle = .none
            return cell
        
    }
   
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
//        if categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].isLastChildCategory == "0" {
//            let storyboard = AppStoryboard.ShowCategory.instance
//            let subCatVc = storyboard.instantiateViewController(withIdentifier: "SubCategoryVC") as! SubCategoryVC
//            let categorydata = categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row]
//            subCatVc.categoryID = (categorydata?.prodcat_id)!.toInt!
//            subCatVc.categoryName = categorydata?.prodcat_name ?? ""
//            subCatVc.hidesBottomBarWhenPushed = true
//            self.navigationController?.pushViewController(subCatVc, animated: true)
//        } else {
            openAllProductListPage(type: .categoryList, id: categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].prodcat_id ?? "", title:  categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].prodcat_name ?? "")
       // }
    }
    
    //MARK:- IBAction's
    @objc func btnNextSubCatAction(_ sender: UIButton) {
    
        if categoriesManger.categoryResponseModel?.categoryItems?[sender.tag].isLastChildCategory == "0" {
            let categorydata = categoriesManger.categoryResponseModel?.categoryItems?[sender.tag]
            self.callBackDropDownBtnObj?((categorydata?.prodcat_id)!,  categorydata?.prodcat_name ?? "")
            
//            let storyboard = AppStoryboard.ShowCategory.instance
//            let subCatVc = storyboard.instantiateViewController(withIdentifier: "SubCategoryVC") as! SubCategoryVC
//
//            subCatVc.categoryID = (categorydata?.prodcat_id)!.toInt!
//            subCatVc.categoryName = categorydata?.prodcat_name ?? ""
//            subCatVc.hidesBottomBarWhenPushed = true
//            self.navigationController?.pushViewController(subCatVc, animated: true)
        } else {
            openAllProductListPage(type: .categoryList, id: categoriesManger.categoryResponseModel?.categoryItems?[sender.tag].prodcat_id ?? "", title:  categoriesManger.categoryResponseModel?.categoryItems?[sender.tag].prodcat_name ?? "")
        }
        
     }
    
}

//MARK:- Api Methods

extension CategoryBrowseVC {
    func categoryListApi(){
        //Utils.showLoading(forTargetVC:self)
        showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        categoriesManger.getCategoryList(parentId: 0){ (success, message, error) in
            self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
            if error == nil{
                if success{
                    //Utils.removeEmptyIndicationView(inView: self.view)
                    self.categoryTableView.reloadData()
                    } else {
                        self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: "app_no_data_found".localized)
                    }
                }else{
                if error?.code == -1009{
                }
                }
            }
       }
}
