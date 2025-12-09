import UIKit
import Foundation

enum RibbonShapeType: String {
    case rectangle = "1" // Normal rectangle with Text
    case strip = "2" //  label + text (Rated Items)
    case star = "3" // Zig-Zag border with text inside it
    case triangle = "4" // Background View +  label + text (New items)
    case circle = "5" // Img + label + text (top items)
}

class RibbonsContainerView: UIView {
    
    @IBOutlet weak var vwContent: UIView!
    
    // strip view
    @IBOutlet weak var ratedItemsRibbonView: RatedRibbonView!
    @IBOutlet weak var ratedItemsRibbonLeadingAnchor: NSLayoutConstraint!
    @IBOutlet weak var ratedItemsRibbonTrailingAnchor: NSLayoutConstraint!
    @IBOutlet weak var ratedItemsRibbonViewWidthAnchor: NSLayoutConstraint!
   
    // Triangle
    @IBOutlet weak var newItemRibbonView: TriangleLabelView!
    @IBOutlet weak var newItemLeadingAnchore: NSLayoutConstraint!
    @IBOutlet weak var newItemTrailingAnchore: NSLayoutConstraint!
    
    // Rectangle View
    @IBOutlet weak var rectangleRibbonView: RectangleRibbonView!
    @IBOutlet weak var rectangleRibbonLeadingAnchor: NSLayoutConstraint!
    @IBOutlet weak var rectangleRibbonTrailingAnchor: NSLayoutConstraint!
    
    // Circle + Star View
    @IBOutlet weak var starRibbonView: StarRibbonView!
    @IBOutlet weak var starRibbonLeadingAnchor: NSLayoutConstraint!
    @IBOutlet weak var starRibbonTrailingAnchor: NSLayoutConstraint!
    @IBOutlet weak var starRibbonHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var starRibbonWidthAnchor: NSLayoutConstraint!
    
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
        Bundle.main.loadNibNamed("RibbonsContainerView", owner: self, options: nil)
        vwContent.backgroundColor = .clear
        vwContent.fixInView(self)
        setupView()
    }
    
    func setupView() {
        self.setView(selectedView: newItemRibbonView)
        self.setView(selectedView: ratedItemsRibbonView, titleLbl: ratedItemsRibbonView.lblTitle)
        self.setView(selectedView: rectangleRibbonView, titleLbl: rectangleRibbonView.lblTitle)
        self.setView(selectedView: starRibbonView, titleLbl: starRibbonView.lblTitle)
    }
    
    func setView(selectedView: UIView, titleLbl: UILabel? = nil) {
        selectedView.isHidden = true
        selectedView.backgroundColor = .clear
        titleLbl?.semanticContentAttribute = .forceLeftToRight
        selectedView.semanticContentAttribute = .forceLeftToRight
    }
    
    func addRibbon(type: RibbonShapeType,position: Position, bgColor: UIColor, textColor: UIColor, titleText: String, width: CGFloat? = nil) {
        
        switch type {
        case .triangle: // Set New Item Ribbon
            newItemRibbonView.isHidden = false
           
            if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
                switch position {
                case .TopLeft:
                    if newItemLeadingAnchore != nil {
                        newItemLeadingAnchore.isActive = false
                    }
                    newItemTrailingAnchore.isActive = true
                    newItemTrailingAnchore.constant = 3
                    
                case .TopRight:
                    if newItemTrailingAnchore != nil {
                        newItemTrailingAnchore.isActive = false
                    }
                    newItemLeadingAnchore.isActive = true
                    newItemLeadingAnchore.constant = 3
                    
                default:
                    break
                }
            } else {
                switch position {
                case .TopLeft:
                    if newItemTrailingAnchore != nil {
                        newItemTrailingAnchore.isActive = false
                    }
                    newItemLeadingAnchore.isActive = true
                    newItemLeadingAnchore.constant = 3
                   
                case .TopRight:
                    if newItemLeadingAnchore != nil {
                        newItemLeadingAnchore.isActive = false
                    }
                    newItemTrailingAnchore.isActive = true
                    newItemTrailingAnchore.constant = 3
                    
                default:
                    break
                }
            }
            
            newItemRibbonView.cornerRadius = 10
            newItemRibbonView.lengthPercentage = 90.0
            newItemRibbonView.textColor = textColor
            newItemRibbonView.viewColor = bgColor
            newItemRibbonView.labelText = titleText
            newItemRibbonView.position = position
            
        case .strip:  // Set Rated Item Ribbon
            ratedItemsRibbonView.isHidden = false
            if width != nil {
                ratedItemsRibbonViewWidthAnchor.constant = width ?? 0.0
            }
            
            ratedItemsRibbonView.lblTitle.text = titleText
            ratedItemsRibbonView.lblTitle.textColor = textColor
            ratedItemsRibbonView.lblTitle.backgroundColor = bgColor
            
            if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
                switch position {
                case .TopLeft:
                    if ratedItemsRibbonLeadingAnchor != nil {
                        ratedItemsRibbonLeadingAnchor.isActive = false
                    }
                    ratedItemsRibbonTrailingAnchor.isActive = true
                    ratedItemsRibbonTrailingAnchor.constant = -38
                    ratedItemsRibbonView.lblTitle.transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi/(-4)))
                                       
                case .TopRight:
                    if ratedItemsRibbonTrailingAnchor != nil {
                    ratedItemsRibbonTrailingAnchor.isActive = false
                    }
                    ratedItemsRibbonLeadingAnchor.isActive = true
                    ratedItemsRibbonLeadingAnchor.constant = -38
                    ratedItemsRibbonView.lblTitle.transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi/(4)))
                    
                default:
                    break
                }
            } else {
                switch position {
                case .TopLeft:
                    if ratedItemsRibbonTrailingAnchor != nil {
                    ratedItemsRibbonTrailingAnchor.isActive = false
                    }
                    ratedItemsRibbonLeadingAnchor.isActive = true
                    ratedItemsRibbonLeadingAnchor.constant = -35
                    ratedItemsRibbonView.lblTitle.transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi/(-4)))
                   
                case .TopRight:
                    if ratedItemsRibbonLeadingAnchor != nil {
                        ratedItemsRibbonLeadingAnchor.isActive = false
                    }
                    ratedItemsRibbonTrailingAnchor.isActive = true
                    ratedItemsRibbonTrailingAnchor.constant = -35
                    ratedItemsRibbonView.lblTitle.transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi/4))
                    
                default:
                    break
                }
            }
                        
        case .rectangle:
            rectangleRibbonView.isHidden = false
            if UserDeafultData.currentLanguage?.language_code == "AR" {
                switch position {
                case .TopLeft:
                    if rectangleRibbonLeadingAnchor != nil {
                        rectangleRibbonLeadingAnchor.isActive = false
                    }
                    rectangleRibbonTrailingAnchor.isActive = true
                    rectangleRibbonTrailingAnchor.constant = 3
                    
                case .TopRight:
                    if rectangleRibbonTrailingAnchor != nil {
                        rectangleRibbonTrailingAnchor.isActive = false
                    }
                    rectangleRibbonLeadingAnchor.isActive = true
                    rectangleRibbonLeadingAnchor.constant = 3
                    
                default:
                    break
                }
            }else {
                switch position {
                case .TopLeft:
                    if rectangleRibbonTrailingAnchor != nil {
                        rectangleRibbonTrailingAnchor.isActive = false
                    }
                    rectangleRibbonLeadingAnchor.isActive = true
                    rectangleRibbonLeadingAnchor.constant = 3
                    
                case .TopRight:
                    if rectangleRibbonLeadingAnchor != nil {
                        rectangleRibbonLeadingAnchor.isActive = false
                    }
                    print(titleText.count)
                    let constraint = 10 - titleText.count
                    let titleCount = constraint * 6
                    rectangleRibbonTrailingAnchor.constant = CGFloat(-titleCount)
                    
                    
                default:
                    break
                }
            }
            
            rectangleRibbonView.lblTitle.text = titleText
            rectangleRibbonView.lblTitle.textColor = textColor
            rectangleRibbonView.lblTitle.backgroundColor = bgColor
            rectangleRibbonView.lblTitle.layer.cornerRadius = 8
            rectangleRibbonView.lblTitle.clipsToBounds = true

        case .star:
            starRibbonView.isHidden = false
            if UserDeafultData.currentLanguage?.language_code == "AR" {
                switch position {
                case .TopLeft:
                    if starRibbonLeadingAnchor != nil {
                        starRibbonLeadingAnchor.isActive = false
                    }
                    starRibbonTrailingAnchor.isActive = true
                    starRibbonTrailingAnchor.constant = 3
                   
                case .TopRight:
                    if starRibbonTrailingAnchor != nil {
                        starRibbonTrailingAnchor.isActive = false
                    }
                    starRibbonLeadingAnchor.isActive = true
                    starRibbonLeadingAnchor.constant = 3
                    
                default:
                    break
                }
            }else {
                switch position {
                case .TopLeft:
                    if starRibbonTrailingAnchor != nil {
                        starRibbonTrailingAnchor.isActive = false
                    }
                    starRibbonLeadingAnchor.isActive = true
                    starRibbonLeadingAnchor.constant = 3
                   
                case .TopRight:
                    if starRibbonLeadingAnchor != nil {
                        starRibbonLeadingAnchor.isActive = false
                    }
                    starRibbonTrailingAnchor.isActive = true
                    starRibbonTrailingAnchor.constant = 3
                    
                default:
                    break
                }
            }
            
            starRibbonWidthAnchor.constant = 56.0
            starRibbonHeightAnchor.constant = 56.0
            starRibbonView.lblTitle.textColor = textColor
            starRibbonView.lblTitle.backgroundColor = .clear
            starRibbonView.lblTitle.text = titleText
            starRibbonView.imgView.image = UIImage(named: "star_ribbon_bg")?.setColor(with: bgColor)
            starRibbonView.imgView.tintColor = bgColor
            
        case .circle: // Set New Item Ribbon
            starRibbonView.isHidden = false
            if UserDeafultData.currentLanguage?.language_code == "AR" {
                switch position {
                case .TopLeft:
                    if starRibbonLeadingAnchor != nil {
                        starRibbonLeadingAnchor.isActive = false
                    }
                    starRibbonTrailingAnchor.isActive = true
                    starRibbonTrailingAnchor.constant = 3
                   
                case .TopRight:
                    if starRibbonTrailingAnchor != nil {
                        starRibbonTrailingAnchor.isActive = false
                    }
                    starRibbonLeadingAnchor.isActive = true
                    starRibbonLeadingAnchor.constant = 3
                    
                default:
                    break
                }
            }else {
                switch position {
                case .TopLeft:
                    if starRibbonTrailingAnchor != nil {
                        starRibbonTrailingAnchor.isActive = false
                    }
                    starRibbonLeadingAnchor.isActive = true
                    starRibbonLeadingAnchor.constant = 3
                   
                case .TopRight:
                    if starRibbonLeadingAnchor != nil {
                        starRibbonLeadingAnchor.isActive = false
                    }
                    starRibbonTrailingAnchor.isActive = true
                    starRibbonTrailingAnchor.constant = 3
                    
                default:
                    break
                }
            }
            
            starRibbonWidthAnchor.constant = 50.0
            starRibbonHeightAnchor.constant = 50.0
            starRibbonView.lblTitle.clipsToBounds = true
            starRibbonView.lblTitle.layer.cornerRadius = starRibbonView.lblTitle.bounds.height / 2
            starRibbonView.lblTitle.textColor = textColor
            starRibbonView.lblTitle.backgroundColor = UIColor.userAunteticationPageColor
            starRibbonView.lblTitle.text = titleText
            starRibbonView.imgView.image = UIImage(named: "circle_ribbon_bg")?.setColor(with: bgColor)
            starRibbonView.imgView.tintColor = bgColor
            
        }
    }
}


extension RibbonsContainerView {
open override func awakeFromNib() {
        super.awakeFromNib()
    newItemRibbonView.semanticContentAttribute = .forceLeftToRight
    starRibbonView.semanticContentAttribute = .forceLeftToRight
    }
}
