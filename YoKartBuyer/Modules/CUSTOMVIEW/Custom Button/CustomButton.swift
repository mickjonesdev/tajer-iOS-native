
import Foundation
import UIKit

class CustomButton: UIView {
    
    let XIB_NAME = "CustomButton"
    
    @IBOutlet var contentView: UIView!
    @IBOutlet var btnPayAmount: UIButton!
    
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
        btnPayAmount.backgroundColor = .buttonbagroundColor
        btnPayAmount.setTitleColor(.buttonTextColor, for: .normal)
        btnPayAmount.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        contentView.backgroundColor = .clear //#EBF2F5
    }
}
