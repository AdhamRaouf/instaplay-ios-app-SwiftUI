//
//  VenueActionsSection.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI

struct VenueActionsSection: View {
    
    var venue: Venue
    var geo: GeometryProxy
    
    var body: some View {
        
        HStack(spacing: 40) {
            
            CircleIconButton(
                title: "Contact",
                imageName: "Contact"
            ) {
                print("Contact tapped")
            }
            
            
            
            CircleIconButton(
                title: "Directions",
                imageName: "Direction 1"
            ) {
                print("Directions tapped")
            }
            
            
            
            CircleIconButton(
                title: "Share",
                imageName: "greenShareicon"
            ) {
                print("Share tapped")
            }
            
            
            CircleIconButton(
                title: "Save",
                imageName: "greenheart"
            ) {
                print("Save tapped")
            }
            
        }
        .padding(.top, 20)
        
        
    }
    
}


struct CircleIconButton: View {
    
    var title: String
    var imageName: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 5) {
                
                ZStack {
                    Circle()
                        .stroke(Color(constants.customGreenColor), lineWidth: 3)
                        .frame(width: 55, height: 55)
                    
                    
                    Image(imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 35, height: 35)
                        .foregroundColor(Color(constants.customGreenColor))
                }
                
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(constants.customGreenColor))
            }
        }
    }
}


