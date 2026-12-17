# iOS-map-app
# Beacon

Beacon is an iOS app I built for a course project. It helps you find restaurants, cafés, and hotels nearby without having to switch between a map and a separate list.

## What I built

- A map and list view for exploring nearby places.
- Category filters for restaurants, cafés, and hotels.
- A Geoapify integration to fetch places, and a button to centre the map on your location.

I built the interface in SwiftUI and used MapKit for the map. The project also includes SwiftData models for saved places.

## Run locally

1. Open `BeaconExam-kopi.xcodeproj` in Xcode on a Mac.
2. Choose a simulator or device running iOS 18.5 or later.
3. To fetch live places, add your own Geoapify API key **locally** in `BeaconExam/Views/UtforskView.swift`. The key is intentionally blank in this repository. Do not commit it.
4. Press Run.
