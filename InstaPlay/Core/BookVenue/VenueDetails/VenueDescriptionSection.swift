//
//  VenueDescriptionSection.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI

struct VenueDescriptionSection: View {
    
    var venue: Venue
    var geo: GeometryProxy
    
    var body: some View {
        
        VStack {
            HStack {
                Text("Description")
                    .font(.system(size: 19, weight: .medium))
                Spacer()
            }
            
            
            HStack(alignment: .center) {
                
                
                Text("""
                     Self-taught iOS Software Engineer with a Bachelor’s degree in Computer Science and Artificial Intelligence, passionate about crafting high-quality, user-centric mobile experiences. Eager to leverage hands-on expertise in UIKit, SwiftUI, and full-stack iOS development to contribute to innovative, challenging projects. Committed to continuous learning, rapid feature iteration, and delivering scalable, performant applications that solve real-world problems.
                     """)
                .font(.system(size: 13, weight: .light))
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
                
                .frame(width: 380)
                
                
                
                
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }
            
            
            
            
            
            
        }
        .padding(.top, 10)
        
        
    }
    
    
}







