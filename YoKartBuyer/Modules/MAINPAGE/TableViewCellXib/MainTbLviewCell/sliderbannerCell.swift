import UIKit

//MARK:- Protocol Delgate
protocol sliderBannerDelegate: AnyObject {
    func seletedsliderBannerData(_ cell: sliderbannerCell, didUpdateOptionRow urlString : String,slides : SliderModel?)
}

class sliderbannerCell: UITableViewCell {
   
    //MARK:- IBOUTLETS
    @IBOutlet weak var sliderCollectionView: UICollectionView!
    @IBOutlet weak var pageController: UIPageControl!
   
    
    //MARK:- VARIABLES
    weak var timer : Timer?
    var delegate : sliderBannerDelegate?
    var slidesItemsList : [SliderModel] = []
    lazy private var viewModel = { return UserVM() }()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        sliderCollectionView.delegate = self
        sliderCollectionView.dataSource = self
        startTimer()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    //MARK:- Scroll Timer
   
    func startTimer() {
        timer = Timer.scheduledTimer(timeInterval: 5.0, target: self, selector: #selector(scrollToNextCell), userInfo: nil, repeats: true)
    }
    
    //MARK:- Automatically Scrolling
    
    @objc func scrollToNextCell(){
        let width = sliderCollectionView.frame.size.width
        let cellSize = CGSize(width: width, height: 230)
        
        //get current content Offset of the Collection view
        let contentOffset = sliderCollectionView.contentOffset
        
        if sliderCollectionView.contentSize.width <= sliderCollectionView.contentOffset.x + cellSize.width
        {
            let r = CGRect(x: 0, y: contentOffset.y, width: cellSize.width, height: cellSize.height)
            sliderCollectionView.scrollRectToVisible(r, animated: true)
        } else {
            let r = CGRect(x: contentOffset.x + cellSize.width, y: contentOffset.y, width: cellSize.width, height: cellSize.height)
            sliderCollectionView.scrollRectToVisible(r, animated: true)
        }
    }
    
    func setupbannerView(slideList : [SliderModel]){
        slidesItemsList = slideList
        sliderCollectionView.reloadData()
        pageController.numberOfPages = slidesItemsList.count
        pageController.hidesForSinglePage = true
        pageController.currentPageIndicatorTintColor = .appThemeNavigationColor
    }
    
}

//MARK:- CollectionView Method

extension sliderbannerCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return slidesItemsList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        collectionView.register(UINib.init(nibName: "bannerViewXib", bundle: nil), forCellWithReuseIdentifier: "slidebanner")
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "slidebanner", for: indexPath) as! bannerViewXib
        if let url = URL(string: slidesItemsList[indexPath.row].slide_image_url ?? "") {
            cell.bannerImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width, height: frame.size.height)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.seletedsliderBannerData(self, didUpdateOptionRow: slidesItemsList[indexPath.row].slide_url ?? "", slides: slidesItemsList[indexPath.row])
    }
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
         pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
    }
    
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
         pageController?.currentPage = Int(scrollView.contentOffset.x) / Int(scrollView.frame.width)
    }

       
    
    
}


