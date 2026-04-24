//
//  VenueUsersReviewSection.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI


struct VenueUsersReviewSection: View {
    
    @State var venue: Venue
    var geo: GeometryProxy
    @State private var showReviewsSheet = false
    
    var body: some View {
        
        VStack(spacing: 30) {
            HStack {
                
                Button {
                    
                } label: {
                    Text("View all reviews")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Color(constants.customGreenColor))
                    
                    Image(systemName: "chevron.down")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 10, height: 10)
                        .foregroundStyle(Color(constants.customGreenColor))
                }
                
                Spacer()
                
                
                Button {
                    showReviewsSheet = true
                } label: {
                    Text("Review this venue")
                        .font(.system(size: 14, weight: .semibold))
                        .underline()
                        .foregroundStyle(Color(constants.customGreenColor))
                }
                
            }
            
            
            VStack(alignment: .leading) {
                HStack {
                    Image("Defaultavatar")
                        .resizable()
                        .scaledToFit()
                        .clipShape(Circle())
                        .frame(width: 50, height: 50)
                    
                    
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Adham Raouf")
                            .font(.system(size: 14, weight: .medium))
                        
                        
                        
                        Text("a year ago")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(Color(.secondaryLabel))
                        
                    }
                    .padding(.leading, 5)
                    
                    Spacer()
                    
                }
                
                .padding(.leading, 20)
                .padding(.top)
                
                MyCosmosView(rating: $venue.rating.score, starSize: 13, starMargin: 5, updateOnTouch: false)
                    .padding(.leading)
                
                Text("""
                     Self-taught iOS Software Engineer with a Bachelor’s degree in Computer Science and Artificial Intelligence, passionate about crafting high-quality, user-centric mobile experiences. Eager to leverage hands-on expertise in UIKit, SwiftUI, and full-stack iOS development to contribute to innovative, challenging projects. Committed to continuous learning, rapid feature iteration, and delivering scalable, performant applications that solve real-world problems.
                     """)
                .font(.system(size: 13, weight: .light))
                .foregroundStyle(Color.primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                
            }
            .background(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(Color(Color(red: 251/255, green: 251/255, blue: 251/255)))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .stroke(Color(uiColor: .systemGray2), lineWidth: 0.5)
            )
            .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            
            .frame(width: 380)
            
            
            
            
            
            
        }
        .padding(.top, 10)
        .padding(.bottom, 35)
        .sheet(isPresented: $showReviewsSheet) {
            VenueUserReviewsSheet(venue: venue, geo: geo)
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
            
        }
        
    }
    
    
}






