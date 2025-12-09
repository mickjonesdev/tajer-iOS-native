//
//  topBannerCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol topBannerDelegate: AnyObject {
    func topbannerData(_ cell: topBannerCell, didUpdateOptionRow urlString : String,topBanner : Banners?)
}

class topBannerCell: UITableViewCell {
    @IBOutlet weak var topBannerCollectionview: UICollectionView!
    var topBanner : HomePageBannerModel?
    var delegate : topBannerDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        topBannerCollectionview.delegate = self
        topBannerCollectionview.dataSource = self
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func settopBanner(topBanner : HomePageBannerModel?){
        self.topBanner = topBanner
        topBannerCollectionview.reloadData()
     }

}


//MARK:- CollectionView Method

extension topBannerCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return topBanner?.banners?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        collectionView.register(UINib.init(nibName: "bannerViewXib", bundle: nil), forCellWithReuseIdentifier: "baneerTop")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "baneerTop", for: indexPath) as! bannerViewXib
        if let url = URL(string: topBanner?.banners?[indexPath.row].banner_image_url ?? "") {
            cell.bannerImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
          let width = collectionView.frame.size.width
        return CGSize(width: width, height: frame.size.height)
        }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.topbannerData(self, didUpdateOptionRow: topBanner?.banners?[indexPath.row].banner_url ?? "", topBanner: topBanner?.banners?[indexPath.row])
    }
 }
