import UIKit

protocol SubCategoriesRatingCellDelegate {
    func updateOtherRatings(id: String, Rating: Int,subCategoryModel: [SubCategoryCellVM]?)
}

class SubCategoriesRatingCell: UITableViewCell {

    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    var delegate: SubCategoriesRatingCellDelegate?
    
   
    var rateSubCategoryVM: RateSubCategoryVM? {
        didSet {
            guard let model = rateSubCategoryVM else { return }
            lblTitle.text = model.title
            self.collectionView.reloadData()
        }
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
        
    }

    private func setupUI() {
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(SubCategoryCollectionCell.nib, forCellWithReuseIdentifier: SubCategoryCollectionCell.identifier)
        rateSubCategoryVM?.subCategoryModel = []
        for i in 1...5 {
            rateSubCategoryVM?.subCategoryModel.append(SubCategoryCellVM(title: i.toString, isSelected: false))
        }
        
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    @objc func btnReviewSelected(_ sender: UIButton) {
        rateSubCategoryVM?.subCategoryModel.forEach({$0.isSelected = false})
      
        for i in 0...sender.tag {
            rateSubCategoryVM?.subCategoryModel[i].isSelected = true
        }
        UIView.performWithoutAnimation {
            self.collectionView.reloadData()
        }
        let productRating = sender.tag + 1
        self.delegate?.updateOtherRatings(id: rateSubCategoryVM?.id ?? "", Rating: productRating, subCategoryModel: rateSubCategoryVM?.subCategoryModel)
    }
}

extension SubCategoriesRatingCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 60, height: 50)
    }
}

//MARK:- Collection View DataSource Method
extension SubCategoriesRatingCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return rateSubCategoryVM?.subCategoryModel.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: SubCategoryCollectionCell.identifier, for: indexPath) as! SubCategoryCollectionCell
        cell.isSelectedRow = rateSubCategoryVM?.isSelected ?? false
        cell.subCategoryModel = rateSubCategoryVM?.subCategoryModel[indexPath.item]
        cell.btnReviewRating?.tag = indexPath.item
        cell.btnReviewRating?.addTarget(self,action:#selector(btnReviewSelected(_:)), for:.touchUpInside)
        return cell
    }
}

