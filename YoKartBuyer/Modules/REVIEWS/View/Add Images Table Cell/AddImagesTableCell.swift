import UIKit

protocol AddImagesTableCellDelegate {
    func addProductImages()
    func removeImages(index:Int)
}

class AddImagesTableCell: UITableViewCell {

    // Mark:- IBOutlet's
    @IBOutlet weak var btnAddImage: MSBButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var collectionViewHeightAnchor: NSLayoutConstraint!
    
    var delegate: AddImagesTableCellDelegate?
    var imagesModel : [UIImage] = [] {
        didSet {
            if imagesModel.count > 0 {
                self.collectionViewHeightAnchor.constant = 120.0
            } else  {
                self.collectionViewHeightAnchor.constant = 0
            }
            self.collectionView.reloadData()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }
    
    private func setupUI() {
        lblTitle.attributedText = "app_add_your_product_photos".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
      //  lblDescription.attributedText = "app_stand_a_chance_to_get_featured".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textBlackColor)
        lblDescription.text = "Stand a chance to get featured with the product and become an inspiration for millions of customers."
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(AddImagesCollectionCell.nib, forCellWithReuseIdentifier: AddImagesCollectionCell.identifier)
        btnAddImage.setImage(UIImage(named: "icon_add_images"), for: .normal)
        collectionViewHeightAnchor.constant = 0
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    @IBAction func btnAddImages(_ sender: UIButton) {
        delegate?.addProductImages()
    }
    
    @objc func btnCrossClicked(_ sender: UIButton) {
        self.imagesModel.remove(at: sender.tag)
        self.delegate?.removeImages(index: sender.tag)
        self.collectionView.reloadData()
    }
}

extension AddImagesTableCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 105.0, height: collectionView.frame.size.height)
    }
}

//MARK:- Collection View DataSource Method
extension AddImagesTableCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imagesModel.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: AddImagesCollectionCell.identifier, for: indexPath) as! AddImagesCollectionCell
        cell.productImage.image = imagesModel[indexPath.item]
        cell.btnCross.tag = indexPath.item
        cell.btnCross.addTarget(self,action:#selector(btnCrossClicked(_:)), for:.touchUpInside)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print("")
    }
}
