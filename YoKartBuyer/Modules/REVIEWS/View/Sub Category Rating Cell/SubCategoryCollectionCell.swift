
import UIKit

class RateSubCategoryVM {
    
    var title: String?
    var id: String?
    var isSelected:Bool?
    var subCategoryModel: [SubCategoryCellVM] = []
    
    init(model:RatingModel) {
        self.id = model.id
        self.title = model.title
        for i in 1...5 {
            subCategoryModel.append(SubCategoryCellVM(title: i.toString, isSelected: false))
        }
    }
}

class SubCategoryCellVM {
    var isSelected: Bool = false
    var title: String?
   
    init(title: String, isSelected:Bool) {
        self.title = title
        self.isSelected = isSelected
    }
}

class SubCategoryCollectionCell: UICollectionViewCell {

    @IBOutlet var btnReviewRating: UIButton?
    var isSelectedRow = false
    var subCategoryModel: SubCategoryCellVM? {
        didSet {
            guard let model = subCategoryModel else { return }
            btnReviewRating?.setAttributedTitle(model.title?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!), for: .normal)
            btnReviewRating?.backgroundColor = UIColor.black.withAlphaComponent(0.2)
            if isSelectedRow{
                btnReviewRating?.backgroundColor = model.isSelected ? UIColor.orangeRatingColor : UIColor.black.withAlphaComponent(0.2)
            }
            
        }
    }
    
    func setupSubCategoryView(cellVM: SubCategoryCellVM?) {
        btnReviewRating?.setAttributedTitle(cellVM?.title?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!), for: .normal)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        btnReviewRating?.setTitleColor(.white, for: .normal)
        btnReviewRating?.backgroundColor = UIColor.black.withAlphaComponent(0.2)
    }
       
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}
