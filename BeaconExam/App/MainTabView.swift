//
//  MainTabView.swift
//  BeaconExam
//
//  Created by Student 84 on 24/10/2025.
//


// kanskje implementere overskriften her??

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            UtforskView()
                .tabItem {
                    Image(systemName: "map")
                    Text("Utforsk")
                }
            
            MineStederView()
                .tabItem {
                    Image(systemName: "star")
                    Text("Mine steder")
                }
            
        }
    }
}
/*
import MapKit

struct PlaceOfInterest: Hashable {
    let name: String
    let latitude: CLLocationDegrees
    let longitude: CLLocationDegrees
    
    var coordinate: CLLocationCoordinate2D {
       return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}


struct MainTabView: View {
    
    //Oslo S som default posisjon på kartet
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 59.911, longitude: 10.7503),
            span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
        )
    )
    
    
    @State private var isShowingSheet = false
    @State private var selectedPOI: PlaceOfInterest?
    
    @State private var selectedCategory: String = ""
    let categories = ["Resturanter", "Kafeer", "Hoteller"]
    
    // kart/liste
    @State private var isListMode = false
    
    //bytter ut denne med API etterpå
    @State private var locations: [PlaceOfInterest] = [
        PlaceOfInterest(name: "Oslo S", latitude: 59.911, longitude: 10.7503),
        PlaceOfInterest(name: "OperaHuset", latitude: 59.9075, longitude: 10.7539)
    ]
    
    
    var body: some View {
        ZStack {
            Map(position: $position) {
                ForEach(locations, id: \.self) { poi in
                    Annotation(poi.name, coordinate: poi.coordinate) {
                        Button{
                            selectedPOI = poi
                            isShowingSheet = true
                        } label: {
                            ZStack{
                                Circle()
                                    .fill(.orange)
                                    .frame(width: 40, height: 40)
                                Image(systemName: "mappin")
                                    .foregroundStyle(.white)
                            }
                        }
                    }
                }
            }
            VStack {
                HStack(spacing: 8) {
                    Picker("Katergori", selection: $selectedCategory) {
                        ForEach(categories, id: \.self) { category in Text(category)
                        }
                    }
                    .pickerStyle(.segmented)
                    Button("Hent") {
                        //TODO: Api kall
                    }
                    .buttonStyle(.borderedProminent)
            
                }
                .padding(.horizontal)
                .padding(.top, 10)
                
                Spacer()
                
                HStack{
                    Spacer()
                    Button{
                        position = .region(
                            MKCoordinateRegion(
                                center: CLLocationCoordinate2D(latitude: 59.911, longitude: 10.7503),
                                span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
                            )
                        )
                    } label: {
                        ZStack{
                            Circle()
                                .fill(.orange)
                                .frame(width: 50, height: 40)
                            Image(systemName: "location")
                                .foregroundStyle(.white)
                        }
                    }
                    .padding(.bottom, 25)
                    .padding(.trailing, 20)
                }
            }
        }
        .navigationTitle("Utforsk")
        .sheet(isPresented: $isShowingSheet) {
            if let POI = selectedPOI {
                VStack(spacing: 8) {
                    Text(POI.name)
                        .font(.headline)
                    Text("\(POI.coordinate.latitude), \(POI.coordinate.longitude)")
                }
                .padding()
            } else {
                Text("Fant ikke stedet")
                    .padding()
            }
        }
    }
}
        */
#Preview {
    MainTabView()
        }
