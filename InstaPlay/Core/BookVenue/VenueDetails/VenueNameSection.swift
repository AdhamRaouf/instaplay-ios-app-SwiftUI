//
//  VenueNameSection.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI

struct VenueNameSection: View {
    var venue: Venue
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text(venue.name)
                    .font(.system(size: 19, weight: .medium))
                
                
                Spacer()
                
                
                HStack(spacing: 6) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 11))
                        .foregroundStyle(.white)
                    Text(String(format: "%.1f", venue.rating.score))
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.white)
                    
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 7)
                .background(RoundedRectangle(cornerRadius:12).fill(Color(constants.customGreenColor)))
                
            }
            
            
            Text("\(venue.location.district), \(venue.location.city)")
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(Color(.secondaryLabel))
            
        }
        .padding(.top, 10)
    }
    
    
}


