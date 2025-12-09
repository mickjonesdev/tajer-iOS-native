//
//  MapMarkerView.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 13/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class MapMarkerView: UIView {
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet var containerView: UIView!
    //var title = ""
    class var identifier: String {
        return String(describing: self)
    }
    @IBOutlet weak var viewWidth: NSLayoutConstraint!
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        self.commonInit()
    }
    private func commonInit(){
        Bundle.main.loadNibNamed(MapMarkerView.identifier, owner: self, options: nil)
        self.addSubview(containerView)
        self.containerView.frame = self.bounds
        self.containerView.autoresizingMask = [.flexibleHeight,.flexibleWidth]
        //setTitle()
    }
    
    func setTitle(title:String){
        self.lblTitle.text = title
        self.lblTitle.font =  UIFont.appFont(.NunitoSansMedium, size: 12.0)
    }

    func getSizeOFText(text:String)->CGSize?{
        if let font = UIFont(name: DefaultFont.NunitoSansMedium.rawValue, size: 12.0) {
            let fontAttributes = [NSAttributedString.Key.font: font]
           let size = (text as NSString).size(withAttributes: fontAttributes)
            let addedSize = CGSize(width: size.width+20, height: size.height+30)
            return addedSize
        }
        return nil
    }
}
