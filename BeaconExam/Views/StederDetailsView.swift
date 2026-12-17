//
//  StederDetailsView.swift
//  BeaconExam
//
//  Created by Nina Fatahi on 06/11/2025.
//

// valgt å bruke rammeverk MKPlacemark og MKMapItem for å kunne få opp stedene i apple maps (stanard IOS)
// tok også inspo fra animasjonsDemo fra forelesning

/*import SwiftUI
import MapKit

struct StederDetailsView: View {
    let place: Place
    let categoryText: String // resturant, kafee og hotell :)
    
    var body: some View {
        VStack(spacing: 20) {
            
           EmojiAnimationView(categoryText: categoryText)
            
            Text(place.name)
                .font(.headline)
            
            if !place.address.isEmpty {
                Text(place.address)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Text("Koordinater:")
                .font(.subheadline)
            Text("Latitude: /(String(format: "%.5f", place.latitude))")
            Text("Longitude: /(String(format: "%.5f", place.longitude))")
            
            Spacer()
                 
                 Button("åpne i maps") {
                let coordinate = CLLocationCoordinate2D(
                    latitude: place.latitude,
                    longitude: place.longitude)
                let placemark = MKPlacemark(coordinate: coordinate)
                let item = MKMapItem(placemark: placemark)
                    item.name = place.name
                    item.openInMaps()
                 } label: {
                     HStack {
                         Image(systemName: "map")
                         Text("åpne i Apple maps")
                     }
                 }
                 .buttonStyle(.borderedProminent)
            }
        .padding()
    }
}
*/
