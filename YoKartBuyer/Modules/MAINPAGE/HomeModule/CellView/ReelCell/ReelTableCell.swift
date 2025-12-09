//
//  ReelTableCell.swift
//  YoKartBuyer
//
//  Created by SUMIT on 30/08/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit
import AVFoundation


class ReelTableCell: UITableViewCell {

    @IBOutlet weak var collectionView: UICollectionView!
    
    var players: [AVPlayer] = []   // one player per URL
    var isMuted = false            // global mute state
    var productCollection: CollectionsCellViewModel?
    private var lastTimes: [Int: CMTime] = [:] // index -> time

    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    func setupCell(sectionVM: CollectionsCellViewModel) {
        self.productCollection = sectionVM

        collectionView.register(UINib(nibName: "VideoCell", bundle: nil), forCellWithReuseIdentifier: "VideoCell")
        collectionView.delegate = self
        collectionView.dataSource = self

        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 10
        layout.itemSize = CGSize(width: 120, height: 210)
        layout.sectionInset = .init(top: 0, left: 15, bottom: 0, right: 15)
        collectionView.collectionViewLayout = layout
        collectionView.showsHorizontalScrollIndicator = false

        // Build players ONCE (don’t blow away playback states on reload)
        if players.count != (sectionVM.products?.count ?? 0) {
            players = (sectionVM.products ?? []).compactMap { p in
                guard let url = p.productModel?.product_video_url else { return nil }
                let player = AVPlayer(url: url)
                NotificationCenter.default.addObserver(
                    forName: .AVPlayerItemDidPlayToEndTime,
                    object: player.currentItem,
                    queue: .main
                ) { _ in
                    player.seek(to: .zero)
                    player.play()
                }
                return player
            }
        }
    }
}

extension ReelTableCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        productCollection?.products?.count ?? 0
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "VideoCell", for: indexPath) as! VideoCell
        let product = productCollection?.products?[indexPath.row]
        cell.productNameLbl.attributedText = product?.productModel?.brand_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 13)!).addForgroundColor(.white)
        cell.configure(with: players[indexPath.row])   // attach existing player; do NOT replace item
        return cell
    }

    // ✅ Resume from last position (no reset)
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        let player = players[indexPath.row]
        if let t = lastTimes[indexPath.row] {
            player.seek(to: t, toleranceBefore: .zero, toleranceAfter: .zero)
        }
        player.isMuted = true
        player.play()
        
    }
    

    // ✅ Save time & pause when cell goes off-screen
    func collectionView(_ collectionView: UICollectionView, didEndDisplaying cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        guard indexPath.row < players.count else { return }
        let player = players[indexPath.row]
        lastTimes[indexPath.row] = player.currentTime()
        player.pause()
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let vc = storyboard.instantiateViewController(withIdentifier: "ReelViewcontroller") as? ReelViewcontroller {
            var videoURLs: [URL] = []
            (productCollection?.products ?? []).forEach { p in
                guard let url = p.productModel?.product_video_url else { return }
                videoURLs.append(url)
            }
            vc.headerName = productCollection?.collectionName ?? ""
            var productCellData = [ProductCellData]()
            var productIDs = [String]()
            productCollection?.products?.enumerated().forEach { (index,product) in
                if index == indexPath.item {
                    let productData = ProductCellData(productId: product.productModel?.selprod_id ?? "",productBrandName: product.productModel?.brand_name ?? "", productBrandId: product.productModel?.brand_id ?? "", productPrice: product.productModel?.selprod_price ?? "", productName: product.productModel?.product_name ?? "", productImageURL: product.productImage ?? "", shopId: product.productModel?.shop_id ?? "", shopName: product.productModel?.shop_name ?? "", shopImage: "", productVideoUrl: (product.productModel?.product_video_url!)!,shopLogoURL: product.productModel?.shop_logo_url,inStock: product.productModel?.in_stock ?? "0",selprod_id: product.productModel?.selprod_id ?? "0",selprod_min_order_qty: product.productModel?.selprod_min_order_qty ?? "0",selprod_user_id: product.productModel?.selprod_user_id ?? "0",product_seller_id: product.productModel?.product_seller_id ?? "0",productURL: product.productModel?.productUrl ?? "" )
                    productCellData.append(productData)
                }
//                else {
                    productIDs.append(product.productModel?.product_id ?? "")
//                }

            }
            let resultProductIds = productIDs.joined(separator: ",")
            vc.productIds = "[\(resultProductIds)]"
            vc.finalProducts = productCellData
            print(productIDs[indexPath.row])
            Utils.topViewController()?.navigationController?.pushViewController(vc, animated: true)
        }
    }
}
