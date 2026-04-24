//
//  VenueOffersSection.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI

struct VenueOffersSection: View {
    
    var venue: Venue
    var geo: GeometryProxy
    
    
    let offersTagArray = ["FIRSTBUT", "RAMADAN", "MOTHERDAY", "FATHERDAT"]
    
    let offersDic: [String : String] = [
        "FIRSTBUT" : "Get a 20% off on your first turf booking with this app",
        "RAMADAN" : "Get a 10% off on your first turf booking with this app",
        "MOTHERDAY" : "Get a 40% off on your first turf booking with this app",
        "FATHERDAT" : "Get a 30% off on your first turf booking with this app",]
    
    var body: some View {
        
        VStack {
            HStack {
                Text("Offers")
                    .font(.system(size: 19, weight: .medium))
                Spacer()
            }
            
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(Array(offersTagArray), id: \.self) { key in
                        
                        
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                
                                Image("offer")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 20, height: 20)
                                
                                Text(key)
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundStyle(Color.primary)
                            }
                            
                            
                            Color(uiColor: .systemGray4)
                                .frame(height: 0.35)
                            
                            
                            Text(offersDic[key] ?? "")
                                .font(.system(size: 13, weight: .light))
                                .foregroundStyle(Color.primary)
                        }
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
                        
                        .frame(width: 180)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }
            
            
            
        }
        .padding(.top, 10)
        
        
    }
    
}


