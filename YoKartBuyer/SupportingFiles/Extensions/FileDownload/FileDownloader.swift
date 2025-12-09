//
//  FileDownloader.swift
//  YoKartBuyer
//
//  Created by Mac on 7/31/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

class FileDownloader {
    
    static func loadFileSync(url: URL, completion: @escaping (URL?, Error?) -> Void) {
        let documentsUrl = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        
        let destinationUrl = documentsUrl.appendingPathComponent(url.lastPathComponent)
        
        if FileManager().fileExists(atPath: destinationUrl.path)
        {
            print("File already exists [\(destinationUrl.path)]")
            completion(destinationUrl, nil)
        }
        else if let dataFromURL = NSData(contentsOf: url)
        {
            if dataFromURL.write(to: destinationUrl, atomically: true)
            {
                print("file saved [\(destinationUrl.path)]")
                completion(destinationUrl, nil)
            }
            else
            {
                print("error saving file")
                let error = NSError(domain:"app_error_saving_file".localized, code:1001, userInfo:nil)
                completion(destinationUrl, error)
            }
        }
        else
        {
            let error = NSError(domain:"app_error_downloading_file".localized, code:1002, userInfo:nil)
            completion(destinationUrl, error)
        }
    }
    
  
    
    
    static func loadFileAsync(url: URL, fileName: String?, completion: @escaping (URL?, Error?) -> Void)
    {
        let documentsUrl =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        
        let destinationUrl = documentsUrl.appendingPathComponent(fileName ?? url.lastPathComponent)
        
        if FileManager().fileExists(atPath: destinationUrl.path)
        {
            print("File already exists [\(destinationUrl.path)]")
            completion(destinationUrl, nil)
        }
        else
        {
            let session = URLSession(configuration: URLSessionConfiguration.default, delegate: nil, delegateQueue: nil)
            var request = URLRequest(url: url)
            request.httpMethod = "GET"
            request.setValue(UserDeafultData.loginToken, forHTTPHeaderField: "X-TOKEN")
            let task = session.dataTask(with: request, completionHandler:
            {
                data, response, error in
                if error == nil
                {
                    if let response = response as? HTTPURLResponse
                    {
                        if response.statusCode == 200
                        {
                            if let data = data
                            {
                                if let _ = try? data.write(to: destinationUrl, options: Data.WritingOptions.atomic)
                                {
                                    completion(destinationUrl, error)
                                }
                                else
                                {
                                    completion(destinationUrl, error)
                                }
                            }
                            else
                            {
                                completion(destinationUrl, error)
                            }
                        }
                    }
                }
                else
                {
                    completion(destinationUrl, error)
                }
            })
            task.resume()
        }
    }
}


