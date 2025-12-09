import UIKit

protocol AddImageCollectionCellDelegate {
    func addProductImages()
    func removeProductImages(index:Int)
}

class AddImagesCollectionCell: UICollectionViewCell {
    
    //MARK:- IBOutlet's
    @IBOutlet weak var productImage: UIImageView! {
        didSet {
            guard let imgView = productImage else { return }
            imgView.layer.cornerRadius = 10.0
            imgView.clipsToBounds = true
        }
    }
    
    @IBOutlet weak var btnCross: UIButton!
    @IBOutlet weak var cardView: MSBView!
    
    //MARK:- Variable's
    var delegate : AddImageCollectionCellDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}
