//
//  AddressSearchVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/26/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Alamofire

//MARK:- Store Location Array
struct LocationModel {
    var id : String!
    var name : String!
}

//MARK:- Protocol Delegate Method
protocol selectLocationDelegate {
    func selectLocation(id : String,name : String,ispickStateData : Bool)
}

class AddressSearchVC: BaseVC {
    //MARK:- IBOutlets
    @IBOutlet weak var locationTblView: UITableView!
    
    //MARK:- Variables
    var LocationArr = [LocationModel]()
    var filetrstateArr =  [LocationModel]()
    var countryFilterArr = [LocationData]()
    var isSearchCountry = false
    var isSearchsState = false
    var countryID = ""
    var delegate : selectLocationDelegate?
    
    lazy private var viewModel = { return UserVM() }()
    
    lazy private var addressSearchManager = { return YKAddressSearchManager() }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
          setupUI()
       if isSearchCountry == true{
           countryListApi()
        }
       else{
         stateListApi()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.view.setNeedsLayout() // force update layout
        navigationController?.view.layoutIfNeeded() // to fix height of the navigation bar
    }
    
    func setupUI(){
        let searchBar = UISearchBar()
        searchBar.sizeToFit()
        if isSearchCountry == true {
          searchBar.placeholder = "app_search".localized
        }
        else{
           searchBar.placeholder = "app_search".localized
        }
        searchBar.delegate = self
        self.navigationItem.titleView = searchBar
        let textFieldInsideUISearchBar = searchBar.value(forKey: "searchField") as? UITextField
        textFieldInsideUISearchBar?.backgroundColor = UIColor.white
        textFieldInsideUISearchBar?.textColor = UIColor.black
        textFieldInsideUISearchBar?.font = textFieldInsideUISearchBar?.font?.withSize(13)
        
    }
    
}


//MARK:- Tableview Methods

extension AddressSearchVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        //
        if isSearchCountry == true {
            return countryFilterArr.count
        }
        else{
            return filetrstateArr.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! locationCell
        cell.selectionStyle = .none
        if isSearchCountry == true {
            cell.locationLblTxt.text! = countryFilterArr[indexPath.row].name
        }
        else{
            cell.locationLblTxt.text! = filetrstateArr[indexPath.row].name
        }
        return cell
     }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 45
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isSearchCountry == true {
            self.delegate?.selectLocation(id: countryFilterArr[indexPath.row].id, name: countryFilterArr[indexPath.row].name, ispickStateData: false)
        }
        else{
            self.delegate?.selectLocation(id:filetrstateArr[indexPath.row].id, name: filetrstateArr[indexPath.row].name, ispickStateData: true)
        }
        self.navigationController?.popViewController(animated: true)
        
    }
}

extension AddressSearchVC: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        print(searchText)
        if isSearchCountry == true {
            guard let text = searchText.emptyIsNIL else {
                //self.searchedCountries = self.allCountries
                countryFilterArr = addressSearchManager.CountryDataArr
                locationTblView.reloadData()
                return
            }
            self.countryFilterArr = addressSearchManager.CountryDataArr.filter( { $0.name.lowercased().range(of: text.lowercased()) != nil } ).compactMap({$0})
            locationTblView.reloadData()
        }
        else{
            guard let text = searchText.emptyIsNIL else {
                filetrstateArr = LocationArr
                locationTblView.reloadData()
                return
            }
            self.filetrstateArr = LocationArr.filter( { $0.name.lowercased().range(of: text.lowercased()) != nil } ).compactMap({$0})
            locationTblView.reloadData()
        }
    }
    
}



//MARK:- API Method

extension AddressSearchVC {
    func countryListApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.CountryDataArr.removeAll()
        addressSearchManager.getCountries{ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.countryFilterArr = self.viewModel.CountryDataArr
                    self.locationTblView.reloadData()
                }else{
                    
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
        
    }

    func stateListApi(){
        LocationArr.removeAll()
        let url = BASE_API_URL.appending("home/states/")
        let urlString: String = url + countryID
        var headerDict: HTTPHeaders = []
        headerDict =  ["X-USER-TYPE" : "1","X-TOKEN": UserDeafultData.loginToken ?? "","X-LANGUAGE-ID" : UserDeafultData.languageId ?? "","X-CURRENCY-ID" : UserDeafultData.currencyCode ?? "","X-TEMP-USER-ID" : UserDeafultData.tempUserId ?? "","X-APP-SESSION-ID":UserDeafultData.appSessionToken ?? ""]
        //  let urlString: String = "http://predemo.yokartv8.4livedemo.com/app-api/2.0/home/states/" + countryID
        AF.request(urlString, method: .get, encoding: JSONEncoding.default,headers : headerDict)
            .responseJSON { response in
                debugPrint(response)
                switch response.result {
                case .success(let value):
                    if let userData = value as? NSDictionary {
                        if let statesArr = userData["states"] as? [NSDictionary]{
                            for state in statesArr {
                                let id = state[APIKeys.kid] as? String ?? ""
                                let name = state[APIKeys.kname] as? String ?? ""
                                self.LocationArr.append(LocationModel.init(id: id, name: name))
                                self.filetrstateArr = self.LocationArr
                            }
                            self.locationTblView.reloadData()
                        }  }
                case .failure(let error):
                    print(error)
                }
            }
    }
}





    

