//
//  VenueUsersRatingSection.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI

struct VenueUsersRatingSection: View {
    
    @State var venue: Venue
    var geo: GeometryProxy
    
    var body: some View {
        HStack {
            Text("Users Reviews")
                .font(.system(size: 19, weight: .medium))
            Spacer()
            
            Text("\(venue.rating.score)".prefix(3))
                .font(.system(size: 30, weight: .bold))
            
            
            VStack(alignment: .leading) {
                MyCosmosView(rating: $venue.rating.score, starSize: 13, starMargin: 5, updateOnTouch: false)
                
                Text("(\(venue.rating.reviewCount))")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(Color(.gray))
                
                
            }
            
        }
        .padding(.top, 10)
        
    }
    
}





