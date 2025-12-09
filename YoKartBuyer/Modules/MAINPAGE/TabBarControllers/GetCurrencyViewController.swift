//
//  GetCurrencyViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 9/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol showMessageDelegate: AnyObject {
    func showCurrencyChangeMessage(_ currencyVC: GetCurrencyViewController)
    func updateLanguage()
}

class GetCurrencyViewController: UIViewController,UIGestureRecognizerDelegate {
    lazy private var viewModel: UserVM = {
        return UserVM()
    }()
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var currencyListTable: UITableView!
    @IBOutlet weak var tableViewHeight: NSLayoutConstraint!
    @IBOutlet weak var headerTxt: UILabel!
    
    //MARK:- Variables
    var currencyDelegate : showMessageDelegate?
    var isChangeLanguage = false
    
    var currencyList : [Currencies] = []
    var languageList : [YKLanguageModel] = []
        
   
    override func viewDidLoad() {
        super.viewDidLoad()
       // NotificationCenter.default.addObserver(self, selector: #selector(self.changeLanguage), name: .YKLanguageChange, object: nil)
        headerTxt.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        if isChangeLanguage  == true {
            headerTxt.text = "app_change_language".localized
            //languageListAPI()
            _setUpLanguageListUI()
        } else {
            _setupCurrencyListUi()
           headerTxt.text = "app_change_currency".localized
           //currencyListAPI()
        }
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(backView(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        mainView.isUserInteractionEnabled = true
        mainView.addGestureRecognizer(tapGesture)
     }
    
    @objc func backView(tapGesture:UITapGestureRecognizer){
        self.dismiss(animated: true, completion: nil)
    }
    
    func changeLanguage(){
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.10) {
            self.dismiss(animated: true, completion: nil)
            self.currencyDelegate?.updateLanguage()
        }
    }
    
    
    private func _setUpLanguageListUI() {
        if self.isChangeLanguage == true {
            self.tableViewHeight.constant = CGFloat((languageList.count) * 45) + Utils.unsafeBottomHeight
        } else {
            self.tableViewHeight.constant = CGFloat((currencyList.count) * 45) + Utils.unsafeBottomHeight
        }
        self.currencyListTable.reloadData()
    }
    
    private func _setupCurrencyListUi() {
        self.currencyListTable.reloadData()
        self.tableViewHeight.constant = CGFloat((currencyList.count) * 45) + Utils.unsafeBottomHeight
    }
    //viewModel.getCurrencyList?.currencies
    //viewModel.getLanguageLabelsList
    
 
}

//MARK:- Tableview Methods

extension GetCurrencyViewController : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if isChangeLanguage == true {
            return languageList.count
        } else {
            return currencyList.count
        }
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "currencyCell", for: indexPath) as! currencyCell
        cell.selectionStyle = .none
        if isChangeLanguage == false {
            let currencyData = currencyList[indexPath.row]
            cell.currencyCodeLbl.text = currencyData.currency_code
            
            if UserDeafultData.currencyCode == nil {
                if currencyData.isDefault == "1" {
                    cell.radioImage.image = UIImage(named: "radio_click")
                    cell.radioImage.tintColor = .radioSelect
                } else {
                    cell.radioImage.image = UIImage(named: "radio_unclick")
                    cell.radioImage.tintColor = .radioUnSelect
                }
            } else {
                if UserDeafultData.currencyCode ?? "0" == currencyData.currency_id {
                    cell.radioImage.image = UIImage(named: "radio_click")
                    cell.radioImage.tintColor = .radioSelect
                }else {
                    cell.radioImage.image = UIImage(named: "radio_unclick")
                    cell.radioImage.tintColor = .radioUnSelect
                }
            }
         } else {
            let languageData = languageList[indexPath.row]
            cell.currencyCodeLbl.text = languageData.language_name
            if UserDeafultData.languageId == nil {
              
                if languageList[indexPath.row].isSiteDefaultLang == "1" {
                    cell.radioImage.image = UIImage(named: "radio_click")
                    cell.radioImage.tintColor = .radioSelect
                } else {
                   cell.radioImage.image = UIImage(named: "radio_unclick")
                    cell.radioImage.tintColor = .radioUnSelect
                }
            } else {
                if UserDeafultData.languageId == languageData.language_id {
                   cell.radioImage.image = UIImage(named: "radio_click")
                    cell.radioImage.tintColor = .radioSelect
                } else {
                   cell.radioImage.image = UIImage(named: "radio_unclick")
                    cell.radioImage.tintColor = .radioUnSelect
                }
            }
        }
       
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 45
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isChangeLanguage == false {
            UserDeafultData.currencyCode = currencyList[indexPath.row].currency_id
            self.dismiss(animated: true) {
                self.currencyDelegate?.showCurrencyChangeMessage(self)
            }
        } else {
            if UserDeafultData.currentLanguage?.language_code == self.languageList[indexPath.row].language_code {
                return
            }
            Utils.showLoading(forTargetVC: self)
            let fileName = UserDeafultData.localiseFileName
            let lanugageID = UserDeafultData.languageId
                 let languageId = self.languageList[indexPath.row].language_id
                 LocalizableManager.shared.syncLocaliseData(withLanguageID: languageId) { (isSuccess) in
                    if isSuccess {
                        UserDeafultData.localiseFileName = self.languageList[indexPath.row].language_code
                        UserDeafultData.languageId = self.languageList[indexPath.row].language_id
                        UserDeafultData.currentLanguage = self.languageList[indexPath.row]
                        guard let semantic = UserDeafultData.currentLanguage?.language_layout_direction.semantic else {
                            return
                        }
                        let langaugeCode: LocalLanguage = semantic == .forceRightToLeft ? .arabic : .english
                        DispatchQueue.main.async {
                            LocalLanguage.language = langaugeCode
                            Utils.hideLoading(forTargetVC: self)
                            self.changeLanguage()
                            //UIControl().sendAction(#selector(URLSessionTask.suspend), to: UIApplication.shared, for: nil)
                           // exit(0)
                        }
//                        LanguageManager.shared.setLaguage(UserDeafultData.currentLanguage)
                    } else {
                        UserDeafultData.languageId = lanugageID
                        UserDeafultData.localiseFileName = fileName
                    }
                }
            
           }
        
     }
}


extension GetCurrencyViewController {
    
    func currencyListAPI(){
        viewModel.getCurrency{ (success, message, error) in
            if error == nil {
                if success{
                    
                } else {
                }
            } else {
                if error?.code == -1009{
                } }
        }
    }
    
    func languageListAPI(){
        viewModel.getAllLanguage{ (success, message, error) in
            if error == nil {
                if success{
                   
                } else {
                }
            } else {
                if error?.code == -1009{
                } }
        }
    }
    
    
    
    
}
