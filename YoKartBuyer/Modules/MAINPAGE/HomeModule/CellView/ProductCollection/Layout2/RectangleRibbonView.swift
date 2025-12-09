import Foundation
import UIKit

class RectangleRibbonView: UIView {

    @IBOutlet weak var vwContent: UIView!
    @IBOutlet weak var lblTitle: EdgeInsetLabel!
    
    var identifier: String {
        return String(describing: self)
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.commonInit()
    }
    
    func commonInit() {
        Bundle.main.loadNibNamed("RectangleRibbonView", owner: self, options: nil)
        vwContent.backgroundColor = .clear
        //vwContent.fixInView(self)
        self.addSubview(vwContent)
        self.vwContent.frame = self.bounds
        self.vwContent.autoresizingMask = [.flexibleHeight,.flexibleWidth]
        lblTitle.font = UIFont.appFont(.NunitoSansMedium, size: 11.0)
        self.lblTitle.textInsets = UIEdgeInsets(top: 2, left: 10, bottom: 2, right: 10)
    }
}
