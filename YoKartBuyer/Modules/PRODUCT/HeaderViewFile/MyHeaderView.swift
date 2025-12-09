//
//  MyHeaderView.swift


import UIKit


//MARK:- Protocol Delgate
protocol seeProductImagesdelegate: AnyObject {
    func seeProductImages(_ productImage: MyHeaderView, didUpdateOptionRow images : [ProductImagesArr])
}
class MyHeaderView: UIView {
    
    @IBOutlet weak var headerImage: UIImageView?
    @IBOutlet weak var imagesCollectionview: UICollectionView?
    @IBOutlet weak var pageController: UIPageControl!
    
    var timer : Timer?
    var photoCount = 0
    var seeImageDelegate : seeProductImagesdelegate?
   
    
    var productImgArr = [ProductImagesArr]()
    var headerImageArray : [String] = []
    var youTubevideoLink : String?
    
    private var view: UIView!
    
    // MARK: - Intializers.
    
    required init(products: [ProductImagesArr],videothumbPath : String?,videoLink : String?) {
        super.init(frame: .zero)
        self.productImgArr = products
        self.youTubevideoLink = videoLink
        products.forEach { (productImage) in
            let image = productImage.product_image_url
            headerImageArray.append(image ?? "")
        }
        if videothumbPath != "" {
            headerImageArray.append(videothumbPath ?? "")
        }
        _setup()
        imagesCollectionview?.register(UINib(nibName: "bannerViewXib", bundle: nil), forCellWithReuseIdentifier: "bannerViewXib")
        imagesCollectionview?.dataSource = self
        imagesCollectionview?.delegate = self
        pageController.numberOfPages = self.headerImageArray.count
        pageController.hidesForSinglePage = true
        pageController.currentPageIndicatorTintColor = UIColor.appThemeNavigationColor
        reloadView()
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        _setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        _setup()
    }
    
    // MARK: - Private methods
    
    private func _setup() {
        view = _loadViewFromNib()
        view.frame = bounds
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.translatesAutoresizingMaskIntoConstraints = true
        addSubview(view)
    }
    
    private func _loadViewFromNib() -> UIView {
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: String(describing: type(of: self)), bundle: bundle)
        let nibView = nib.instantiate(withOwner: self, options: nil).first as! UIView
        return nibView
    }
    
    func reloadView(){
        imagesCollectionview?.reloadData()
    }

}


extension MyHeaderView : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return headerImageArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "bannerViewXib", for: indexPath) as! bannerViewXib
        cell.bannerImg.contentMode = .scaleAspectFit
        if let url = URL(string: headerImageArray[indexPath.row]) {
            cell.bannerImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        if youTubevideoLink != "" {
            if indexPath.row == headerImageArray.count - 1 {
                cell.youTubeImage.isHidden = false
            } else {
                cell.youTubeImage.isHidden = true
            }
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: 350)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.row == headerImageArray.count - 1 {
            if youTubevideoLink != "" {
                UIApplication.shared.open(URL(string: youTubevideoLink ?? "")!, options: [:])
            } else {
               seeImageDelegate?.seeProductImages(self, didUpdateOptionRow: productImgArr)
            }
        } else {
           seeImageDelegate?.seeProductImages(self, didUpdateOptionRow: productImgArr)
        }
       
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {

        pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
    }

    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {

        pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
    }
    
    
}
