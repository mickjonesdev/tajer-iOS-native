//
//  LocationSearchVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import GoogleMaps
import GooglePlaces
import GoogleMaps


//MARK:- Protocol Delegate

protocol UpdateUserLocationDelegate: AnyObject {
    func updateUserLocation(_class: LocationSearchVC)
    func updateAddress(selectedAddress: String, coordinates: CLLocationCoordinate2D)
}

extension UpdateUserLocationDelegate {
    func updateAddress(selectedAddress: String, coordinates: CLLocationCoordinate2D) {
        print("\(selectedAddress)--\(coordinates)")
    }
}

class LocationSearchVC: UIViewController {
    
    //MARK:- IBOutlets
    @IBOutlet weak var CurrentLocationView: MSBView!
    @IBOutlet weak var detectLocationLbl: UILabel!
    @IBOutlet weak var locationTblView: UITableView!
    @IBOutlet weak var searchLocationBar: UISearchBar!
    @IBOutlet weak var usingGpsLbl: UILabel!
    @IBOutlet weak var addressListTblView: UITableView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- Variables
    var searchPlacesPrediction = [GMSAutocompletePrediction]()
    var placesClient : GMSPlacesClient?
    var seacrhedPlaceCoordiante = CLLocationCoordinate2D()
    var delegate: UpdateUserLocationDelegate?
    var isComingFromMapView: Bool = false
    var backHandler:(()->Void)?
    private lazy var viewModel: AddressViewModel = { [unowned self] in
        return AddressViewModel(withDelegate: self)
        }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        fetchAddressList()
        _setupUI()
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(true)
        if isComingFromMapView {
            self.navigationController?.navigationBar.isHidden = true
            self.navigationController?.setNavigationBarHidden(true, animated: true)
        }
    }
    
    func fetchAddressList() {
        if UserDeafultData.loginToken != nil || !isComingFromMapView {
            addressListTblView.isHidden = false
            viewModel.fetchAddressList()
        } else {
            addressListTblView.isHidden = true
        }
    }
    
    func showAddressList(isTableViewHidden: Bool) {
        if UserDeafultData.loginToken != nil || !isComingFromMapView {
            if viewModel.addressListingCellVMs.count > 0 {
                addressListTblView.isHidden = isTableViewHidden
            } else {
                addressListTblView.isHidden = true
            }
        } else {
            addressListTblView.isHidden = true
        }
    }
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_search_location")
    }
    
    
    private func _setupUI() {
//        navigationItem.title = "app_search_location".localized
//        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
//        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
//        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
//        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.setupHeaderView()
        placesClient = GMSPlacesClient.shared()
        detectLocationLbl.text = "app_current_location".localized
        detectLocationLbl.font = UIFont.appFont(DefaultFont.NunitoSansBold, size: 15.0)
        usingGpsLbl.attributedText = "app_using_gps".localized.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)!, range: nil)
        addressListTblView.backgroundColor = .lightGrayColor//.appBaggroundColor
        locationTblView.isHidden = true
        let textFieldInsideUISearchBar = searchLocationBar.value(forKey: "searchField") as? UITextField
        textFieldInsideUISearchBar?.placeholder = "app_search_for_area_landmark_locality".localized
        searchLocationBar.delegate = self
        textFieldInsideUISearchBar?.backgroundColor = .white
        textFieldInsideUISearchBar?.textColor = UIColor.black
        textFieldInsideUISearchBar?.font = textFieldInsideUISearchBar?.font?.withSize(14)
        addressListTblView.register(UINib(nibName: "OrderReviewAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderReviewAddressTableViewCell")
        
    }
    
    //MARK:- Button Actions:
  @IBAction func detectCurrentLocationBtn(_ sender: Any) {
      Getlocation.shared.updateLocation()
      Getlocation.shared.getAddressHandler = { [unowned self] address in
          self.backHandler?()
          self.navigationController?.popViewController(animated: true)
      }
    }
  }

  //MARK:- SearchBar Delegate Methods

  extension LocationSearchVC: UISearchBarDelegate {
  func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
      if searchText.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines) == ""  {
          self.locationTblView.isHidden = true
          self.showAddressList(isTableViewHidden: false)
          self.CurrentLocationView.isHidden = false
          return
      } else {
            CurrentLocationView.isHidden = true
            locationTblView.isHidden = false
            self.showAddressList(isTableViewHidden: true)
            placesClient?.findAutocompletePredictions(fromQuery: searchText, filter: nil, sessionToken: nil, callback: { (results, erorr) in
              self.searchPlacesPrediction.removeAll()
              if results == nil {
                  return
               } else {
                 for resultData in results!{
                   self.searchPlacesPrediction.append(resultData)
                 }
                 self.locationTblView.reloadData()
              }})
        } }
    
  func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
        searchBar.text = ""
        self.showAddressList(isTableViewHidden: false)
        self.CurrentLocationView.isHidden = false
        self.locationTblView.isHidden = true
    }
 }

//MARK:- Tableview Delegate Methods //OrderReviewAddressTableViewCell

extension LocationSearchVC : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == addressListTblView {
            return UITableView.automaticDimension
        } else {
            return 45
        }
       
    }
    
}

//MARK:- Tableview Data Source Method

extension LocationSearchVC : UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == addressListTblView {
            return viewModel.addressListingCellVMs.count
        } else {
            return searchPlacesPrediction.count
        }
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == addressListTblView {
            let addressCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewAddressTableViewCell", for: indexPath) as! OrderReviewAddressTableViewCell
            let address = viewModel.addressListingCellVMs[indexPath.row]
            addressCell.searchAddressView(addressVm: address)
            addressCell.contentView.backgroundColor = .lightGrayColor//.appBaggroundColor
            addressCell.selectionStyle = .none
            return addressCell
        } else {
           let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
            cell.selectionStyle = .none
            if indexPath.row == 0 {
                cell.separatorInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: .greatestFiniteMagnitude)
            }
            cell.textLabel?.font = .systemFont(ofSize: 15)
            cell.textLabel?.text = self.searchPlacesPrediction[indexPath.row].attributedFullText.string
            cell.textLabel?.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 13.0)
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if tableView == addressListTblView {
            Utils.showLoading(forTargetVC: self)
            let address = viewModel.addressListingCellVMs[indexPath.row]
            convertAddressTolatLong(address: address.address?.addr_address1 ?? "", addressCellVm: address)
        } else {
            self.locationTblView.isHidden = true
            self.convertAddresstoLatLong(index: indexPath.row)
        }
    }
}

//MARK:- Search Place Api Convert Address to Lat Long

extension LocationSearchVC {
    
    func convertAddresstoLatLong(index : Int) {
        if searchPlacesPrediction.count > 0 {
            let placeId = searchPlacesPrediction[index].placeID
            placesClient?.lookUpPlaceID(placeId, callback: { (place, error) in
                if let coordinate = place?.coordinate {
                    self.seacrhedPlaceCoordiante = coordinate
                    self.callGeoAddress(lat: coordinate.latitude, long: coordinate.longitude)
                }
            })
            placesClient?.lookUpPlaceID(placeId, callback: { (place, error) in
                if let coordinate = place?.coordinate {
                    self.seacrhedPlaceCoordiante = coordinate
                }
            })
        }
        self.locationTblView.isHidden = true
        self.view.endEditing(true)
        
    }
    
    
    func callGeoAddress(lat : CLLocationDegrees,long: CLLocationDegrees) {
        if !isComingFromMapView {
            Getlocation.getReverseGeocodeAddress(lat: lat, long: long) { (string) in
                 self.locationTblView.isHidden = true
                 self.CurrentLocationView.isHidden = false
                self.delegate?.updateUserLocation(_class: self)
                self.navigationController?.popViewController(animated: true)
            }
        } else {
            Getlocation.getReverseGeocodeAddress(lat: lat, long: long) { (string) in
                 self.locationTblView.isHidden = true
                 self.CurrentLocationView.isHidden = false
                self.delegate?.updateAddress(selectedAddress: string, coordinates: self.seacrhedPlaceCoordiante)
                self.navigationController?.popViewController(animated: true)
            }
        }
     }
    
    
    func convertAddressTolatLong(address: String, addressCellVm: AddressCellVM) {
        let geoCoder = CLGeocoder()
        geoCoder.geocodeAddressString(address) { (placemarks, error) in
            Utils.hideLoading(forTargetVC: self)
            guard let placemarks = placemarks,
                let location = placemarks.first?.location
                else {
                    self.showToast(withMessage: "app_location_not_found".localized)
                    return
            }
            let cordinates = location.coordinate
            let addressVm = addressCellVm.address
            let Code =  IsoCountryCodes.searchByName(addressVm?.country_name ?? "India")
            
            var addressTxt: String = ""
            
            if let address1 =  addressCellVm.address?.addr_address1?.emptyIsNIL {
                addressTxt += address1 + ","
            }
            if let address2 =  addressCellVm.address?.addr_address2?.emptyIsNIL {
                addressTxt += address2 + ","
            }
            if let city =  addressCellVm.address?.addr_city, let state = addressCellVm.address?.state_name, let country = addressCellVm.address?.country_name {
                addressTxt += city + "," + state + "," + country + ","
            }
            if let zip =  addressCellVm.address?.addr_zip {
                addressTxt += zip
            }
            let addressData = GeoLocationDataModel(geoLat: cordinates.latitude.toString, geoLong: cordinates.longitude.toString, geoZipCode: addressVm?.addr_zip, geoCountryCode: Code?.alpha2, geoAddress: addressTxt)
            UserDeafultData.geoLocationData = addressData
            self.delegate?.updateUserLocation(_class: self)
            self.navigationController?.popViewController(animated: true)
        }
    }
 }                                    
  
//MARK:- Address Delegate Methods

extension LocationSearchVC: AddressListingViewModelDelegate {
    func addressListing(_viewModel: AddressViewModel, didFetchAddressSuccessfully message: String?, indexPaths: [IndexPath]) {
        Utils.hideLoading()
        self.addressListTblView.reloadData()
    }
    func addressListing(_viewModel: AddressViewModel, didGetErrorWhileSetDefault error: YKApiError){
        Utils.hideLoading()
    }
    func addressListing(_viewModel: AddressViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
    }
    
    func addressListing(_viewModel: AddressViewModel, didSetDeafultAddressSuccessfully message: String?, indexPaths: IndexPath) {
        print("")
    }
    
    func addressListing(_viewModel: AddressViewModel, didSetShippingAddressSuccessfully message: String?, indexPaths: IndexPath) {
        print("")
    }
    
    func deleteAddress(_viewModel: AddressViewModel, removeAddressSuccessfully message: String, indexPaths: IndexPath) {
        print("")
    }
    
    func productListingDidRefreshed() {
        self.addressListTblView.reloadData()
        Utils.hideLoading()
    }
    
    
}
extension LocationSearchVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.backHandler?()
        self.navigationController?.popViewController(animated: true)
    }
}
