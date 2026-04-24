//
//  VenueimageView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI

struct VenueimageView: View {
    
    var venue: Venue
    var geo: GeometryProxy
    
    var body: some View {
        
        if let first = venue.imageUrls.first, !first.isEmpty {
            Image(first)
                .resizable()
                .scaledToFit()
            
        } else {
            Rectangle().fill(Color(uiColor: .systemGray5))
                .overlay(
                    Image(systemName: "photo")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundStyle(.secondary)
                )
        }
        
    }
}

