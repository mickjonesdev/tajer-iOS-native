//
//  CategoryListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/13/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import SDWebImage

class CategoryListVC: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    private lazy var featureCategoryManger: YKFeatureCategoryManager = {
        return YKFeatureCategoryManager()
    }()
    
    
    
    @IBOutlet weak var categoryListTblview: UITableView!
    var categoryId = ""
    var categoryname = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
       // categoryListApi()
         featureCategoryListApi()
        self.navigationItem.title = categoryname
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        categoryListTblview.register(UINib.init(nibName: "categorycellXib", bundle: nil), forCellReuseIdentifier: "categorycellXib")
       
    }
    
  
}

//MARK:- Tableview Methods

extension CategoryListVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return featureCategoryManger.featureCategoryListVM?.collectionItems?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "categorycellXib") as! categorycellXib
        let categoryParent = featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row]
        cell.selectionStyle = .none
        cell.categoryType.text = categoryParent?.prodcat_name
      //  cell.visualView.alpha = 0.6
        if let url = URL(string: categoryParent?.image ?? "") {
            cell.categoryImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        let mainView =  self.view.frame.size.width / 2  - 10
        if (indexPath.row % 2 == 0){
            cell.visualLeadingconstant.constant =  0
            cell.visualtrailingConstant.constant = mainView
        } else {
            cell.visualtrailingConstant.constant = 0
            cell.visualLeadingconstant.constant =  mainView
            
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let singleProductVC = storyboard.instantiateViewController(withIdentifier: "ProductListingViewController") as! ProductListingViewController
        singleProductVC.listingId = featureCategoryManger.featureCategoryListVM?.collectionItems?[indexPath.row].prodcat_id ?? ""
      //  singleProductVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(singleProductVC, animated: true)
    }
    //categoryId
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return tableView.frame.size.width / 3.5
       // return 100
    }
    
}


//MARK:- API Method
extension CategoryListVC {
    /*func categoryListApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.getCategoryList(parentId: 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.navigationItem.title = self.viewModel.featureCategoryList?.collection?.collection_name
                    self.categoryListTblview.reloadData()
                } else {
                 self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    */
    func featureCategoryListApi(){
        Utils.showLoading(forTargetVC: self)
        featureCategoryManger.featureCategory(collection_id: categoryId){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.categoryListTblview.reloadData()
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}
