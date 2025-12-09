//
//  MultipleCategoryCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//protocol singlebannerTypeDelegate: AnyObject {
//    func singleBannerData(_ cell: SingleBannerCell, didUpdateOptionRow categoryId : String,categoryData : CollectionDataModel?)
//}


class MultipleCategoryCell: UITableViewCell {
    
    @IBOutlet weak var categoryTableView: UITableView!
    //MARK:- Variables
    var categoryList : [CollectionDataModel]? = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        categoryTableView.dataSource = self
        categoryTableView.delegate = self
        // Initialization code
    }
    
    func setCategoryListData(categoryListData : [CollectionDataModel] = []) {
        categoryList = categoryListData
        categoryTableView.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

extension MultipleCategoryCell : UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return categoryList?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "header") as! headerView
        cell.sectiontypeLbl.text! = categoryList?[section].collection_name ?? ""
        return cell
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "MultipleCategorySubCell", for: indexPath) as! MultipleCategorySubCell
        if let url = URL(string: categoryList?[indexPath.section].collection_image ?? "") {
            cell.categoryImag.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if categoryList?[indexPath.section].collection_type == "1" {
            Utils.topViewController()?.openProductListing(collectionId: categoryList?[indexPath.section].collection_id ?? "", collectionType: categoryList?[indexPath.section].collection_name ?? "", isSeeSponsredProduct: false)
        } else if (categoryList?[indexPath.section].collection_type == "2") {
            Utils.topViewController()?.opencategoryListing(collectionId: categoryList?[indexPath.section].collection_id ?? "", collectionType: categoryList?[indexPath.section].collection_name ?? "")
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 200
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 45
    }
    
}

