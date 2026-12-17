//
//  PlacesAPI.swift
//  BeaconExam
//
//  Created by student 84 on 24/10/2025.
//



import Foundation
import CoreLocation

func getPlaces(apiKey: String, center: CLLocationCoordinate2D, categoryText: String, limit: Int = 10)
async throws -> [Place]{
    
    let category: String
    if categoryText == "Kafeer" {
        category = "catering.cafe"
    } else if categoryText == "Hoteller" {
        category = "accommodation.hotel"
    } else {
        category = "catering.restaurant"
    }
    
    let url = URL(string: "https://api.geoapify.com/v2/places" + "?categories=\(category)" +  "&filter=circle:\(center.longitude),\(center.latitude),5000" + "&limit=\(limit)" + "&apiKey=b4f28c59469b4c569e87222994001eb2"
    )!
    

    do{
        let (data, response) = try await URLSession.shared.data(from: url)
        
        if let http = response as? HTTPURLResponse, http.statusCode == 200 {
            
            struct Root: Decodable {
                let features: [Feature]
            }
            
            struct Feature: Decodable {
                let properties: Properties
                let geometry: Geometry
            }
            
            struct Properties: Decodable {
                let placeId: String?
                let name: String?
                let formatted: String?
            }
            
            struct Geometry: Decodable {
                let coordinates: [Double]
            }
            
            let decoded = try JSONDecoder().decode(Root.self, from: data)
            
            var result = [Place]()
            for feature in decoded.features {
                if feature.geometry.coordinates.count == 2 {
                    if let name = feature.properties.name {
                        let longitude = Double(feature.geometry.coordinates[0])
                        let latitude = Double(feature.geometry.coordinates[1])
                        let id = feature.properties.placeId ?? UUID().uuidString
                        let address = feature.properties.formatted ?? "Fant ikke adresse"
                        
                        result.append(Place(id: id, name: name, address: address, latitude: latitude, longitude: longitude)
                                )
                        }
                    }
                }
            return result
        } else {
            throw URLError(.badServerResponse)
            }
        } catch {
    throw error
    }
}



