//
//  BookingView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 28/11/2025.
//

import SwiftUI
import _LocationEssentials

struct BookingView: View {
    
    @State private var isFavouritesSelected: Bool = false
    @State private var isOffersSelected: Bool = false
//    @Binding var selectedTab: AppTab
//    @Binding var navigationPath: NavigationPath
    
    @Binding var bookingPath: NavigationPath
    
    let filtersArray = ["", "Sport & Availability", "Favourites", "Offers"]
    
    private let fillterDictionary: [String: String] = [
        "": "sort",
        "Sport & Availability": "chevdown",
        "Favourites": "",
        "Offers": ""
    ]
    
    private let sampleVenues: [Venue] = [
        Venue(
            nonce: 1,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 0.0, reviewCount: 0),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 2,
            name: "Al-Ittihad Alex club",
            about: "",
            distance: 125.0,
            rating: rating(score: 4.5, reviewCount: 320),
            location: Location(lat: 0, lng: 0, city: "Alexandria", district: "Smoha"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 2, name: "Padel", icon: "padel"),
            imageUrls: ["BookImage"]
        ),
        Venue(
            nonce: 3,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 4,
            name: "Al-Ittihad Alex club",
            about: "",
            distance: 125.0,
            rating: rating(score: 4.5, reviewCount: 320),
            location: Location(lat: 0, lng: 0, city: "Alexandria", district: "Smoha"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 2, name: "Padel", icon: "padel"),
            imageUrls: ["BookImage"]
        ),
        Venue(
            nonce: 5,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 6,
            name: "Al-Ittihad Alex club",
            about: "",
            distance: 125.0,
            rating: rating(score: 4.5, reviewCount: 320),
            location: Location(lat: 0, lng: 0, city: "Alexandria", district: "Smoha"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 2, name: "Padel", icon: "padel"),
            imageUrls: ["BookImage"]
        ),
        Venue(
            nonce: 7,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 8,
            name: "Al-Ittihad Alex club",
            about: "",
            distance: 125.0,
            rating: rating(score: 4.5, reviewCount: 320),
            location: Location(lat: 0, lng: 0, city: "Alexandria", district: "Smoha"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 2, name: "Padel", icon: "padel"),
            imageUrls: ["BookImage"]
        ),
        Venue(
            nonce: 9,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 10,
            name: "Al-Ittihad Alex club",
            about: "",
            distance: 125.0,
            rating: rating(score: 4.5, reviewCount: 320),
            location: Location(lat: 0, lng: 0, city: "Alexandria", district: "Smoha"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 2, name: "Padel", icon: "padel"),
            imageUrls: ["BookImage"]
        ),
        Venue(
            nonce: 11,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 12,
            name: "Al-Ittihad Alex club",
            about: "",
            distance: 125.0,
            rating: rating(score: 4.5, reviewCount: 320),
            location: Location(lat: 0, lng: 0, city: "Alexandria", district: "Smoha"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 2, name: "Padel", icon: "padel"),
            imageUrls: ["BookImage"]
        ),
        Venue(
            nonce: 13,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 14,
            name: "Al-Ittihad Alex club",
            about: "",
            distance: 125.0,
            rating: rating(score: 4.5, reviewCount: 320),
            location: Location(lat: 0, lng: 0, city: "Alexandria", district: "Smoha"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 2, name: "Padel", icon: "padel"),
            imageUrls: ["BookImage"]
        ),
        Venue(
            nonce: 15,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 16,
            name: "Al-Ittihad Alex club",
            about: "",
            distance: 125.0,
            rating: rating(score: 4.5, reviewCount: 320),
            location: Location(lat: 0, lng: 0, city: "Alexandria", district: "Smoha"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 2, name: "Padel", icon: "padel"),
            imageUrls: ["BookImage"]
        ),
        Venue(
            nonce: 17,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["BookImage"]
        ),
        Venue(
            nonce: 18,
            name: "Al-Ittihad Alex club",
            about: "",
            distance: 125.0,
            rating: rating(score: 4.5, reviewCount: 320),
            location: Location(lat: 0, lng: 0, city: "Alexandria", district: "Smoha"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 2, name: "Padel", icon: "padel"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 19,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["PlayImage"]
        ),
        Venue(
            nonce: 20,
            name: "GP Sports Complex",
            about: "",
            distance: 1.3,
            rating: rating(score: 4.5, reviewCount: 230),
            location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
            initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
            sport: Sport(id: 1, name: "Football", icon: "football"),
            imageUrls: ["BookImage"]
        ),
    ]
    
    var body: some View {
        VStack {
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(Array(filtersArray), id: \.self) { key in
                        let imageName = fillterDictionary[key] ?? ""
                        
                        let isSelectable = (key == "Favourites" || key == "Offers")
                        let isSelected = (key == "Favourites" ? isFavouritesSelected : (key == "Offers" ? isOffersSelected : false))
                        
                        HStack(spacing: 8) {
                            if !imageName.isEmpty && key != "Sport & Availability" {
                                Image(imageName)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 15, height: 14)
                                    .foregroundStyle(isSelected ? Color.white : Color.primary)
                            }
                            Text(key.isEmpty ? "" : key)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(isSelected ? Color.white : Color.primary)
                            if key == "Sport & Availability" {
                                Image("chevdown")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 12, height: 12)
                                    .foregroundStyle(isSelected ? Color.white : Color.primary)
                            }
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 11)
                        .background(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .fill(isSelected ? Color(constants.customGreenColor) : Color(uiColor: .systemGray6))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(isSelected ? Color(constants.customGreenColor) : Color(uiColor: .systemGray2), lineWidth: isSelected ? 1 : 0.5)
                        )
                        .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        .onTapGesture {
                            guard isSelectable else { return }
                            if key == "Favourites" { isFavouritesSelected.toggle() }
                            if key == "Offers" { isOffersSelected.toggle() }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }
            
            
            
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 12) {
                    ForEach(sampleVenues, id: \.nonce) { venue in
                        VenueRow(venue: venue)
                            .onTapGesture {
                                bookingPath.append(BookingRoute.venueDetails(venue))
                            }
                            .buttonStyle(.plain)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 0)
                            )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }
        }
    }
}





struct VenueRow: View {
    let venue: Venue
    
    var body: some View {
        ZStack {
            
            Color(.white)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .shadow(color: .black.opacity(0.25), radius: 8, x: 0, y: 4)
            
            
            HStack(alignment: .top, spacing: 12) {
                // Image
                ZStack {
                    if let first = venue.imageUrls.first, !first.isEmpty {
                        Image(first)
                            .resizable()
                            .scaledToFill()
                    } else {
                        Rectangle().fill(Color(uiColor: .systemGray4))
                            .overlay(
                                Image(systemName: "photo")
                                    .font(.system(size: 20, weight: .medium))
                                    .foregroundStyle(.secondary)
                            )
                    }
                }
                .frame(width: 110, height: 100)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                
                // Textual content
                VStack(alignment: .leading, spacing: 15) {
                    // Title + rating pill
                    HStack(alignment: .center, spacing: 8) {
                        Text(venue.name)
                            .font(.system(size: 16, weight: .semibold))
                            .lineLimit(1)
                            .truncationMode(.tail)
                        
                        Spacer(minLength: 0)
                        
                        HStack(spacing: 6) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 11))
                                .foregroundStyle(.white)
                            Text(String(format: "%.1f", venue.rating.score))
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(.white)
                            Text("(\(venue.rating.reviewCount))")
                                .font(.system(size: 12, weight: .regular))
                                .foregroundStyle(.white.opacity(0.9))
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            Capsule().fill(Color(constants.customGreenColor))
                        )
                    }
                    
                    // Location row
                    HStack(spacing: 6) {
                        Image("mappin")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 15, height: 15)
                        
                        Text("\(venue.location.district) (~\(String(format: "%.1f", venue.distance)) Kms)")
                            .font(.system(size: 13))
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                            .truncationMode(.tail)
                    }
                    
                    Color(.systemGray3)
                        .frame(height: 0.5)
                    
                    // Price row
                    HStack {
                        Text("Price Starts from")
                            .font(.system(size: 11, weight: .regular))
                            .foregroundStyle(Color.gray)
                        
                        Spacer()
                        
                        Text("\(venue.initialPrice.currency) \(venue.initialPrice.price) Onwards")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(Color(constants.customDarkGreenColor))
                    }
                }
            }
            .padding(10)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(Color(uiColor: .clear))
                    .shadow(color: Color.black.opacity(0.1), radius: 150)
                
            )
        }
    }
    
}


struct Venue: Codable, Hashable {
    var nonce: Int
    var name: String
    var about: String
    var distance: Double
    var rating: rating
    var location: Location
    var initialPrice: InitialPrice
    var sport: Sport
    var imageUrls: [String]
}

struct rating: Codable, Hashable {
    var score: Double
    var reviewCount: Int
}

struct InitialPrice: Codable, Hashable {
    var duration: Int
    var currency: String
    var price: Int
}

struct Sport: Codable, Hashable {
    var id: Int
    var name: String
    var icon: String
}

struct Location: Codable, Hashable {
    let lat: CLLocationDegrees
    let lng: CLLocationDegrees
    let city: String
    let district: String
}

