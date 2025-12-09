//
//  InstagramManger.swift
//  YoKartBuyer
//
//  Created by Mac on 11/25/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Photos


class InstagramShared : NSObject {
    static let shared = InstagramShared()
    
    func post(image: UIImage) {
        UIImageWriteToSavedPhotosAlbum(image, self, #selector(image(image:didFinishSavingWithError:contextInfo:)), nil)
    }
    
    func postImage(imageUrl : String) {
        let imageURL = URL(fileURLWithPath: imageUrl)
        downloadImage(from: imageURL)
    
    }

    @objc private func image(image: UIImage, didFinishSavingWithError error: NSError?, contextInfo: UnsafeRawPointer) {
        guard error == nil else {
            return
        }
        let fetchOptions = PHFetchOptions()
        fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        let fetchResult = PHAsset.fetchAssets(with: .image, options: fetchOptions)

        if let lastAsset = fetchResult.firstObject {
            let localIdentifier = lastAsset.localIdentifier
            let url = "instagram://library?LocalIdentifier=" + localIdentifier
            UIApplication.shared.open(URL(string: url)!, options: [:])
        }
    }
    
    func downloadImage(from url: URL) {
        print("Download Started")
        getData(from: url) { data, response, error in
            guard let data = data, error == nil else { return }
            print(response?.suggestedFilename ?? url.lastPathComponent)
            print("Download Finished")
            DispatchQueue.main.async() {
                let image = UIImage(data: data)
                guard let shareimage = image else {
                    return
                }
                UIImageWriteToSavedPhotosAlbum(shareimage, self, #selector(self.image(image:didFinishSavingWithError:contextInfo:)), nil)
            }
        }
    }
    
    func getData(from url: URL, completion: @escaping (Data?, URLResponse?, Error?) -> ()) {
        URLSession.shared.dataTask(with: url, completionHandler: completion).resume()
    }
    
    
}

