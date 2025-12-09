//
//  ViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 6/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import UIKit
import CoreImage
import CoreImage.CIFilterBuiltins


extension UIImage {
    func imageWithInsets(insets: UIEdgeInsets) -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(
            CGSize(width: self.size.width + insets.left + insets.right,
                   height: self.size.height + insets.top + insets.bottom), false, self.scale)
        let _ = UIGraphicsGetCurrentContext()
        let origin = CGPoint(x: insets.left, y: insets.top)
        self.draw(at: origin)
        let imageWithInsets = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return imageWithInsets
    }
}

@IBDesignable class MSBImageView : UIImageView{
    
    
    @IBInspectable var cornerRadius: CGFloat{
        get{
            return layer.cornerRadius
        }
        set{
            layer.cornerRadius = newValue
        }
        
    }
    
    @IBInspectable var borderWidth: CGFloat{
        get{
            return layer.borderWidth
        }
        set{
            layer.borderWidth = newValue
        }
    }
    
    @IBInspectable var borderColor: UIColor {
        get {
            return UIColor.init(cgColor: layer.borderColor!)
        }
        set {
            layer.borderColor = newValue.cgColor
        }
    }
    
    @IBInspectable var maskToBound: Bool {
        get {
            return layer.masksToBounds
        }
        set {
            layer.masksToBounds = newValue
        }
    }
    
    
    @IBInspectable var isCircular : Bool = false{
        didSet{
            if isCircular{
                self.layer.cornerRadius = self.bounds.width/2
            }else{
                self.layer.cornerRadius = 0
            }
        }
    }
    
}

extension UIImage{
    
    public func setColor(with color: UIColor) -> UIImage {
        
        UIGraphicsBeginImageContextWithOptions(self.size, false, self.scale)
        let context = UIGraphicsGetCurrentContext()!
        
        let rect = CGRect(origin: CGPoint.zero, size: size)
        
        color.setFill()
        self.draw(in: rect)
        
        context.setBlendMode(.sourceIn)
        context.fill(rect)
        
        let resultImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return resultImage
    }
    func upOrientationImage() -> UIImage? {
           switch imageOrientation {
           case .up:
               return self
           default:
               UIGraphicsBeginImageContextWithOptions(size, false, scale)
               draw(in: CGRect(origin: .zero, size: size))
               let result = UIGraphicsGetImageFromCurrentImageContext()
               UIGraphicsEndImageContext()
               return result
           }
       }
    
    func fixImageOrientation() -> UIImage? {
        var flip:Bool = false //used to see if the image is mirrored
        var isRotatedBy90:Bool = false // used to check whether aspect ratio is to be changed or not
        
        var transform = CGAffineTransform.identity
        switch self.imageOrientation {
        case .down, .downMirrored:
            transform = transform.rotated(by: CGFloat(Double.pi));
            
        case .left, .leftMirrored:
            transform = transform.rotated(by: CGFloat(Double.pi/2));
            isRotatedBy90 = true
        case .right, .rightMirrored:
            transform = transform.rotated(by: CGFloat(-Double.pi/2));
            isRotatedBy90 = true
        case .up, .upMirrored:
            break
        default:
            break
        }
        
        switch self.imageOrientation {
            
        case .upMirrored, .downMirrored:
            transform = transform.translatedBy(x: self.size.width, y: 0)
            flip = true
            
        case .leftMirrored, .rightMirrored:
            transform = transform.translatedBy(x: self.size.height, y: 0)
            flip = true
        default:
            break;
        }
        
        // calculate the size of the rotated view's containing box for our drawing space
        let rotatedViewBox = UIView(frame: CGRect(origin: CGPoint(x:0, y:0), size: size))
        rotatedViewBox.transform = transform
        let rotatedSize = rotatedViewBox.frame.size
        
        // Create the bitmap context
        UIGraphicsBeginImageContext(rotatedSize)
        let bitmap = UIGraphicsGetCurrentContext()
        
        // Move the origin to the middle of the image so we will rotate and scale around the center.
        bitmap!.translateBy(x: rotatedSize.width / 2.0, y: rotatedSize.height / 2.0);
        
        // Now, draw the rotated/scaled image into the context
        var yFlip: CGFloat
        
        if(flip){
            yFlip = CGFloat(-1.0)
        } else {
            yFlip = CGFloat(1.0)
        }
        
        bitmap!.scaleBy(x: yFlip, y: -1.0)
        
        //check if we have to fix the aspect ratio
        if isRotatedBy90 {
            bitmap?.draw(self.cgImage!, in: CGRect(x: -size.width / 2, y: -size.height / 2, width: size.height,height: size.width))
        } else {
            bitmap?.draw(self.cgImage!, in: CGRect(x: -size.width / 2, y: -size.height / 2, width: size.width,height: size.height))
        }
        
        let fixedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return fixedImage
    }
    
    func resizeImageWith(newSize: CGSize) -> UIImage {
        let horizontalRatio = newSize.width / size.width
        let verticalRatio = newSize.height / size.height
        let ratio = max(horizontalRatio, verticalRatio)
        let newSize = CGSize(width: size.width * ratio, height: size.height * ratio)
        UIGraphicsBeginImageContextWithOptions(newSize, true, 0)
        draw(in: CGRect(origin: CGPoint(x: 0, y: 0), size: newSize))
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        //let imageData = UIImageJPEGRepresentation(newImage!,0.1)
        UIGraphicsEndImageContext()
        return newImage!
    }
    
}

extension UIImage {
    func dominantColor() -> UIColor? {
        guard let cgImage = self.cgImage else { return nil }

        let size = CGSize(width: 10, height: 10) // Downscale for performance
        UIGraphicsBeginImageContext(size)
        draw(in: CGRect(origin: .zero, size: size))
        let resizedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        guard let pixelData = resizedImage?.cgImage?.dataProvider?.data,
              let data = CFDataGetBytePtr(pixelData) else { return nil }

        var colorCount: [UInt32: Int] = [:]
        for x in 0..<10 {
            for y in 0..<10 {
                let pixelIndex = ((10 * y) + x) * 4
                let r = data[pixelIndex]
                let g = data[pixelIndex + 1]
                let b = data[pixelIndex + 2]
                let a = data[pixelIndex + 3]
                guard a > 0 else { continue }

                let colorKey = UInt32(r)<<24 | UInt32(g)<<16 | UInt32(b)<<8 | UInt32(a)
                colorCount[colorKey, default: 0] += 1
            }
        }

        let mostCommonColorKey = colorCount.max { $0.value < $1.value }?.key
        guard let colorKey = mostCommonColorKey else { return nil }

        let r = CGFloat((colorKey >> 24) & 0xFF) / 255.0
        let g = CGFloat((colorKey >> 16) & 0xFF) / 255.0
        let b = CGFloat((colorKey >> 8) & 0xFF) / 255.0
        let a = CGFloat(colorKey & 0xFF) / 255.0

        return UIColor(red: r, green: g, blue: b, alpha: a)
    }
    
    func getPixelColor(at pos: CGPoint) -> UIColor? {
        guard let cgImage = self.cgImage else { return nil }
        
        guard let dataProvider = cgImage.dataProvider,
              let pixelData = dataProvider.data,
              let data = CFDataGetBytePtr(pixelData) else {
            return nil
        }
        
        let bytesPerPixel = 4
        let bytesPerRow = cgImage.bytesPerRow
        let x = Int(pos.x)
        let y = Int(pos.y)
        
        if x < 0 || y < 0 || x >= cgImage.width || y >= cgImage.height {
            return nil
        }
        
        let pixelIndex = y * bytesPerRow + x * bytesPerPixel
        
        let r = CGFloat(data[pixelIndex]) / 255.0
        let g = CGFloat(data[pixelIndex + 1]) / 255.0
        let b = CGFloat(data[pixelIndex + 2]) / 255.0
        let a = CGFloat(data[pixelIndex + 3]) / 255.0
        
        return UIColor(red: r, green: g, blue: b, alpha: a)
    }

    func getColorFromImage() -> UIColor? {
        
        if let ciImage = CIImage(image: self) {
            let extentVector = CIVector(cgRect: ciImage.extent)
            
            guard let filter = CIFilter(name: "CIAreaAverage", parameters: [kCIInputImageKey: self.ciImage ?? CIImage(), kCIInputExtentKey: extentVector]) else { return nil }
            guard let outputImage = filter.outputImage else { return nil }
            
            var bitmap = [UInt8](repeating: 0, count: 4)
            let context = CIContext(options: [.workingColorSpace: kCFNull!])
            context.render(outputImage, toBitmap: &bitmap, rowBytes: 4, bounds: CGRect(x: 0, y: 0, width: 1, height: 1), format: .RGBA8, colorSpace: nil)
            
            return UIColor(red: CGFloat(bitmap[0]) / 255.0, green: CGFloat(bitmap[1]) / 255.0, blue: CGFloat(bitmap[2]) / 255.0, alpha: CGFloat(bitmap[3]) / 255.0)
            
        }
        return UIColor()
    }

    func extractDominantColor() -> UIColor? {
        // Downscale for performance
        let resizedSize = CGSize(width: 50, height: 50)
        UIGraphicsBeginImageContext(resizedSize)
        self.draw(in: CGRect(origin: .zero, size: resizedSize))
        guard let resizedImage = UIGraphicsGetImageFromCurrentImageContext() else {
            UIGraphicsEndImageContext()
            return nil
        }
        UIGraphicsEndImageContext()
        
        guard var ciImage = CIImage(image: resizedImage) else { return nil }
        
        // Fix orientation if needed
        ciImage = ciImage.oriented(forExifOrientation: Int32(self.imageOrientation.rawValue))
        
        // CIImage uses bottom-left origin, adjust if needed
        let height = ciImage.extent.height
        let cropRect = CGRect(x: 0, y: height - 10, width: 10, height: 10)
        let croppedImage = ciImage.cropped(to: cropRect)
        
        // Apply area average filter
        let filter = CIFilter(name: "CIAreaAverage", parameters: [
            kCIInputImageKey: croppedImage,
            kCIInputExtentKey: CIVector(cgRect: croppedImage.extent)
        ])
        
        guard let outputImage = filter?.outputImage else { return nil }
        
        let context = CIContext()
        var bitmap = [UInt8](repeating: 0, count: 4)
        context.render(outputImage,
                       toBitmap: &bitmap,
                       rowBytes: 4,
                       bounds: CGRect(x: 0, y: 0, width: 1, height: 1),
                       format: .RGBA8,
                       colorSpace: CGColorSpaceCreateDeviceRGB())
        
        return UIColor(red: CGFloat(bitmap[0]) / 255.0,
                       green: CGFloat(bitmap[1]) / 255.0,
                       blue: CGFloat(bitmap[2]) / 255.0,
                       alpha: CGFloat(bitmap[3]) / 255.0)
    }

}
