//
//  LocationManger.swift
//  YoKartBuyer
//
//  Created by Mac on 6/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import CoreLocation
import UIKit
import GooglePlaces
import GoogleMaps

protocol locationsDelegate {
    func locationError (errorNumber : Int ,ErrorDiscription: String)
    func updatedLocation(userCurrentLocation : CLLocationCoordinate2D ,userStartLocation :  CLLocationCoordinate2D)
}


var GlobalCurrentLatLong = CLLocationCoordinate2D.init(latitude: 0.0, longitude: 0.0)

class Getlocation : NSObject{
    public static let shared = Getlocation()
    
    fileprivate var locationManager = CLLocationManager()
    fileprivate var userCurrentLocation : CLLocationCoordinate2D?
    fileprivate var userStartLocation : CLLocationCoordinate2D?
    fileprivate var isLocationUpdatedFirstTime = false
    var delagate : locationsDelegate?
    var clsre: ((CLLocationCoordinate2D?) -> Void)? = nil
    var getAddressHandler:((_ address:String?)->Void)?
    private override init () {
        super.init()
        if UserDeafultData.isGeoLocationEnable == "1" {
            locationManager.delegate = self
            locationManager.requestAlwaysAuthorization()
            locationManager.startUpdatingLocation()
            locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
            locationManager.startUpdatingLocation()
        }
        
    }
    
    func openSetting(){
        if #available(iOS 10.0, *){
            guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
                return
            }
            if UIApplication.shared.canOpenURL(settingsUrl) {
                UIApplication.shared.open(settingsUrl, completionHandler: { (success) in
                    print("Settings opened: \(success)") // Prints true
              })
            }
        }
        
    }
    
    func updateLocation(){
        locationManager.startUpdatingLocation()
        if locationManager.authorizationStatus == .denied{
            self.openSetting()
        }
    }

    func stopUpdateLocations(){
        locationManager.stopUpdatingLocation()
    }
}

//MARK:- Location manager delegates
extension Getlocation : CLLocationManagerDelegate{
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        let authorizationStatus = manager.authorizationStatus
        if authorizationStatus == .denied || authorizationStatus == .restricted {
            locationManager.stopUpdatingLocation()
            UserDeafultData.geoLocationData = nil
            delagate?.locationError(errorNumber: 1, ErrorDiscription: "Location Services are disabled.")
        }
        else if authorizationStatus == .notDetermined{
            locationManager.requestAlwaysAuthorization()
        }
        else if authorizationStatus == .authorizedAlways{
            locationManager.startUpdatingLocation()
        }
    }
    
   
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        userStartLocation = (locations.last?.coordinate)!
        GlobalCurrentLatLong = (locations.last?.coordinate)!
           if !isLocationUpdatedFirstTime{
            isLocationUpdatedFirstTime = true
            userCurrentLocation = (manager.location?.coordinate)!
        }
        clsre?(userCurrentLocation)
        delagate?.updatedLocation(userCurrentLocation: userCurrentLocation!, userStartLocation: userStartLocation!)
        Getlocation.getReverseGeocodeAddress(lat: userCurrentLocation?.latitude ?? 0.0, long: userCurrentLocation?.longitude ?? 0.0) { returnAddress in
            print(returnAddress)
            self.getAddressHandler?(returnAddress)
        }
    }
    
}

//MARK:- GeoCoding

extension Getlocation {
    static func getReverseGeocodeAddress(lat: CLLocationDegrees,long: CLLocationDegrees,updateDefaultLocation:Bool? = true, currentAdd : @escaping( _ returnAddress :String)->Void){

        let geocoder = GMSGeocoder()
        let coordinate = CLLocationCoordinate2D(latitude: lat, longitude: long)
        var currentAddress = String()

        geocoder.reverseGeocodeCoordinate(coordinate) { response , error in
            if let address = response?.firstResult() {
                let lines = address.lines! as [String]
                currentAddress = lines.joined(separator: "n")
                let country = address.country
                let Code =  IsoCountryCodes.searchByName(country ?? "India")
                let addressData = GeoLocationDataModel(geoLat: lat.toString, geoLong: long.toString, geoZipCode: address.postalCode, geoCountryCode: Code?.alpha2, geoAddress: currentAddress)
                if updateDefaultLocation == true {
                    UserDeafultData.geoLocationData = addressData
                }
                currentAdd(currentAddress)
            }
        }
    }
 }
