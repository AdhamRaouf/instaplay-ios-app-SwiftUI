//
//  SetLocationView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 13/01/2026.
//

import SwiftUI
import Foundation
import CoreLocation
import Combine
import MapKit


struct SetLocationView: View {
    
    @State private var location: String = ""
    @StateObject private var locationManager = LocationManager()
    @StateObject private var searchVM = LocationSearchViewModel()

    var body: some View {
        GeometryReader { geo in
            VStack(spacing: 8) {
                
                // 🔍 Location TextField
                HStack {
                    Color(.white)
                        .frame(width: 0, height: 20)
                    
                    TextField("Location", text: $location)
                        .onChange(of: location) {
                            searchVM.query = location
                        }
                        .textContentType(.fullStreetAddress)
                        .keyboardType(.webSearch)
                        .textInputAutocapitalization(.words)
                        .disableAutocorrection(true)
                        .padding(.vertical, 15)
                }
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(.black).opacity(0.3), lineWidth: 1)
                )
                .padding(.horizontal, 20)
                
                
                HStack {
                    Button {
                        locationManager.requestLocation()
                    } label: {
                        Image("mappin")
                        Text("Current Location using GPS")
                            .foregroundStyle(Color(constants.customGreenColor))
                    }
                    .padding(.horizontal, 20)
                    .padding(.top)
                    .onReceive(locationManager.$address) { newAddress in
                        if !newAddress.isEmpty {
                            location = newAddress
                            searchVM.results = []
                        }
                    }

                    
                    Spacer()
                }
                
                
                // 📍 Autocomplete Results
                if searchVM.isLoading {
                    if location.count == 1 {
                        ProgressView("Searching...")
                            .padding()
                    }
                }
                else if searchVM.isEmpty && !location.isEmpty {
                    Text("No results found")
                        .foregroundColor(.gray)
                        .padding()
                }
                else if !searchVM.results.isEmpty {
                    List(searchVM.results, id: \.self) { item in
                        VStack(alignment: .leading) {
                            Text(item.title)
                                .foregroundStyle(Color(constants.customGreenColor))
                            
                            Text(item.subtitle)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .frame(height: 30)
                        .onTapGesture {
                            location = item.title
                            searchVM.results = []
                            
                            searchVM.resolve(item) { coordinate in
                                print("Lat:", coordinate.latitude)
                                print("Lon:", coordinate.longitude)
                            }
                        }
                    }
                    .frame(width: geo.size.width, height: geo.size.height * 0.9)
                    .listStyle(.plain)
                }
                
                
                
                Spacer()
            }
        }
    }
}


final class LocationSearchViewModel: NSObject, ObservableObject {

    // INPUT
    @Published var query: String = ""

    // OUTPUT
    @Published var results: [MKLocalSearchCompletion] = []
    @Published var isLoading = false
    @Published var isEmpty = false

    private let completer = MKLocalSearchCompleter()
    private var cancellables = Set<AnyCancellable>()

    override init() {
        super.init()

        completer.resultTypes = [.address, .pointOfInterest]
        completer.delegate = self

        setupDebounce()
    }

    private func setupDebounce() {
        $query
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] text in
                guard let self else { return }

                if text.isEmpty {
                    self.results = []
                    self.isLoading = false
                    self.isEmpty = false
                } else {
                    self.isLoading = true
                    print("🔍 Searching:", text)
                    self.completer.queryFragment = text
                }
            }
            .store(in: &cancellables)
    }

    func resolve(_ completion: MKLocalSearchCompletion,
                 handler: @escaping (CLLocationCoordinate2D) -> Void) {

        let request = MKLocalSearch.Request(completion: completion)
        MKLocalSearch(request: request).start { response, error in
            if let coordinate = response?.mapItems.first?.placemark.coordinate {
                handler(coordinate)
            }
        }
    }
}

// MARK: - Delegate
extension LocationSearchViewModel: MKLocalSearchCompleterDelegate {

    func completerDidUpdateResults(_ completer: MKLocalSearchCompleter) {
        DispatchQueue.main.async {
            self.isLoading = false
            self.results = completer.results
            self.isEmpty = completer.results.isEmpty
            print("✅ Results:", completer.results.count)
        }
    }

    func completer(_ completer: MKLocalSearchCompleter, didFailWithError error: Error) {
        DispatchQueue.main.async {
            self.isLoading = false
            self.results = []
            self.isEmpty = true
        }
        print("❌ Completer error:", error.localizedDescription)
    }
}



//final class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
//    private let manager = CLLocationManager()
//
//    @Published var address: String = ""
//
//    
//    override init() {
//        super.init()
//        manager.delegate = self
//        manager.desiredAccuracy = kCLLocationAccuracyBest
//    }
//
//    func requestLocation() {
//        manager.requestWhenInUseAuthorization()
//        manager.requestLocation()
//    }
//
//    
//    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
//        guard let location = locations.first else { return }
//
//        print("Latitude:", location.coordinate.latitude)
//        print("Longitude:", location.coordinate.longitude)
//
//        reverseGeocodeWithApple(location: location)
//    }
//
//    
//
//    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
//        print("Location error:", error.localizedDescription)
//    }
//    
//    
//    
//    
//    
//    
//    func reverseGeocodeWithApple(location: CLLocation) {
//        let geocoder = CLGeocoder()
//
//        geocoder.reverseGeocodeLocation(location) { placemarks, error in
//            if let error = error {
//                print("Apple geocoding error:", error.localizedDescription)
//                return
//            }
//
//            guard let placemark = placemarks?.first else {
//                print("No placemark found")
//                return
//            }
//
//            let address = [
//                placemark.name,
//                placemark.locality,
//                placemark.administrativeArea,
//                placemark.country,
//                placemark.timeZone?.description,
//            ]
//            .compactMap { $0 }
//            .joined(separator: ", ")
//            
//            
//            let viewedAddress = [
//                placemark.name,
//            ]
//            .compactMap { $0 }
//            .joined(separator: ", ")
//
//
//            DispatchQueue.main.async {
//                self.address = viewedAddress
//            }
//
//     
//            print("🍏 Apple Address:", address)
//        }
//    }
//
//    
//    
//    
//}



@MainActor
final class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {

    private let manager = CLLocationManager()

    @Published var address: String = ""

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
    }

    func requestLocation() {
        manager.requestWhenInUseAuthorization()
        manager.requestLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return }
        reverseGeocodeWithMapKit(location)
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location error:", error.localizedDescription)
    }

    // ✅ iOS 26+ MapKit reverse geocoding
    private func reverseGeocodeWithMapKit(_ location: CLLocation) {
//        let request = MKReverseGeocodingRequest(location: location)

        Task {
            do {
                let request = MKReverseGeocodingRequest(location: location)
                let mapItems = try await request?.mapItems

                guard let placemark = mapItems?.first?.placemark else { return }

                let address = [
                    placemark.name,
                    placemark.locality,
                    placemark.administrativeArea,
                    placemark.country
                ]
                .compactMap { $0 }
                .joined(separator: ", ")

                
                let viewedAddress = [
                    placemark.name,
                ]
                .compactMap { $0 }
                .joined(separator: ", ")

                
                
                
                self.address = viewedAddress
            } catch {
                print("MapKit geocoding error:", error.localizedDescription)
            }
        }
    }
}




#Preview {
    SetLocationView()
}
