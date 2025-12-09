import UIKit

class TopItemLeftView: UIView {
    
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
    
//    override func draw(_ rect: CGRect) {
//
//        guard let context = UIGraphicsGetCurrentContext() else { return }
//
//        context.beginPath()
//        context.move(to: CGPoint(x: rect.minX, y: rect.minY))
//        context.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
//        context.addLine(to: CGPoint(x: (rect.minX), y: rect.maxY))
//        context.closePath()
//        context.setFillColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
//        context.fillPath()
//    }
    
//    
//    override func draw(_ rect: CGRect) {
//
//        let path = UIBezierPath.init()
//        // top left
//        path.move(to: .zero)
//
//        // top right
//        path.addLine(to: CGPoint(x: bounds.size.width,
//                                 y: 0))
//
//        // bottom left offset
//        path.addLine(to: CGPoint(x: bounds.size.width * 0.1,
//                                 y: bounds.size.height))
//
//        // bottom left
//        path.addLine(to: CGPoint(x: 0,
//                                 y: bounds.size.height))
//
//        // top left
//        path.close()
//
//        // change fill color here.
//        UIColor.black.setFill()
//        path.fill()
//    }
    
    func commonInit() {
        Bundle.main.loadNibNamed("NewRibbonLeftView", owner: self, options: nil)
        vwContent.backgroundColor = .clear
        vwContent.fixInView(self)
        self.setupView()
    }
    
    func setupView() {
        
//        let triangle = CAShapeLayer()
//        triangle.fillColor = UIColor.systemGreen.cgColor
//        triangle.path = createRoundedTriangle(width: 100, height: 80, radius: 6)
//        triangle.contentsCenter = containerView.frame
//        containerView.layer.addSublayer(triangle)
       // self.containerView.transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi/8))
       // setUpTriangle()
    }
}
   
import UIKit
@IBDesignable public class TriangleLabelView: UIView {
    
    /// The positions to select for placement of the label view.
    public enum Position:String {
        case TopLeft = "topleft"
        case TopRight = "topright"
        case BottomRight = "bottomright"
        case BottomLeft = "bottomleft"
    }
    
    private var length = CGFloat()
    private var newRect = CGRect()
    
    // MARK: - Initialization
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setUp()
    }
    
    required public init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setUp()
    }
    
    private func setUp() {
        self.isOpaque = false
    }
    
    /// The position of the label view.
    public var position:Position = .TopLeft {
        didSet {
            setNeedsDisplay()
        }
    }
    
    // MARK: - Attributes
    
    /// The postion of the label view for IB.
    @available(*, unavailable, message: "This property is reserved for IB. Use position instead")
    @IBInspectable public var positionName: String? {
        didSet {
            setNeedsDisplay()
        }
        willSet {
            if let newPosition = Position(rawValue: newValue?.lowercased() ?? "") {
                position = newPosition
            }
        }
    }
    
    /// Percentage of length of the label view to parent view.
    @IBInspectable public var lengthPercentage:CGFloat = 50.0 {
        didSet {
            setNeedsDisplay()
        }
    }
 
   @IBInspectable var cornerRadius: CGFloat {
        get {
           return layer.cornerRadius
        }
        set {
           layer.cornerRadius = newValue
           layer.masksToBounds = newValue > 0
        }
    }
    
    /// The text displayed by the label view.
    @IBInspectable public var labelText:String = "" {
        didSet {
            setNeedsDisplay()
        }
    }
    
    /// The font for the label text.
    @IBInspectable public var labelFont: UIFont = UIFont.systemFont(ofSize: 15, weight: UIFont.Weight.bold) {
        didSet {
            setNeedsDisplay()
        }
    }
    
    /// The background color of the label view.
    @IBInspectable public var viewColor:UIColor = UIColor.blue {
        didSet {
            setNeedsDisplay()
        }
    }
    
    /// The color of the text.
    @IBInspectable public var textColor:UIColor = UIColor.black {
        didSet {
            setNeedsDisplay()
        }
    }
    
    // MARK: - Drawing
    
    /// Create a new rectangle according to the position.
    private func updateNewRect() {
        let rectWidth = bounds.width
        let rectHeight = bounds.height
        
        length = (lengthPercentage/100) * min(rectWidth, rectHeight)
        
        switch position {
        case .TopRight:
            newRect = CGRect(x: rectWidth-length, y: 0, width: length, height: length)
        case .BottomLeft:
            newRect = CGRect(x: 0, y: rectHeight-length, width: length, height: length)
        case .BottomRight:
            newRect = CGRect(x: rectWidth-length, y: rectHeight-length, width: length, height: length)
        default:
            newRect = CGRect(x: 0, y: 0, width: length, height: length)
        }
    }
    
    override public func draw(_ rect: CGRect) {
        updateNewRect()
        let trianglePath = UIBezierPath.init(roundedRect: CGRect(), byRoundingCorners: [.allCorners], cornerRadii: CGSize(width: 6, height: 6))
        var pointValues = [CGFloat]()
        let rectOriginX = newRect.origin.x
        let rectOriginY = newRect.origin.y
        let rectWidth = newRect.width + rectOriginX
        let rectHeight = newRect.width + rectOriginY
        
        switch position {
        case .TopRight:
            pointValues = [rectOriginX,rectOriginY, rectWidth, rectOriginY, rectWidth, rectHeight, rectOriginX, rectOriginY]
        case .BottomLeft:
            pointValues = [rectOriginX, rectOriginY, rectWidth, rectHeight, rectOriginX, rectHeight, rectOriginX, rectOriginY]
        case .BottomRight:
            pointValues = [rectWidth, rectOriginY, rectWidth, rectHeight, rectOriginX, rectHeight, rectWidth, rectOriginY]
        default:
            // Default is TopLeft
            pointValues = [rectOriginX, rectOriginY, rectWidth, rectOriginY, rectOriginX, rectHeight, rectOriginX, rectOriginY]
        }
        trianglePath.move(to: CGPoint(x: pointValues[0], y: pointValues[1]))
        trianglePath.addLine(to: CGPoint(x: pointValues[2], y: pointValues[3]))
        trianglePath.addLine(to: CGPoint(x: pointValues[4], y: pointValues[5]))
        trianglePath.addLine(to: CGPoint(x: pointValues[6], y: pointValues[7]))
        trianglePath.close()
        
        UIColor.clear.setStroke()
        viewColor.setFill()
        trianglePath.fill()
        trianglePath.stroke()
        addLabelToView()
    }
    
    // MARK: - Label
    
    /// Add the label to the label view.
    private func addLabelToView() {
        self.clearChildViews()
        let (x, y, labelAngle,textWidth,textHeight) = getLabelPostion(newRect.width)
        
        let firstLabel = UILabel()
        firstLabel.frame = CGRect(x: x, y: y, width: textWidth, height: textHeight)
        firstLabel.text = labelText
        firstLabel.transform = CGAffineTransform(rotationAngle: labelAngle)
        firstLabel.textAlignment = .center
        firstLabel.textColor = textColor
        firstLabel.changeFont(labelFont: labelFont)
        self.addSubview(firstLabel)
    }
    
    /// Get the position of the label inside the label view.
    private func getLabelPostion(_ length:CGFloat) -> (CGFloat,CGFloat,CGFloat,CGFloat,CGFloat) {
        var x = CGFloat()
        var y = CGFloat()
        
        var labelAngle:CGFloat = 0
        let rectOriginX = newRect.origin.x
        let rectOriginY = newRect.origin.y
        let rectWidth = newRect.width
        let (textWidth,textHeight) = getTextCGSize(labelText)
        
        switch position {
        case .TopRight:
            x = (2/3*rectWidth+rectOriginX)-textWidth/2
            y = (1/3*rectWidth+rectOriginY)-textHeight/2
            labelAngle = (3.14/4)
        case .BottomRight:
            x = (2/3*rectWidth+rectOriginX)-textWidth/2
            y = (2/3*rectWidth+rectOriginY)-textHeight/2
            labelAngle = (-3.14/4)
        case .BottomLeft:
            x = (1/3*rectWidth+rectOriginX)-textWidth/2
            y = (2/3*rectWidth+rectOriginY)-textHeight/2
            labelAngle = (3.14/4)
        default:
            x = (1/3*rectWidth+rectOriginX) - textWidth/2
            y = (1/3*rectWidth+rectOriginY) - textHeight/2
            labelAngle = (7*CGFloat(3.14/4))
        }
        
        return(x, y, labelAngle, textWidth, textHeight)
    }
    
    /// Get the width and height of the text.
    private func getTextCGSize(_ text:String) -> (CGFloat,CGFloat) {
        let textAttr = [NSAttributedString.Key.font:labelFont]
        let nsText = text as NSString
        let cgSize = nsText.size(withAttributes: textAttr)
        
        return (cgSize.width,cgSize.height)
    }
}

/// Clear the child views.
private extension UIView {
    func clearChildViews() {
        subviews.forEach({ $0.removeFromSuperview() })
    }
}

/// Update the font of the text and fit it's width.
private extension UILabel {
    func changeFont(labelFont: UIFont) {
        font = labelFont
        adjustsFontSizeToFitWidth = true
    }
}





//    func createRoundedTriangle(width: CGFloat, height: CGFloat, radius: CGFloat) -> CGPath {
//        // Draw the triangle path with its origin at the center.
//        let point1 = CGPoint(x: -width / 2, y: height / 2)
//        let point2 = CGPoint(x: 0, y: -height / 2)
//        let point3 = CGPoint(x: width / 2, y: height / 2)
//
//        let path = CGMutablePath()
//        path.move(to: CGPoint(x: 0, y: height / 2))
//        path.addArc(tangent1End: point1, tangent2End: point2, radius: radius)
//        path.addArc(tangent1End: point2, tangent2End: point3, radius: radius)
//        path.addArc(tangent1End: point3, tangent2End: point1, radius: radius)
//        path.closeSubpath()
//
//        return path
//    }
//
//
//    func setRightTriangle(){
//        let heightWidth = containerView.frame.size.width //you can use triangleView.frame.size.height
//        let path = CGMutablePath()
//
//        path.move(to: CGPoint(x: heightWidth/2, y: 0))
//        path.addLine(to: CGPoint(x:heightWidth, y: heightWidth/2))
//        path.addLine(to: CGPoint(x:heightWidth/2, y:heightWidth))
//        path.addLine(to: CGPoint(x:heightWidth/2, y:0))
//
//        let shape = CAShapeLayer()
//        shape.path = path
//        shape.cornerRadius = 8.0
//        shape.cornerCurve = CALayerCornerCurve.circular
//        shape.fillColor = UIColor.blue.cgColor
//
//        containerView.layer.insertSublayer(shape, at: 0)
//    }
//
//    func setLeftTriangle(){
//        let heightWidth = containerView.frame.size.width
//        let path = CGMutablePath()
//
//        path.move(to: CGPoint(x: heightWidth/2, y: 0))
//        path.addLine(to: CGPoint(x:0, y: heightWidth/2))
//        path.addLine(to: CGPoint(x:heightWidth/2, y:heightWidth))
//        path.addLine(to: CGPoint(x:heightWidth/2, y:0))
//
//        let shape = CAShapeLayer()
//        shape.path = path
//        shape.cornerRadius = 8.0
//        shape.cornerCurve = CALayerCornerCurve.circular
//        shape.fillColor = UIColor.blue.cgColor
//
//        containerView.layer.insertSublayer(shape, at: 0)
//    }
//
//    func setUpTriangle(){
//        let heightWidth = containerView.frame.size.width
//        let path = CGMutablePath()
//
//        path.move(to: CGPoint(x: 0, y: heightWidth))
//        path.addLine(to: CGPoint(x:heightWidth/2, y: heightWidth/2))
//        path.addLine(to: CGPoint(x:heightWidth, y:heightWidth))
//        path.addLine(to: CGPoint(x:0, y:heightWidth))
//
//        let shape = CAShapeLayer()
//        shape.path = path
//        shape.fillColor = UIColor.blue.cgColor
//
//        containerView.layer.insertSublayer(shape, at: 0)
//    }


//
//@IBDesignable class Triangle: UIView {
//
//    @IBInspectable var color: UIColor = .red
//    @IBInspectable var firstPointX: CGFloat = 0
//    @IBInspectable var firstPointY: CGFloat = 0
//    @IBInspectable var secondPointX: CGFloat = 0.5
//    @IBInspectable var secondPointY: CGFloat = 1
//    @IBInspectable var thirdPointX: CGFloat = 1
//    @IBInspectable var thirdPointY: CGFloat = 0
//
//    override func draw(_ rect: CGRect) {
//        let aPath = UIBezierPath(roundedRect:  CGRect(), cornerRadius: CGFloat(6.0))
//        aPath.move(to: CGPoint(x: self.firstPointX * rect.width, y: self.firstPointY * rect.height))
//        aPath.addLine(to: CGPoint(x: self.secondPointX * rect.width, y: self.secondPointY * rect.height))
//        aPath.addLine(to: CGPoint(x: self.thirdPointX * rect.width, y: self.thirdPointY * rect.height))
//        aPath.close()
//        self.layer.cornerRadius = 6.0
//        self.color.set()
//        self.backgroundColor = .clear
//        aPath.fill()
//    }
//
//}
//
//@IBDesignable class DiagonalLine: UIView {
//
//    @IBInspectable var lineWidth: CGFloat = 1
//    @IBInspectable var flip: Bool = false
//    @IBInspectable var color: UIColor = UIColor.black
//
//    override func draw(_ rect: CGRect) {
//        let aPath = UIBezierPath()
//        aPath.lineWidth = self.lineWidth
//        if self.flip {
//            aPath.move(to: CGPoint(x: 0, y: 0))
//            aPath.addLine(to: CGPoint(x: rect.width, y: rect.height))
//        } else {
//            aPath.move(to: CGPoint(x: 0, y: rect.height))
//            aPath.addLine(to: CGPoint(x: rect.width, y: 0))
//        }
//        aPath.close()
//        self.color.set()
//        aPath.stroke()
//    }
//
//}


