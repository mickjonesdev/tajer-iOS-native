import Foundation
import UIKit

class StarRibbonView: UIView {

    @IBOutlet weak var vwContent: UIView!
    @IBOutlet weak var imgView: UIImageView!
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
        Bundle.main.loadNibNamed("StarRibbonView", owner: self, options: nil)
        vwContent.backgroundColor = .clear
        vwContent.fixInView(self)
        self.lblTitle.font = UIFont.appFont(.NunitoSansRegular, size:10.0)
        self.lblTitle.textInsets = UIEdgeInsets(top: 2, left: 4, bottom: 2, right: 4)
    }
}
