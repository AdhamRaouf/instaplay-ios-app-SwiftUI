//
//  VenueUserReviewsSheet.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI



struct VenueUserReviewsSheet: View {
    
    @State var venue: Venue
    var geo: GeometryProxy
    @State private var reviewText: String = ""
    
    
    var body: some View {
        VStack {
            Text("Rate \(venue.name)")
                .padding(.bottom, 20)
            MyCosmosView(rating: $venue.rating.score, starSize: 27, starMargin: 10, updateOnTouch: true)
                .padding(.bottom, 20)
            
            
            
            
            
            // ✅ Review Text Area
            ZStack(alignment: .topLeading) {
                
                Color(.white)
                    .frame(height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color(uiColor: .systemGray4), lineWidth: 1)
                    )
                
                
                if reviewText.isEmpty {
                    Text("(Optional) please review this venue")
                        .foregroundColor(.gray)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 12)
                }
                
                TextEditor(text: $reviewText)
                    .frame(height: 114)
                    .background(Color.clear)
                    .padding(.leading, 8)
                    .padding(.top, 5)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(uiColor: .systemGray4), lineWidth: 1)
            )
            
            
            
            .padding(.horizontal, 16)
            .padding(.bottom, 20)
            
            
            
            
            
            Button {
            } label: {
                Text("RATE")
                    .defultButton(geo: geo, isButtonEnabled: false, widthP: 1.2)
                
            }
            .buttonStyle(PressableButtonStyle())
            
            Button {
            } label: {
                Text("CANCEL")
                    .defultButton(geo: geo, isButtonEnabled: true, widthP: 1.2)
                
            }
            .buttonStyle(PressableButtonStyle())
            
            
            
            
        }
    }
}
