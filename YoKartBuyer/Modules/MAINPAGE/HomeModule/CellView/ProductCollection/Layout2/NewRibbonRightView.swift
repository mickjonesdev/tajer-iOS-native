import UIKit

class RatedRibbonRightView: UIView {

    @IBOutlet weak var vwContent: UIView!
    @IBOutlet weak var containerView: MSBView!
    @IBOutlet weak var lblTitle: UILabel!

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
        Bundle.main.loadNibNamed("NewRibbonRightView", owner: self, options: nil)
        vwContent.backgroundColor = .clear
        vwContent.fixInView(self)
        self.setupView()
    }

    func setupView() {
        self.containerView.transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi/4))
    }
    
}
