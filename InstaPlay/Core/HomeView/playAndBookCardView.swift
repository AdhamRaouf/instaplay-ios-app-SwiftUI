//
//  playAndBookCardView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 26/02/2026.
//

import SwiftUI


struct playAndBookCardView: View {
    
    var geo: GeometryProxy
    
    var imageName: String
    var name: String
    var description: String
    var ishiden: Bool
    var numberOfVenues: Int

    var body: some View {
        ZStack {
            
            VStack(spacing: -10) {
                ZStack {
                    Image(imageName)
                        .resizable()
                        .clipShape(RoundedRectangle(cornerRadius: 0))
                        .frame(height: 100)
                    
                    if !ishiden && numberOfVenues != 0 {
                        Text("+\(numberOfVenues) VENUES")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.black.opacity(0.6))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 9)
                                    .fill(Color.white.opacity(0.55))
                            )
                            .padding(.leading, -100)
                            .padding(.bottom, -16)
                    }
                }
                    
                    
                ZStack {
                    Color.white
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    VStack(alignment: .leading, spacing: 8) {
                        Text(name)
                            .font(.system(size: 17, weight: .regular))
                        Text(description)
                            .font(.system(size: 14, weight: .regular))


                    }
                    .padding(.trailing, 25)
                    
                }
                
            }
        }
        .frame(width: (geo.size.width / 1.13) / 2, height: 170)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.3), lineWidth: 0)
        )
        .shadow(color: Color.black.opacity(0.18), radius: 15, x: 0, y: 5)
        .padding(.top, 16)

    }
}


#Preview {
    GeometryReader { geo in
        playAndBookCardView(geo: geo, imageName: "BookImage", name: "Book", description: "Book your slots in venues nearby", ishiden: false, numberOfVenues: 138)    }
}
