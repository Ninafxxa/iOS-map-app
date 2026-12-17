//
//  Models.swift
//  BeaconExam
//
//  Created by student 84 on 24/10/2025.
//

import Foundation
import SwiftData
import CoreLocation

// api into UI
struct Place: Decodable, Identifiable {
    let id: String
    let name: String
    let address: String
    let latitude: Double
    let longitude: Double
    
  
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

}

@Model
class FavoritedPlaces {
    var id: String
    var name: String
    var address: String
    var latitude: Double
    var longitude: Double
    
    
    init(id: String, name: String, address: String, latitude: Double, longitude: Double) {
        self.id = id
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
    }
}
@Model
    class PlaceScore {
        var placeId: String
        var value: Int // husk 1-5
        var createdAt: Date
        
        init(placeId: String, value: Int, createdAt: Date) {
            self.placeId = placeId
            self.value = value
            self.createdAt = createdAt
        }
    }
