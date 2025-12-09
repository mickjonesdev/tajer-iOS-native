//
//  TopHeaderCell.swift
//  YoKartBuyer
//
//  Created by SUMIT on 02/05/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class TopHeaderCell: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    private var orderStatus = [ProfileOptions]()
    var userInfoViewModel: UserVM?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        registerCollectionCell()
    }
    
    func registerCollectionCell() {
        let nib = UINib(nibName: "OrderStatusCell", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: "OrderStatusCell")
        collectionView.delegate = self
        collectionView.dataSource = self
        
        let collectionViewLayout = UICollectionViewFlowLayout()
        collectionViewLayout.scrollDirection = .vertical
        collectionView.collectionViewLayout = collectionViewLayout
    }

    
    func setDataFor(optionType : [ProfileOptions],userInfo: UserVM?) {
        self.userInfoViewModel = userInfo
        orderStatus = optionType
        collectionView.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
}

extension TopHeaderCell: UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return orderStatus.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "OrderStatusCell", for: indexPath) as! OrderStatusCell
        cell.titleLbl.attributedText = orderStatus[indexPath.row].title.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansMedium, size: 13.0)!, range: nil)
        if orderStatus[indexPath.row] == .orders {
            cell.subTitleLbl.attributedText = orderStatus[indexPath.row].subTitle?.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansMedium, size: 11.0)!, range: nil)
        }
        if orderStatus[indexPath.row] == .returnRequest {
            cell.subTitleLbl.attributedText = "\(userInfoViewModel?.userInfoData.personalInfo?.user_order_return_request_count ?? "0" ) \("app_active_requests".localized)".toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansMedium, size: 11.0)!, range: nil)
        }
        else if orderStatus[indexPath.row] == .tajerCredit {
            cell.subTitleLbl.attributedText = "\(userInfoViewModel?.userInfoData.constantData?.currencySymbol ?? "")\(userInfoViewModel?.userInfoData.personalInfo?.user_ballance ?? "-")".toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansMedium, size: 11.0)!, range: nil)
        }
        else if orderStatus[indexPath.row] == .wishList {
            let wishListItemCount = userInfoViewModel?.userInfoData.personalInfo?.user_wishlist_count?.toInt ?? 0
            let savedItemText = (wishListItemCount == 0 || wishListItemCount == 1) ? "app_saved_item".localized : "app_saved_items".localized
            cell.subTitleLbl.attributedText = "\(wishListItemCount) \(savedItemText)".toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansMedium, size: 11.0)!, range: nil)
        }
        let image = orderStatus[indexPath.row].imageName
        cell.itemImage.image = UIImage(named: image)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.item == 0 {
            let storyboard = AppStoryboard.OrderDetails.instance
            let orderListVC = storyboard.instantiateViewController(withIdentifier: "OrderListVC") as!  OrderListVC
            orderListVC.hidesBottomBarWhenPushed = true
            Utils.topViewController()?.navigationController?.pushViewController(orderListVC, animated: true)
        }
        else if indexPath.item == 1 {
            let storyboard = AppStoryboard.OrderRequest.instance
            let cardListVC = storyboard.instantiateViewController(withIdentifier: "ReturnRequestVC") as! ReturnRequestVC
            cardListVC.hidesBottomBarWhenPushed = true
            //            cardListVC.isComingFromAccountPage = true
            Utils.topViewController()?.navigationController?.pushViewController(cardListVC, animated: true)

        }
        else if indexPath.item == 2 {
            let storyboard = AppStoryboard.UserWallet.instance
            let walletVC = storyboard.instantiateViewController(withIdentifier: "MainWalletTranstionVC") as!  MainWalletTranstionVC
            walletVC.hidesBottomBarWhenPushed = true
            if let splitPayment = userInfoViewModel?.userInfoData.constantData?.splitPaymentMethods , splitPayment.count != 0 {
                walletVC.isUsingSplitPaymentMethod = true
            }
            Utils.topViewController()?.navigationController?.pushViewController(walletVC, animated: true)
        }
        else {
            Utils.topViewController()?.tabBarController?.selectedIndex = 2
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.bounds.width/2 - 5, height: 80)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
}
