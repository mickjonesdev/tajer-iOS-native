//
//  PendingReviewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class PendingReviewCell: UITableViewCell {
    @IBOutlet weak var pendingReviewCollectionView: UICollectionView!
    
    var reviewList : [PendingForReviews] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        pendingReviewCollectionView.register(UINib.init(nibName: "PendingReviewCellxib", bundle: nil), forCellWithReuseIdentifier: "PendingReviewCellxib")
        pendingReviewCollectionView.dataSource = self
        pendingReviewCollectionView.delegate = self
        // Initialization code
    }

    func setupPendingReviewData(review : [PendingForReviews]?) {
        reviewList = review ?? []
        pendingReviewCollectionView.reloadData()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- CollectionView Method

extension PendingReviewCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return reviewList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PendingReviewCellxib", for: indexPath) as! PendingReviewCellxib
        cell.productNameTxt.text = reviewList[indexPath.item].selprod_title
        cell.productOptionTxt.text = reviewList[indexPath.item].optionsTitle
        if let url = URL(string: reviewList[indexPath.item].product_image_url ?? "") {
            cell.productRating.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: 130)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let reviewData = reviewList[indexPath.row]
        Utils.topViewController()?.openRatingViewPage(selproductId: reviewData.op_id ?? "0", productNameStr: reviewData.selprod_title ?? "", productImage: reviewData.product_image_url ?? "", shopName: "")
    }
}
