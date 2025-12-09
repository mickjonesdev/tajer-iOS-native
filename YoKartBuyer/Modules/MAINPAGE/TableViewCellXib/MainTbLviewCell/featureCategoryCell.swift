//
//  featureCategoryCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol viewCategoryDelegate {
    func featureCategory(categoryID : String,categoryname : String)
}


class featureCategoryCell: UITableViewCell {
  
    @IBOutlet weak var featureCollectionView: UICollectionView!
    var featureCategories =  [CategoriesModel]()
    var featurecategoryDelegate : viewCategoryDelegate?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        featureCollectionView.delegate = self
        featureCollectionView.dataSource = self
    }

    func setFeatureCategory(categoies : [CategoriesModel] = []){
        featureCategories = categoies
      featureCollectionView.reloadData()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- CollectionView Method

extension featureCategoryCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if featureCategories.count < 3 {
          return featureCategories.count
        } else {
            return 3
        }
     }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        collectionView.register(UINib.init(nibName: "homeCategoryCell", bundle: nil), forCellWithReuseIdentifier: "featurecatCell")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "featurecatCell", for: indexPath) as! homeCategoryCell
        if let url = URL(string: featureCategories[indexPath.row].category_image_url ?? "") {
            cell.categoryImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
         cell.categoryName.text = featureCategories[indexPath.row].prodcat_name
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        featurecategoryDelegate?.featureCategory(categoryID: featureCategories[indexPath.row].prodcat_id ?? "", categoryname:  featureCategories[indexPath.row].prodcat_name ?? "")
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width / 3  - 10
        return CGSize(width: width, height: 180)
    }
    
}
