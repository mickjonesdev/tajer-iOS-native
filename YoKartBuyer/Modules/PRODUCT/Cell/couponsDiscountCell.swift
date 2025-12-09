import UIKit

class couponsDiscountCell: UITableViewCell {
    
    @IBOutlet weak var couponsCollectionView: UICollectionView!
    var couponsArr = [VolumeDiscountRows]()
   
    override func awakeFromNib() {
        super.awakeFromNib()
        couponsCollectionView.delegate = self
        couponsCollectionView.dataSource = self
    }
    
    func setCouponsData(couponsData : [VolumeDiscountRows]?){
        couponsArr = couponsData ?? []
        couponsCollectionView.reloadData()
    }

}

//MARK:- Collection View Methods

extension couponsDiscountCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return couponsArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "couponsCollectionviewCell", for: indexPath) as! couponsCollectionviewCell
        cell.headerTxt.text = "app_volume_discount".localized
        cell.titleTxtQuantity.text = "\("app_buy".localized) \(couponsArr[indexPath.row].voldiscount_min_qty ?? "") \("app_or_more".localized) \("app_get".localized) \(couponsArr[indexPath.row].voldiscount_percentage ?? "")% \("app_discount".localized)"
        cell.baggroundView.backgroundColor = UIColor.appThemeNavigationColor
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.size.width
        return CGSize(width: width - 30, height: 65)
    }
    
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
       
    }
}
