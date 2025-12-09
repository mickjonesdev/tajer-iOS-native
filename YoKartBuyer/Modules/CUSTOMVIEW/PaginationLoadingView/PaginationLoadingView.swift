import Foundation
import UIKit

class PaginationLoadingView: UIView {
    
    let XIB_NAME = "PaginationLoadingView"
    
    @IBOutlet var contentView: UIView!
    @IBOutlet weak var activityindicator: UIActivityIndicatorView?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }
    
    func commonInit() {
        Bundle.main.loadNibNamed(XIB_NAME, owner: self, options: nil)
        contentView.fixInView(self)
        self.setupView()
    }
    
    func setupView() {
        activityindicator?.color = .appThemeNavigationColor
        contentView.backgroundColor = .clear //#EBF2F5
    }
    
}
