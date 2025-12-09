import Foundation
import UIKit

class ApplyResetButtonView: UIView {
    
    let XIB_NAME = "ApplyResetButtonView"
    
    @IBOutlet var contentView: UIView!
    @IBOutlet var btnReset: MSBButton!
    @IBOutlet var btnApply: MSBButton!
    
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
        btnApply.setTitleColor(UIColor.buttonTextColor, for: .normal)
        btnApply.setTitle("app_apply".localized, for: .normal)
        btnApply.backgroundColor = UIColor.buttonbagroundColor
        btnApply.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        
        btnReset.setTitleColor(UIColor.buttonbagroundColor, for: .normal)
        btnReset.setTitle("app_reset".localized, for: .normal)
        btnReset.borderColor = .buttonbagroundColor
        btnReset.backgroundColor = UIColor.clear
        btnReset.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
                
        contentView.backgroundColor = .clear //#EBF2F5
    }
}
