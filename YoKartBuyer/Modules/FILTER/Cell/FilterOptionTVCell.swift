import UIKit

//MARK:- Protocol Delgate
protocol FilterOptionTVCellDelegate: AnyObject {
    func filterOption(_ cell: FilterOptionTVCell, didSelectOptionWithID optionID : Int)
}

protocol SeletedOptionTVCellDelegate: AnyObject {
    func seltedOption(_ cell: FilterOptionTVCell, seletdOption optionID : Int)
}

class FilterOptionTVCell: UITableViewCell {
    @IBOutlet weak var optionTypeCollectionView: UICollectionView!
    
    //MARK:- Variables
    var optionValue : OptionRows?
    var selectedIDs: [Int] = []
    var isComingFromProductDetails  = false
    weak var delegate : FilterOptionTVCellDelegate?
    weak var seletedOptionDelegate : SeletedOptionTVCellDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        optionTypeCollectionView.dataSource = self
        optionTypeCollectionView.delegate = self
    }

    func setupOptionUIview(optionsvalue : OptionRows?, selectedOtherFilterIDs selectedIDs: [Int],isComingFromProductDetailsPage : Bool) {
        optionValue = optionsvalue
        self.selectedIDs = selectedIDs
        isComingFromProductDetails = isComingFromProductDetailsPage
        optionTypeCollectionView.reloadData()
    }
}

//MARK:- Collection View Methods
extension FilterOptionTVCell : UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return optionValue?.values?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if isComingFromProductDetails == true {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ColorcollectionCell", for: indexPath) as! ColorcollectionCell
            let item = optionValue?.values?[indexPath.item]
            cell.mainView.layer.borderWidth = 0.6
            cell.mainView.layer.cornerRadius = 6
            cell.mainView.layer.masksToBounds = true
            cell.optionTxt.text = item?.optionvalue_name
            
            let isAvailable = item?.isAvailable == "1"
            let isSelected = item?.isSelected == "1"
            cell.isUserInteractionEnabled = isAvailable
            cell.mainView.layer.borderColor = isSelected ? UIColor.appThemeNavigationColor.cgColor : UIColor.lightGray.cgColor
            cell.mainView.backgroundColor = isAvailable ? .white : .lightGray
            cell.mainView.alpha = isAvailable ? 1 : 0.4
            
            return cell
        
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! colorCell
            let item = optionValue?.values?[indexPath.item]
            cell.mainView.layer.borderColor = UIColor.lightGray.cgColor
            cell.optionTxt.text = item?.optionvalue_name
            if let id = item?.optionvalue_id?.toInt, self.selectedIDs.contains(id)   {
                cell.checkboxImage.image = UIImage(named: "checkbox")
                cell.checkboxImage.tintColor = UIColor.greemTranstationColor
            } else {
                cell.checkboxImage.image = UIImage(named: "uncheck_box")
                cell.checkboxImage.tintColor = UIColor.lightGray
            }
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
         if isComingFromProductDetails == true {
            let size: CGSize = (optionValue?.values?[indexPath.row].optionvalue_name?.size(withAttributes: [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14.0)]))!
            return CGSize(width: size.width + 30, height: 40)
        } else {
            let size: CGSize = (optionValue?.values?[indexPath.row].optionvalue_name?.size(withAttributes: [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14.0)]))!
            return CGSize(width: size.width + 55, height: 35)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let item = optionValue?.values?[indexPath.item]
        if isComingFromProductDetails == true {
            if item?.isAvailable == "1", let itemID = optionValue?.values?[indexPath.item].optionUrlValue?.toInt {
                seletedOptionDelegate?.seltedOption(self, seletdOption: itemID)
            }
         } else {
            guard let itemID = item?.optionvalue_id?.toInt else { return }
            if let index = selectedIDs.firstIndex(of: itemID) {
                selectedIDs.remove(at: index)
            } else {
                selectedIDs.append(itemID)
            }
            delegate?.filterOption(self, didSelectOptionWithID: itemID)
            optionTypeCollectionView.reloadItems(at: [indexPath])
        }
     }
}
