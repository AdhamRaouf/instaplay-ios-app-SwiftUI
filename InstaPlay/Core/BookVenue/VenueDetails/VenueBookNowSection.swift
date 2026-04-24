//
//  VenueBookNowSection.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI

struct VenueBookNowSection: View {
    
    var venue: Venue
    var geo: GeometryProxy
    @Binding var bookingPath: NavigationPath
    
    var body: some View {
        
        VStack(alignment: .center) {
            
            Button {
                bookingPath.append(BookingRoute.bookingRate(venue))
            } label: {
                Text("Book now")
                    .defultButton(geo: geo, isButtonEnabled: false, widthP: 1.2)
            }
            
        }
        .frame(width: geo.size.width, height: 70)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color(uiColor: .white))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .stroke(Color(uiColor: .systemGray), lineWidth: 0.5)
        )
        
        
        
    }
    
}


