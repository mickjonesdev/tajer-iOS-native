import UIKit

class MapProductsList: UIView {
    @IBOutlet weak var lblProductCat: UILabel!
    
    @IBOutlet weak var vwContent: UIView!
    @IBOutlet weak var cardView: MSBView!
    @IBOutlet weak var productImgView: UIImageView!
    @IBOutlet weak var lblProductName: UILabel!
    @IBOutlet weak var lblCombinePrice: UILabel!
    @IBOutlet weak var btnFavourite: UIButton!
    internal var mapCellVM: MapProductsVM!
    var addRemoveItemTOFavourite: ((MapProductsVM) -> ())?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.commonInit()
    }
    
    func commonInit() {
        _setup()
        self.setupView()
    }
    
    private func _setup() {
        vwContent = _loadViewFromNib()
        vwContent.frame = bounds
        vwContent.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        self.addSubview(vwContent);
        vwContent.fixInView(self)
    }
    
    private func _loadViewFromNib() -> UIView {
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: String(describing: type(of: self)), bundle: bundle)
        let nibView = nib.instantiate(withOwner: self, options: nil).first as! UIView
        return nibView
    }
    
    func setupView() {
        self.vwContent.backgroundColor = .clear
        productImgView.layer.masksToBounds = true
        productImgView.clipsToBounds = true
        productImgView.layer.cornerRadius = 6
        let image = UIImage(named: "add_fav")?.withRenderingMode(.alwaysTemplate)
        btnFavourite.setImage(image, for: .normal)
        btnFavourite.tintColor = .gray
    }
    
    @IBAction func btnFavouriteAction(_ sender: UIButton) {
        if UserDeafultData.loginToken == nil {
            currentViewController?.showToast(withMessage: "app_please_login_to_add_items_in_wishlist".localized)
            return
        }
        
        if let callback = self.addRemoveItemTOFavourite {
            callback(mapCellVM)
        }
    }
}
