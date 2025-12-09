//
//  SingleBannerCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

protocol singlebannerTypeDelegate: AnyObject {
    func singleBannerData(_ cell: SingleBannerCell, didUpdateOptionRow categoryId : String,categoryData : CollectionDataModel?)
}

class SingleBannerCell: UITableViewCell {
    @IBOutlet weak var categoryBannerCollectionView: UICollectionView!
    
    //MARK:- Variables
    var delegate : singlebannerTypeDelegate?
    var bannerData : CollectionDataModel?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        categoryBannerCollectionView.dataSource = self
        categoryBannerCollectionView.delegate = self
        // Initialization code
    }
    
    func setupBannerData(categoryData : CollectionDataModel?) {
        bannerData = categoryData
        categoryBannerCollectionView.reloadData()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- Collection View Methods

extension SingleBannerCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        collectionView.register(UINib.init(nibName: "bannerViewXib", bundle: nil), forCellWithReuseIdentifier: "bannerViewXib")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "bannerViewXib", for: indexPath) as! bannerViewXib
        if let url = URL(string: bannerData?.collection_image ?? "") {
            cell.bannerImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: frame.size.height)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.singleBannerData(self, didUpdateOptionRow: "", categoryData: bannerData)
    }
    
    
}
