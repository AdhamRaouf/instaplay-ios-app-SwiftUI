//
//  VenueDetailsView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 15/03/2026.
//

import SwiftUI

struct VenueDetailsView: View {
    
    let venue: Venue
    @Binding var bookingPath: NavigationPath

    var body: some View {
        GeometryReader { geo in
            VStack(alignment: .leading, spacing: -20) {
                
                VenueimageView(venue: venue, geo: geo)
                
                
                ZStack(alignment: .leading) {
                    
                    Color(.white)
                    
                        .clipShape(.rect(cornerRadius: 15))
                    
                    
                    ScrollView(showsIndicators: false) {
                        VenueNameSection(venue: venue)
                        
                        VenueActionsSection(venue: venue, geo: geo)
                        
                        VenueAmenitisSection(venue: venue, geo: geo)
                        
                        VenueOffersSection(venue: venue, geo: geo)
                        
                        VenueDescriptionSection(venue: venue, geo: geo)
                        
                        VenueUsersRatingSection(venue: venue, geo: geo)
                        
                        VenueSortBySection(venue: venue, geo: geo)
                        
                        VenueUsersReviewSection(venue: venue, geo: geo)
                        
                        
                    }
                    .padding(.horizontal)
                    .padding(.top, 12)
                }
                
                VenueBookNowSection(venue: venue, geo: geo, bookingPath: $bookingPath)

            }
            
        }
        
        .ignoresSafeArea()
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)

    }
}


//#Preview {
//    VenueDetailsView(venue: Venue(
//        nonce: 1,
//        name: "GP Sports Complex",
//        about: "",
//        distance: 1.3,
//        rating: rating(score: 3.33, reviewCount: 123),
//        location: Location(lat: 0, lng: 0, city: "Doha", district: "Al Thumama"),
//        initialPrice: InitialPrice(duration: 60, currency: "EGP", price: 150),
//        sport: Sport(id: 1, name: "Football", icon: "football"),
//        imageUrls: ["PlayImage"]))
//    .ignoresSafeArea()
//}






