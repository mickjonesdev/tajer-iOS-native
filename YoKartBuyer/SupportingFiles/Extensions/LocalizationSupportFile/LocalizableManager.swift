//
//  LocalizableManager.swift
//  YoKartBuyer
//
//  Created by Mac on 10/22/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

private typealias StringFileURL = URL

class LocalizableManager: NSObject {
    
    static let shared = LocalizableManager()
    
    // MARK: - Private properties
    private var localizeKeyValueDict: [String: String] = [:]
    private var systemLocalizeKeyValueDict: [String: String] = [:]
    
    private var fileName = UserDeafultData.localiseFileName ?? "localizeStrings.json"
    private let directoryName = "JSONFiles"
    private var isSyncInProgress: Bool = false
    
    private lazy var fileManager = { return FileManager.default }()
    
    private lazy var jsonFiledDirectoryURL: URL = {
        let documentDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let directoryURL = documentDirectory.appendingPathComponent("\(self.directoryName)")
        return directoryURL
    }()
    private lazy var networkStringFileURL: URL = {
        let filePathURL = jsonFiledDirectoryURL.appendingPathComponent("\(self.fileName)")
        return filePathURL
    }()
    private var isStringFileExists: Bool {
        return self.fileManager.fileExists(atPath: self.networkStringFileURL.path)
    }
    private var localStringFileURL: URL? = {
        return Bundle.main.url(forResource: "localizeStrings", withExtension: "json")
    }()
    
    // MARK: - Public Functions
    
    func getLocalizeString(forKey key: String)-> String {
        guard let localizeString = localizeKeyValueDict[key.uppercased()] ?? systemLocalizeKeyValueDict[key.uppercased()] else {
            setSystemLocaliseDictFromFile()
            syncLocaliseData()
            
            let jugaadString = key.replacingOccurrences(of: "_", with: " ").capitalized
            return jugaadString
        }
        return localizeString
    }
    
    func syncLocaliseData(withLanguageID languageID: String? = nil, completion: ((Bool) -> Void)? = nil) {
        setSystemLocaliseDictFromFile()
        getIntialLanguage(languageID) { (model) in
            guard let model = model else {
                completion?(false)
                return
            }
            UserDeafultData.appThemeSetting = model.appThemeSetting
            UserDeafultData.currentLanguage = model.languageLabels
            self.fileName = model.languageLabels?.language_code ?? ""

            //Comment  Code
            
//            guard !self.isStringFileExists else {
//                self.setLocaliseDictFromFile()
//                completion?(true)
//                return
//            }
            
            self.networkSyncLocalizeStringFile(languageModel: model) {
                self.setLocaliseDictFromFile()
                DispatchQueue.main.async {
                     if let topVC = Utils.topViewController() {
                        if (topVC.isKind(of: GetCurrencyViewController.self)) {
                             // NotificationCenter.default.post(name: .YKLanguageChange, object: nil)
                            }
                        }
                }
                completion?(true)
            }
        }
        setLocaliseDictFromFile()
    }
    
    // MARK: - Private properties
    
    
    private func getIntialLanguage(_ languageID: String?, completionHandler: @escaping (_ languageModel: LanguageDataModel?)-> ()) {
        //home/language-labels/
        var request = URLRequest(url: URL(string: BASE_API_URL.appending("home/splash-screen-data"))!)
        request.setValue(languageID ?? UserDeafultData.languageId ?? "", forHTTPHeaderField: "X-LANGUAGE-ID")
        request.setValue(UserDeafultData.appSessionToken ?? "", forHTTPHeaderField: "X-APP-SESSION-ID")
        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
            if let data = data,
                let responseJSON = try? JSON(data: data),
                let responseData = try? responseJSON["data"].rawData(),
                let requestData = try? JSONDecoder().decode(LanguageDataModel.self, from: responseData) {
                completionHandler(requestData)
            } else {
                print("Getting Language Error: ", error ?? "")
                completionHandler(nil)
            }
        }
        task.resume()
    }

    private func setSystemLocaliseDictFromFile() {
        guard let localizeFileURL = localStringFileURL else { return }
        do {
            let data = try Data(contentsOf: localizeFileURL)
            if let responseDict = try JSONSerialization.jsonObject(with: data, options: .mutableContainers) as? Dictionary<String, String> {
                self.systemLocalizeKeyValueDict = responseDict
            }
        } catch let error {
            print(error)
        }
    }
    
    private func setLocaliseDictFromFile() {
        
        guard let localizeFileURL = isStringFileExists ? networkStringFileURL : localStringFileURL else { return }
//        setLocaliseDictFromFile(stringFileLocalURL)
        do {
            let data = try Data(contentsOf: localizeFileURL)
            if let responseDict = try JSONSerialization.jsonObject(with: data, options: .mutableContainers) as? Dictionary<String, String> {
                self.localizeKeyValueDict = responseDict
            }
        } catch let error {
            print(error)
        }
    }
    
    
    private func networkSyncLocalizeStringFile(languageModel: LanguageDataModel, cb: @escaping ()-> ()) {
        guard !isSyncInProgress else { return }
        isSyncInProgress = true
        let request = URLRequest(url: URL(string: languageModel.languageLabels!.downloadUrl ?? "")!)
        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
            self.isSyncInProgress = false
            guard let data = data else {
                cb()
                return
            }
            do {
                if self.isStringFileExists {
                    try FileManager.default.removeItem(at: self.networkStringFileURL)
                }
                try self.fileManager.createDirectory(at: self.jsonFiledDirectoryURL, withIntermediateDirectories: true, attributes: nil)
                try data.write(to: self.networkStringFileURL, options: .atomic)
                cb()
            } catch let error {
                print("Error while writting", error)
                cb()
            }
        }
        task.resume()
        
    }
    
}

extension String {
    var localized: String {
        let text = LocalizableManager.shared.getLocalizeString(forKey: self)
        let string = text.replacingOccurrences(of: "App ", with: "")
        return string//LocalizableManager.shared.getLocalizeString(forKey: self)
    }
    
    
    var localized2: String { return NSLocalizedString(self, tableName: "MyappnameLocalizable", comment: "comment") }
    
}
