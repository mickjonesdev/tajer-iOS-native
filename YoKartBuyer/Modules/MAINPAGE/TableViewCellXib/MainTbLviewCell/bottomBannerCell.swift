//
//  bottomBannerCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

protocol bottombannerDelegate: AnyObject {
    func bottombannerData(_ cell: bottomBannerCell, didUpdateOptionRow urlString : String,bottomBanner : Banners?)
}

class bottomBannerCell: UITableViewCell {
    @IBOutlet weak var bottomBannerCollectionView: UICollectionView!
    
    var bottomBanner : HomePageBannerModel?
    var delegate : bottombannerDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        bottomBannerCollectionView.dataSource = self
        bottomBannerCollectionView.delegate = self
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setbottomBanner(bottomBanner : HomePageBannerModel?){
        self.bottomBanner = bottomBanner
        bottomBannerCollectionView.reloadData()
    }

}

//MARK:- CollectionView Method

extension bottomBannerCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return bottomBanner?.banners?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        collectionView.register(UINib.init(nibName: "bannerViewXib", bundle: nil), forCellWithReuseIdentifier: "bannerBottom")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "bannerBottom", for: indexPath) as! bannerViewXib
        if let url = URL(string: bottomBanner?.banners?[indexPath.row].banner_image_url ?? "") {
            cell.bannerImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: frame.size.height)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.bottombannerData(self, didUpdateOptionRow: bottomBanner?.banners?[indexPath.row].banner_url ?? "", bottomBanner: bottomBanner?.banners?[indexPath.row])
    }
}


//bannerBottom
