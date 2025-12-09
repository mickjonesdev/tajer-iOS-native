//
//  brandListcell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol brandsProductsDelegate {
    func selectdbrandProduct(brandID : String,brandName : String?)
}

class brandListcell: UITableViewCell {
    @IBOutlet weak var brandListCollectionView: UICollectionView!
    
    var brandsList = [BrandsModel]()
    var delegate : brandsProductsDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        brandListCollectionView.delegate = self
        brandListCollectionView.dataSource = self
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setBrandList(brands : [BrandsModel]){
       brandsList = brands
       brandListCollectionView.reloadData()
    }

}

extension brandListcell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return brandsList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        collectionView.register(UINib.init(nibName: "brandsCellxib", bundle: nil), forCellWithReuseIdentifier: "brand")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "brand", for: indexPath) as! brandsCellxib
        if let url = URL(string: brandsList[indexPath.row].brand_image ?? "") {
            cell.brandogoImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
   
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width / 3
        return CGSize(width: width, height: 65)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.selectdbrandProduct(brandID: brandsList[indexPath.row].brand_id, brandName: brandsList[indexPath.row].brand_name)
    }
}
