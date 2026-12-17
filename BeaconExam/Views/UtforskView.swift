//
//  UtforskView.swift
//  BeaconExam
//
//  Created by Student 84 on 24/10/2025.
//

// oppgave 1-3, kart og liste toggle
// hente info fra geopify
// appstorage for sentrum
// sheet for mer detaljer

import SwiftUI
import MapKit


struct UtforskView: View {
    
    @AppStorage("lastLatitude") private var lastLatitude = 59.9111
    @AppStorage("lastLongitude") private var lastLongitude = 10.7503
    
    @State private var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 59.9111, longitude: 10.7503),
            span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
            )
        )
    
    
    @State private var isListMode = false
    @State private var isLoading = false
    
    @State private var errorMessage: String?
    
    @State private var selectedCategory = "Resturanter"
    let categories = ["Resturanter", "Kafeer", "Hoteller"]
    
    @State private var places = [Place]()
    @State private var selectedPlace: Place?
    
    @StateObject private var userLocation = UserLocation()
    
    let apiKey = ""
    
    var body: some View {
        NavigationStack {
            // kategori og hent
            VStack {
                HStack(spacing: 8) {
                    Picker("Kategori", selection: $selectedCategory) {
                        ForEach(self.categories, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    
                    Button("Hent") {
                        Task { await getPlacesFromApi() }
                    }
                    .buttonStyle(.bordered)
                    .foregroundStyle(.orange)
                    
                    Button("Finn min lokasjon") {
                        userLocation.requestLocation()
                    }
                    .buttonStyle(.bordered)
                    
                } // slutt på HStack
                .padding(.horizontal)
                .padding(.top, 15)
                
                // slutt på toppbar
                
                if isLoading {
                    ProgressView("loading..")
                } else if let errorMessage = errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                } else {
                    if isListMode {
                        List(places, id: \.id) {
                            place in
                            VStack(alignment: .leading) {
                                Text(place.name)
                                    .font(.headline)
                                Text(place.address)
                                    .foregroundStyle(.secondary)
                            }
                        } // slutt List
                    } else {
                        ZStack {
                            Map(position: $position) {
                                Annotation("Dette er deg", coordinate: CLLocationCoordinate2D(latitude: lastLatitude, longitude: lastLongitude))
                                {
                                    
                                    ZStack {
                                        Circle()
                                            .fill(.orange.opacity(0.2))
                                            .frame(width: 35, height: 35)
                                        Image(systemName: "mappin.circle.fill")
                                            .font(.title2)
                                            .foregroundStyle(.black)
                                    } // slutt ZStack
                                } // slutt annotation senter
                                
                                ForEach(places, id: \.id) { place in
                                    Annotation(place.name,
                                               coordinate: CLLocationCoordinate2D(
                                                latitude: place.latitude, longitude: place.longitude))
                                    {
                                        ZStack {
                                            Circle()
                                                .fill(.orange)
                                                .frame(width: 40, height: 40)
                                            Image(systemName: "star.fill")
                                                .foregroundStyle(.black)
                                        }
                                    }
                                } // slutt annotation places
                            }
                            
                            VStack {
                                Spacer()
                                HStack {
                                    Spacer()
                                    //tilbake til siste lokasjon
                                    Button{ position = .region(
                                        MKCoordinateRegion(
                                            center: CLLocationCoordinate2D(
                                                latitude: self.lastLatitude,
                                                longitude: self.lastLongitude),
                                            span: MKCoordinateSpan(
                                                latitudeDelta: 0.02,
                                                longitudeDelta: 0.02)
                                            )
                                        )
                                    } label: {
                                        ZStack {
                                            Circle()
                                                .fill(.orange)
                                                .frame(width: 44, height: 44)
                                            Image(systemName: "location.fill")
                                                .foregroundStyle(.black)
                                        }
                                    }
                                    .padding(.bottom, 25)
                                    .padding(.trailing, 16)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("utforsk")
            .toolbar{
                Button(isListMode ? "kart" : "mer info") {
                    isListMode.toggle()
                }
            }
        }
        //når lokasjonen oppdateres så flytter sentrum og lagrer i appstorage
        .onChange(of: userLocation.location) { newValue in
            if let location = newValue {
                let latitude = location.coordinate.latitude
                let longitude = location.coordinate.longitude
                
                position = .region(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(latitude: latitude, longitude: longitude),
                        span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
                    )
                )
               
                lastLatitude = latitude
                lastLongitude  = longitude
            }
        }
    }
        
        // henter steder fra api
    func getPlacesFromApi() async {
        self.isLoading = true
        self.errorMessage = nil
        
        let center = CLLocationCoordinate2D(latitude: lastLatitude, longitude: lastLongitude)
        
        do {
            let gotPlace = try await getPlaces(apiKey: apiKey, center: center, categoryText: selectedCategory, limit: 10)
            places = gotPlace
            isLoading = false
            
            lastLatitude = center.latitude
            lastLongitude = center.longitude
        } catch {
            errorMessage = "uhoh noe gikk alt: \(error.localizedDescription)"
            isLoading = false
        }
    }
}
        #Preview {
            UtforskView()
        }
