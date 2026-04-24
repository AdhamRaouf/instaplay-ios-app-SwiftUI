//
//  VenueAmenitisSection.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI

struct VenueAmenitisSection: View {
    
    var venue: Venue
    var geo: GeometryProxy
    
    let filtersArray = ["Washroom", "Dressing Room", "Cafe", "Washroom", "Dressing Room", "Cafe"]
    
    var body: some View {
        
        VStack {
            HStack {
                Text("Amenitis")
                    .font(.system(size: 19, weight: .medium))
                Spacer()
            }
            
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(Array(filtersArray), id: \.self) { key in
                        
                        
                        Text(key.isEmpty ? "" : key)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(Color.primary)
                        
                            .padding(.horizontal, 10)
                            .padding(.vertical, 11)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(Color(uiColor: .clear))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .stroke(Color(uiColor: .systemGray2), lineWidth: 0.5)
                            )
                            .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }
            
            
            
        }
        .padding(.top, 10)
        
        
    }
    
}





