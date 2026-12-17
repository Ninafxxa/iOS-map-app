//
//  UserLocation.swift
//  BeaconExam
//
//  Created by Nina Fatahi on 04/11/2025.
//

import SwiftUI
import Foundation
import CoreLocation

class UserLocation: NSObject, ObservableObject, CLLocationManagerDelegate {
    
    
    @Published var location: CLLocation?
    @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined
    @Published var locationString = "Ingen Lokasjon"
    
    private let locationManager = CLLocationManager()
    
    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
    }
    
    func requestLocation() {
        locationManager.requestWhenInUseAuthorization()
    }
     
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        if let first = locations.first {
            self.location = first
            let latitude = String(format: "%.4f", first.coordinate.latitude)
            let longitude = String(format: "%.4f", first.coordinate.longitude)
            self.locationString = "Lat: \(latitude), Long: \(longitude)"
            
        }
    }
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        self.authorizationStatus = status
        
        if status == .authorizedWhenInUse || status == .authorizedAlways {
            locationManager
                .startUpdatingLocation()
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        self.locationString = "Feil: \(error.localizedDescription)"
    }
}

