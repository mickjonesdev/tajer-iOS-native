//
//  ReelViewcontroller.swift
//  ReelDemo
//
//  Created by SUMIT on 23/08/25.
//

import UIKit
import AVFoundation

struct ProductCellData {
    var productId: String
    var productBrandName: String
    var productBrandId: String
    var productPrice: String
    var productName: String
    var productImageURL: String
    var shopId: String
    var shopName: String
    var shopImage: String
    var productVideoUrl: URL
    var shopLogoURL: URL?
    var inStock: String
    var selprod_id: String
    var selprod_min_order_qty: String
    var selprod_user_id: String
    var product_seller_id: String
    var productURL: String
}

class ReelViewcontroller: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var headerLbl: UILabel!
    
    var finalProducts: [ProductCellData] = []
    var headerName = ""
    var apiInProgress: Bool = false
    var isMuted = false
    private var assetCache: [URL: AVURLAsset] = [:]  // cache assets
    private var playerCache: [URL: AVPlayer] = [:]
    private weak var currentPlayingCell: ReelCell?
    var productIds = ""
    var brandId: String = ""
    var brandName: String = ""
    var currentIndex = 0
    
    var products: [WishListProductsModel] = []
    var productListingBaseModel: WishListModel?
    lazy var productFilter: ProductListingFilterModel = { [unowned self] in
        let filterModel = ProductListingFilterModel()
        return filterModel
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        collectionView.delegate = self
        collectionView.dataSource = self
        
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [.mixWithOthers])
            try AVAudioSession.sharedInstance().setActive(true)
        }
        catch { print("Error setting audio session: \(error)") }

        let layout = PagingFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 0
        layout.itemSize = collectionView.bounds.size
        collectionView.collectionViewLayout = layout
        collectionView.isPagingEnabled = true
        collectionView.showsVerticalScrollIndicator = false
        collectionView.contentInsetAdjustmentBehavior = .never
        let longPress = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress(_:)))
        longPress.minimumPressDuration = 0.2 // small delay for quick response
        collectionView.addGestureRecognizer(longPress)

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        collectionView.addGestureRecognizer(tapGesture)
        

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appWillEnterForeground),
            name: UIApplication.willEnterForegroundNotification,
            object: nil
        )

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appDidEnterBackground),
            name: UIApplication.didEnterBackgroundNotification,
            object: nil
        )
        fetchProductListing()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.itemSize = collectionView.bounds.size
            layout.invalidateLayout()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        for cell in collectionView.visibleCells {
            if let reelCell = cell as? ReelCell {
                reelCell.player?.pause()
            }
        }
    }
    
    @objc private func appDidEnterBackground() {
        guard let visibleCells = collectionView.visibleCells as? [ReelCell] else { return }
        guard Utils.topViewController()!.isKind(of: ReelViewcontroller.self) else { return }
        for cell in visibleCells {
            cell.pause()
        }
    }
    
    @objc private func appWillEnterForeground() {
        guard let visibleCells = collectionView.visibleCells as? [ReelCell] else { return }
        guard Utils.topViewController()!.isKind(of: ReelViewcontroller.self) else { return }

        for cell in visibleCells {
            cell.play()
        }
    }
    
    @objc func handleLongPress(_ gesture: UILongPressGestureRecognizer) {
        let location = gesture.location(in: collectionView)
        
        if let indexPath = collectionView.indexPathForItem(at: location),
           let cell = collectionView.cellForItem(at: indexPath) as? ReelCell {
            
            switch gesture.state {
            case .began:
                cell.pause()
            case .ended, .cancelled, .failed:
                cell.play()
            default:
                break
            }
        }
    }
    
    @objc func handleTap(_ gesture: UITapGestureRecognizer) {
        isMuted.toggle()
        let location = gesture.location(in: collectionView)
        if let indexPath = collectionView.indexPathForItem(at: location),
           let cell = collectionView.cellForItem(at: indexPath) as? ReelCell {
            cell.setMute(isMuted)
            cell.showMuteIcon(isMuted: isMuted)
        }
    }
    
    // MARK: - Prefetch Strategy like Instagram
    private func preloadAssets(around index: Int) {
        let start = index + 1
        guard start < finalProducts.count else { return }

        let end = min(index + 3, finalProducts.count - 1)
        let prefetchRange = start...end

        for i in prefetchRange {
            let url = finalProducts[i].productVideoUrl
            if assetCache[url] != nil { continue }

            let asset = AVURLAsset(url: url)
            assetCache[url] = asset

            asset.loadValuesAsynchronously(forKeys: ["playable", "duration"]) {
                print("✅ Prefetched video at index \(i)")
            }
        }

        // Evict old assets (keep only nearby)
        let keepRange = max(0, index-2)...min(finalProducts.count-1, index+3)
        for (url, _) in assetCache {
            if let idx = finalProducts.firstIndex(where: { $0.productVideoUrl == url }), !keepRange.contains(idx) {
                assetCache.removeValue(forKey: url)
            }
        }
    }

    // MARK: - CollectionView
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return finalProducts.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ReelCell", for: indexPath) as? ReelCell else {
            return UICollectionViewCell()
        }
        let product = finalProducts[indexPath.item]
        cell.priceLbl.attributedText = product.productPrice.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14)!)
        cell.brandNameLbl.attributedText = product.productBrandName.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 13)!)
        cell.productNameLbl.attributedText = product.productName.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14)!)
        cell.shopNameLbl.attributedText = product.shopName.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15)!)
        cell.addBtn.tag = indexPath.item
        cell.shareBtn.tag = indexPath.item
        cell.addBtn.addTarget(self, action: #selector(addToCartBtnAct), for: .touchUpInside)
        cell.shareBtn.addTarget(self, action: #selector(shareBtnAct), for: .touchUpInside)
        if let productImageURL = URL(string: product.productImageURL) {
            cell.productImage.sd_setImage(with: productImageURL, placeholderImage: UIImage(named: "imagePlaceHolder"))
        }
        if let shopImageURL = product.shopLogoURL {
            cell.shopImage.sd_setImage(with: shopImageURL, placeholderImage: UIImage(named: "imagePlaceHolder"))
        }
        let url = product.productVideoUrl

        // Reuse player if already cached
        let player: AVPlayer
        if let cachedPlayer = playerCache[url] {
            player = cachedPlayer
        } else {
            let asset = AVURLAsset(url: url)
            assetCache[url] = asset
            let item = AVPlayerItem(asset: asset)
            item.preferredForwardBufferDuration = 1
            item.preferredPeakBitRate = 500_000
            player = AVPlayer(playerItem: item)
            playerCache[url] = player
        }

        cell.configure(productCellData: product, with: player, isMuted: isMuted)

        // Preload ahead
        preloadAssets(around: indexPath.item)

        return cell
    }
    
    @objc func addToCartBtnAct(sender: UIButton) {
        
    }
    
    @objc func shareBtnAct(sender: UIButton) {
        
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        playDominantVisibleCell()
    }
    
    private func playDominantVisibleCell() {
        var maxVisibleHeight: CGFloat = 0
        var dominantCell: ReelCell?

        for cell in collectionView.visibleCells {
            guard let reelCell = cell as? ReelCell else { continue }
            let cellFrameInSuperview = collectionView.convert(reelCell.frame, to: view)
            let intersection = view.bounds.intersection(cellFrameInSuperview)
            let visibleHeight = intersection.height

            if visibleHeight > maxVisibleHeight {
                maxVisibleHeight = visibleHeight
                dominantCell = reelCell
            }
        }

        // If dominant cell changed → switch playback
        if let cellToPlay = dominantCell, cellToPlay != currentPlayingCell {
            // pause old
            currentPlayingCell?.pause()

            // play new
            cellToPlay.play()
            currentPlayingCell = cellToPlay
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if let reelCell = cell as? ReelCell {
            reelCell.seekToBeginning()
            reelCell.setMute(self.isMuted)
            reelCell.play()
//            preloadAssets(around: indexPath.item) // 👈 keep fetching ahead
        }
        print("remainder:- \(indexPath.item % 5)")
        if (indexPath.item + 1) % 5 == 0 && indexPath.item == finalProducts.count - 1 {
            fetchProductListing()
        }
        self.headerLbl.attributedText = finalProducts[indexPath.row].productBrandName.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 20)!).addForgroundColor(.white)
        self.currentIndex = indexPath.item
    }
    
    func collectionView(_ collectionView: UICollectionView, didEndDisplaying cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        (cell as? ReelCell)?.pause()
    }
            
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        playCurrentlyVisibleCell()
    }

    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        playCurrentlyVisibleCell()
    }

    private func playCurrentlyVisibleCell() {
        let visibleCenter = view.convert(view.center, to: collectionView)
        if let indexPath = collectionView.indexPathForItem(at: visibleCenter),
           let cell = collectionView.cellForItem(at: indexPath) as? ReelCell {
            for c in collectionView.visibleCells { (c as? ReelCell)?.pause() }
            cell.play()
        }
    }
    
    @IBAction func headerBtnAct(_ sender: UIButton) {
        self.openAllProductListPage(type: .brandList, id: finalProducts[currentIndex].productBrandId, title: finalProducts[currentIndex].productBrandName)
    }
    
    
    @IBAction func backBtnAct(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
}

class ReelCell : UICollectionViewCell {
    @IBOutlet weak var videoView: UIView!
    @IBOutlet weak var muteIconContainer: UIView!
    @IBOutlet weak var muteIcon: UIImageView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var productNameLbl: UILabel!
    @IBOutlet weak var brandNameLbl: UILabel!
    @IBOutlet weak var priceLbl: UILabel!
    @IBOutlet weak var productImage: UIImageView!
    @IBOutlet weak var addBtn: UIButton!
    @IBOutlet weak var shareBtn: UIButton!
    @IBOutlet weak var shopImage: UIImageView!
    @IBOutlet weak var shopNameLbl: UILabel!
    
    var player: AVPlayer?
    var playerLayer: AVPlayerLayer?
    private var timeObserver: NSKeyValueObservation?
    var cartItemCount = "0"

    private lazy var viewModel : PostVM = {
        return PostVM()
    }()
    var productCellData: ProductCellData?
    
    func configure(productCellData: ProductCellData?,with player: AVPlayer, isMuted: Bool) {
        self.productCellData = productCellData
        self.player?.pause()
        self.playerLayer?.removeFromSuperlayer()

        self.player = player
        player.seek(to: .zero) // resume from start if reused
        setMute(isMuted)

        playerLayer = AVPlayerLayer(player: player)
        playerLayer?.frame = videoView.bounds
        playerLayer?.videoGravity = .resizeAspectFill
        if let pl = playerLayer { videoView.layer.addSublayer(pl) }

//        activityIndicator.startAnimating()
//        activityIndicator.isHidden = false
        activityIndicator.isHidden = true

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(onFirstFrameRendered),
            name: .AVPlayerItemNewAccessLogEntry,
            object: player.currentItem
        )

        NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: player.currentItem,
            queue: .main
        ) { [weak self] _ in
            self?.player?.seek(to: .zero)
            self?.player?.play()
        }
        print(productCellData?.productBrandName ?? "")
    }
    
    @objc private func onFirstFrameRendered() {
        DispatchQueue.main.async {
//            self.activityIndicator.stopAnimating()
//            self.activityIndicator.isHidden = true
        }
    }


    func seekToBeginning() {
        player?.seek(to: .zero)
    }
    
    func play() { player?.play() }
    func pause() { player?.pause() }
    
    func setMute(_ mute: Bool) {
        player?.isMuted = mute
    }
    
    func showMuteIcon(isMuted: Bool) {
        muteIcon.image = UIImage(named: isMuted ? "mute" : "unmute")
        muteIconContainer.alpha = 0.5
        UIView.animate(withDuration: 0.5, delay: 0.8, options: []) {
            self.muteIconContainer.alpha = 0
        }
        contentView.bringSubviewToFront(muteIconContainer)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        player?.pause()
        playerLayer?.removeFromSuperlayer()
        player = nil
        playerLayer = nil
        NotificationCenter.default.removeObserver(self)
//        activityIndicator.stopAnimating()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        playerLayer?.frame = UIScreen.main.bounds
    }
    
    @IBAction func addToCartBtnAction(_ sender: UIButton) {
        if self.productCellData?.inStock == "0" {
//            handleTopItemNotifyBtn()
        }
        else {
            guard let productId = self.productCellData?.selprod_id else { return }
            guard let buyMinQuanity = self.productCellData?.selprod_min_order_qty.toInt else { return }
            addCartApi(type: "0",productId: productId,minQuantity: buyMinQuanity, cartSellerId: (productCellData?.product_seller_id) ?? "0", selprod_user_id: (self.productCellData?.selprod_user_id) ?? "0")
        }
    }
    @IBAction func shareBtnAct(_ sender: UIButton) {
        guard let productUrl = productCellData?.productURL else { return }
        if productUrl == "" {
            Utils.topViewController()?.showToast(withMessage: "Product not Avliable for Sharing")
            return
        }
//        Utils.showLoading(forTargetVC: Utils.topViewController())
        let url = URL(string: productUrl)!
        ImageLoader.image(for: url) { image in
//            Utils.hideLoading(forTargetVC: Utils.topViewController())
            let appLink = self.productCellData?.productURL
            let activityViewController = UIActivityViewController(activityItems: [image as Any,appLink as Any] , applicationActivities: nil)
            activityViewController.popoverPresentationController?.sourceView = self.shareBtn.imageView
            Utils.topViewController()?.present(activityViewController, animated: true, completion: nil)
        }
    }
    
    @IBAction func shopBtnAct(_ sender: UIButton) {
        Utils.topViewController()?.handleShopDetailsPage(shopId: productCellData?.shopId ?? "", shopName: productCellData?.shopName ?? "")
    }
    
    @IBAction func productBtnAct(_ sender: UIButton) {
        Utils.topViewController()?.openProductDetailPage(productId: productCellData?.productId ?? "0", productName: productCellData?.productName ?? "",delegate: nil,homeProductModel: nil)
    }
}


class PagingFlowLayout: UICollectionViewFlowLayout {
    override func targetContentOffset(forProposedContentOffset proposedContentOffset: CGPoint,
                                      withScrollingVelocity velocity: CGPoint) -> CGPoint {
        guard let collectionView = collectionView else { return proposedContentOffset }
        
        let pageHeight = itemSize.height
        let approximatePage = collectionView.contentOffset.y / pageHeight
        let currentPage = velocity.y == 0
            ? round(approximatePage)
            : (velocity.y > 0 ? floor(approximatePage) + 1 : ceil(approximatePage) - 1)
        
        let clampedPage = max(0, min(currentPage, CGFloat(collectionView.numberOfItems(inSection: 0) - 1)))
        let newOffsetY = clampedPage * pageHeight
        
        return CGPoint(x: proposedContentOffset.x, y: newOffsetY)
    }
}



extension ReelViewcontroller {
    func fetchProductListing() {
        guard !apiInProgress else { return }
        apiInProgress = true
        productFilter.productVideoAvailable = 1
        if productFilter.page == 1 {
            productFilter.productIds = productIds
        }
        else {
            self.productFilter.productIds = ""
        }

        APIHelper.makeAPIRequest(forAPI: .getFilterProducts(withFilter: productFilter), responseType: WishListModel.self) { [weak self] (result) in
            guard let `self` = self else { return }
            self.apiInProgress = false
            switch result {
                
            case .error(let error):
//                self.delegate?.productListing(_manager: self, didGetError: error)
                print(error)
            case .success(let responseData, _):
                if let productsModel = responseData {
                    self.productListingBaseModel = productsModel
                    if let products = productsModel.products {
                        let startIndex = self.finalProducts.count
                        products.forEach { product in
                            if let videoURL = product.product_video_url, let shopLogoURL = product.shop_logo_url {
                                let productCellData = ProductCellData(productId: product.selprod_id, productBrandName: product.brand_name ?? "",productBrandId: product.brand_id ?? "", productPrice: product.selprod_price ?? "", productName: product.product_name ?? "", productImageURL: product.product_image_url ?? "", shopId: product.shop_id ?? "", shopName: product.shop_name ?? "", shopImage: "", productVideoUrl: videoURL,shopLogoURL: shopLogoURL,inStock: product.in_stock ?? "0",selprod_id: product.selprod_id,selprod_min_order_qty: product.selprod_min_order_qty ?? "0",selprod_user_id: product.selprod_user_id ?? "0",product_seller_id: product.product_seller_id ?? "0", productURL: product.newProductUrl ?? "")
                                self.finalProducts.append(productCellData)
                            }
                        }
                        let endIndex = self.finalProducts.count - 1
                        var indexPaths : [IndexPath] = []
                        if endIndex >= startIndex { // ✅ Only valid if new products added
                             indexPaths = (startIndex...endIndex).map { IndexPath(item: $0, section: 0) }
                        }
                        if self.productFilter.page == 1 {
                            if !finalProducts.isEmpty {
                                let firstId = finalProducts[0].productId
                                finalProducts = finalProducts.enumerated().filter { index, product in
                                    return index == 0 || product.productId != firstId
                                }.map { $0.element }
                            }
                            self.collectionView.reloadData()
                        }
                        else {
                            self.collectionView.insertItems(at: indexPaths)
                        }
                        if products.count > 0 {
                            self.productFilter.page += 1
                        }
                        return
                    }
                }
            }
        }
    }
}

//MARK: Add to cart api
extension ReelCell {
    //ADD to CART API
    func addCartApi(type : String,productId: String, minQuantity: Int,cartSellerId:String,selprod_user_id: String){
        if let isSingleCart = UserDefaults.isSingleVender{
            if !isSingleCart {
                self.addToCart(type: type,productId: productId,minQuantity: minQuantity)
                return
            }
        }
        if cartSellerId == "0" || cartSellerId == selprod_user_id || (cartItemCount.toInt ?? 0) == 0 {
            self.addToCart(type: type,productId: productId,minQuantity: minQuantity)
        }else{
            BaseVC().showAlertWithOkCancelCompliton(message: "app_cart_existing".localized) {
                self.addToCart(type: type,productId: productId,minQuantity: minQuantity)
            }
        }
    }
    
    func addToCart(type : String,productId: String, minQuantity: Int){
        let addonsStr = [:].prettyPrintedJSON ?? ""
//        Utils.showLoading(forTargetVC: Utils.topViewController())
        viewModel.addtoCart(selprod_id: productId.toInt ?? 0, quantity: minQuantity,addons: addonsStr){ (success, message, error) in
            Utils.hideLoading(forTargetVC: Utils.topViewController())
            if error == nil{
                if success {
                    if type == "0"{
                        currentViewController?.showToast(withMessage: message ?? "")
                    } else {
                        let storyboard = AppStoryboard.Main.instance
                                let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
                                mainCategoryVC.hidesBottomBarWhenPushed = true
                        Utils.topViewController()?.navigationController?.pushViewController(mainCategoryVC, animated: true)
                    }
                } else {
                    BaseVC().showAlert(message: message)
                }
            } else {
                if error?.code == -1009 {
                }
            }
        }
    }
}

