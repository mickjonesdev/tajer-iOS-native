//
//  BottomBannerCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit


protocol middleBannerDelegate: AnyObject {
    func middleBannerData(_ cell: BottomBannerCell, didUpdateOptionRow urlString : String,middleBanner : Banners?)
}

class BottomBannerCell: UITableViewCell {
    
    @IBOutlet weak var middleBannerCollectionView: UICollectionView!
    
    //MARK:-Variables
    var middlebanner : HomePageBannerModel?
    var delegate : middleBannerDelegate?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        middleBannerCollectionView.dataSource = self
        middleBannerCollectionView.delegate = self
        // Initialization code
    }
    
    func setupMidelBannerCell(middleBannerData : HomePageBannerModel?) {
        middlebanner = middleBannerData
        middleBannerCollectionView.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

extension BottomBannerCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return middlebanner?.banners?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        collectionView.register(UINib.init(nibName: "bannerViewXib", bundle: nil), forCellWithReuseIdentifier: "cell")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! bannerViewXib
        if let url = URL(string: middlebanner?.banners?[indexPath.row].banner_image_url ?? "") {
            cell.bannerImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: frame.size.height)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.middleBannerData(self, didUpdateOptionRow: middlebanner?.banners?[indexPath.row].banner_url ?? "", middleBanner: middlebanner?.banners?[indexPath.row])
    }
}
