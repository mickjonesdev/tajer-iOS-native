//
//  NSMutableAttributedString+Extension.swift
//  YoKartBuyer
//
//  Created by Mac on 7/12/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

extension NSMutableAttributedString {
    
    func height(withConstrainedWidth width: CGFloat) -> CGFloat {
        let constraintRect = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = boundingRect(with: constraintRect, options: .usesLineFragmentOrigin, context: nil)
        
        return ceil(boundingBox.height)
    }
    
    func width(withConstrainedHeight height: CGFloat) -> CGFloat {
        let constraintRect = CGSize(width: .greatestFiniteMagnitude, height: height)
        let boundingBox = boundingRect(with: constraintRect, options: .usesLineFragmentOrigin, context: nil)
        
        return ceil(boundingBox.width)
    }
    
    @discardableResult
    func addLineSpacingIgnoreAtt(_ value: CGFloat = 6.0)-> NSMutableAttributedString {
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = value
        self.addAttribute(.paragraphStyle, value: paragraphStyle, range: NSMakeRange(0, self.length))
        return self
    }
    
    @discardableResult
    func addLineSpacing(_ value: CGFloat = 6.0)-> NSMutableAttributedString {
        let attributes: [NSAttributedString.Key : Any]? = self.length > 0 ? self.attributes(at: 0, longestEffectiveRange: nil, in: NSMakeRange(0, self.length)) : nil
        let existingStyle = attributes?[NSAttributedString.Key.paragraphStyle] as? NSMutableParagraphStyle
        let paragraphStyle = existingStyle ?? NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = value
        self.addAttribute(.paragraphStyle, value: paragraphStyle, range: NSMakeRange(0, self.length))
        return self
    }
    
    @discardableResult
    func addUnderline(range: NSRange? = nil )-> NSMutableAttributedString {
        let range = range ?? NSMakeRange(0, self.length)
        self.addAttributes([.underlineStyle: NSUnderlineStyle.single.rawValue], range: range)
        return self
    }
    
    @discardableResult
    func addStrike(range: NSRange? = nil)-> NSMutableAttributedString {
        let range = range ?? NSMakeRange(0, self.length)
        self.addAttributes([.strikethroughStyle: NSUnderlineStyle.single.rawValue], range: range)
        return self
    }
    
    @discardableResult
    func addForgroundColor(_ color: UIColor, range: NSRange? = nil)-> NSMutableAttributedString {
        let range = range ?? NSMakeRange(0, self.length)
        self.addAttributes([.foregroundColor: color], range: range)
        return self
    }
    
    @discardableResult
    func toSystemFont(withSize fontSize: CGFloat, range: NSRange? = nil)-> NSMutableAttributedString {
        let range = range ?? NSMakeRange(0, self.length)
        self.addAttributes([.font:UIFont.systemFont(ofSize: fontSize)], range: range)
        return self
    }
    
    @discardableResult
    func setFont(font: UIFont, range: NSRange? = nil)-> NSMutableAttributedString {
        let range = range ?? NSMakeRange(0, self.length)
        self.addAttributes([.font: font], range: range)
        return self
    }
    
    @discardableResult
    func setAlign(align: NSTextAlignment, range: NSRange? = nil)-> NSMutableAttributedString {
        let range = range ?? NSMakeRange(0, self.length)
        let attributes: [NSAttributedString.Key : Any]? = self.length > 0 ? self.attributes(at: 0, effectiveRange: nil) : nil
        let existingStyle = attributes?[NSAttributedString.Key.paragraphStyle] as? NSMutableParagraphStyle
        let paragraphStyle = existingStyle ?? NSMutableParagraphStyle()
        paragraphStyle.alignment = align
        self.addAttribute(.paragraphStyle, value: paragraphStyle, range: range)
        return self
    }
    
    func setColor(color: UIColor, forText stringValue: String) {
        let range: NSRange = self.mutableString.range(of: stringValue, options: .caseInsensitive)
        self.addAttribute(NSAttributedString.Key.foregroundColor, value: color, range: range)
    }
    
    func addImageAttachment(image: UIImage, font: UIFont, textColor: UIColor, size: CGSize? = nil) {
        let textAttributes: [NSAttributedString.Key: Any] = [
            .strokeColor: textColor,
            .foregroundColor: textColor,
            .font: font
        ]
        
        self.append(
            NSAttributedString.init(
                //U+200C (zero-width non-joiner) is a non-printing character. It will not paste unnecessary space.
                string: "\u{200c}",
                attributes: textAttributes
            )
        )
        
        let attachment = NSTextAttachment()
        attachment.image = image.withRenderingMode(.alwaysTemplate)
        let attachmentString = NSMutableAttributedString(attachment: attachment)
        attachmentString.addAttributes(
            textAttributes,
            range: NSMakeRange(
                0,
                attachmentString.length
            )
        )
        self.append(attachmentString)
    }
    
}
